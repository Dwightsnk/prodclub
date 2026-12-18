<#
.SYNOPSIS
    Read-only local environment doctor for ChatGPT Plus / Pro & Codex CLI on Windows.

.DESCRIPTION
    Diagnoses common issues on Windows 10/11 (PowerShell 5.1 & 7+):
      1. System timezone, OpenAI unsupported-region check, exit-IP timezone alignment,
         and IPv6 egress leak detection (-IpCheck, with multi-source fallback)
      2. Leftover third-party relay environment variables (OPENAI_BASE_URL / OPENAI_API_KEY)
      3. PowerShell proxy & active virtual NIC (Wintun / WireGuard / TUN) detection for 'Reconnecting 5/5'
      4. Node.js, Codex CLI installation, and ~/.codex/config.toml overrides
      5. HTTPS TLS 1.2+ handshake & latency check for chatgpt.com, auth.openai.com, api.openai.com

    Privacy: Strictly read-only. Never reads, prints, or uploads passwords, API key values, or Sessions.
             Raw public IPv4/IPv6 is never displayed so output is safe to share in GitHub Issues.

.PARAMETER Offline
    Skip all network requests (strictly local checks).

.PARAMETER IpCheck
    Compare local Windows timezone & region against exit IPv4/IPv6 (raw IP stays hidden).

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File tools\codex-doctor.ps1
    powershell -ExecutionPolicy Bypass -File tools\codex-doctor.ps1 -IpCheck
    powershell -ExecutionPolicy Bypass -File tools\codex-doctor.ps1 -Offline
#>

[CmdletBinding()]
param(
    [switch]$Offline,
    [switch]$IpCheck
)

$ErrorActionPreference = 'SilentlyContinue'
$Version = '2.1.0'

# Ensure TLS 1.2 is enabled on Windows PowerShell 5.1 (older Win10 defaults to TLS 1.0)
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {}

$script:PassCount = 0
$script:WarnCount = 0
$script:ActionCount = 0

function Write-Pass($msg)   { $script:PassCount++;   Write-Host '[PASS]   ' -ForegroundColor Green  -NoNewline; Write-Host $msg }
function Write-Warn($msg)   { $script:WarnCount++;   Write-Host '[WARN]   ' -ForegroundColor Yellow -NoNewline; Write-Host $msg }
function Write-Action($msg) { $script:ActionCount++; Write-Host '[ACTION] ' -ForegroundColor Red    -NoNewline; Write-Host $msg }
function Write-Info($msg)   { Write-Host '[INFO]   ' -ForegroundColor Cyan   -NoNewline; Write-Host $msg }
function Write-Title($msg)  { Write-Host "`n== $msg ==" -ForegroundColor White }

$UnsupportedRegions = @('CN', 'HK', 'MO', 'RU', 'BY', 'IR', 'KP', 'SY', 'CU', 'VE')

function Test-UnsupportedRegion([string]$cc) {
    if ([string]::IsNullOrWhiteSpace($cc)) { return $false }
    return $UnsupportedRegions -contains $cc.Trim().ToUpperInvariant()
}

function Convert-IanaToWindowsTz([string]$iana) {
    if ([string]::IsNullOrWhiteSpace($iana)) { return $null }
    # .NET 6+ (PowerShell 7+) has built-in IANA -> Windows timezone mapping
    try {
        $winId = $null
        if ([TimeZoneInfo]::TryConvertIanaIdToWindowsId($iana, [ref]$winId)) {
            return $winId
        }
    } catch {}

    # Fallback lookup table for Windows PowerShell 5.1 (.NET Framework 4.x)
    $map = @{
        'Asia/Shanghai'       = 'China Standard Time'
        'Asia/Chongqing'      = 'China Standard Time'
        'Asia/Hong_Kong'      = 'China Standard Time'
        'Asia/Macau'          = 'China Standard Time'
        'Asia/Taipei'         = 'Taipei Standard Time'
        'Asia/Singapore'      = 'Singapore Standard Time'
        'Asia/Tokyo'          = 'Tokyo Standard Time'
        'Asia/Seoul'          = 'Korea Standard Time'
        'Asia/Manila'         = 'Singapore Standard Time'
        'America/Los_Angeles' = 'Pacific Standard Time'
        'America/Vancouver'   = 'Pacific Standard Time'
        'America/Denver'      = 'Mountain Standard Time'
        'America/Phoenix'     = 'US Mountain Standard Time'
        'America/Chicago'     = 'Central Standard Time'
        'America/New_York'    = 'Eastern Standard Time'
        'America/Toronto'     = 'Eastern Standard Time'
        'Europe/London'       = 'GMT Standard Time'
        'Europe/Dublin'       = 'GMT Standard Time'
        'Europe/Berlin'       = 'W. Europe Standard Time'
        'Europe/Amsterdam'    = 'W. Europe Standard Time'
        'Europe/Zurich'       = 'W. Europe Standard Time'
        'Europe/Stockholm'    = 'W. Europe Standard Time'
        'Europe/Paris'        = 'Romance Standard Time'
        'Europe/Madrid'       = 'Romance Standard Time'
        'Europe/Warsaw'       = 'Central European Standard Time'
        'Australia/Sydney'    = 'AUS Eastern Standard Time'
        'Australia/Melbourne' = 'AUS Eastern Standard Time'
        'Pacific/Auckland'    = 'New Zealand Standard Time'
    }
    if ($map.ContainsKey($iana)) { return $map[$iana] }
    return $null
}

function Get-ExitGeo {
    $providers = @(
        @{ Name = 'ipinfo.io';   Url = 'https://ipinfo.io/json';   TzKey = 'timezone';  CcKey = 'country' }
        @{ Name = 'ipapi.co';    Url = 'https://ipapi.co/json/';   TzKey = 'timezone';  CcKey = 'country_code' }
        @{ Name = 'ifconfig.co'; Url = 'https://ifconfig.co/json'; TzKey = 'time_zone'; CcKey = 'country_iso' }
    )
    foreach ($p in $providers) {
        try {
            $resp = Invoke-RestMethod -Uri $p.Url -TimeoutSec 5 -Headers @{ Accept = 'application/json' }
            $tzVal = $resp.($p.TzKey)
            $ccVal = $resp.($p.CcKey)
            if (-not [string]::IsNullOrWhiteSpace($tzVal)) {
                $ccNorm = if ($ccVal) { "$ccVal".Trim().ToUpperInvariant() } else { '' }
                return @{ Timezone = "$tzVal".Trim(); Country = $ccNorm; Source = $p.Name }
            }
        } catch {}
    }
    return $null
}

Write-Host "Codex CLI & ChatGPT Environment Doctor v$Version (Windows)" -ForegroundColor White
Write-Host 'Read-only local check · Never reads passwords, API key values, or Sessions' -ForegroundColor DarkGray

# 1. System, Timezone, Exit Region & IPv6 Leak Check
Write-Title '1. System, Timezone & Exit Region (Anti-Downgrade Check)'
$tz = Get-TimeZone
$offsetHours = $tz.BaseUtcOffset.TotalHours
Write-Info "Windows Timezone: $($tz.Id) ($($tz.DisplayName))"

if ($IpCheck -and -not $Offline) {
    $geo = Get-ExitGeo
    if ($geo) {
        $ccLabel = if ($geo.Country) { $geo.Country } else { 'unknown' }
        Write-Info "Exit Node Region: $ccLabel · Exit Timezone: $($geo.Timezone) (via $($geo.Source), raw IP hidden)"

        if (Test-UnsupportedRegion $geo.Country) {
            Write-Action "Exit region '$($geo.Country)' is NOT supported by OpenAI — switch to a clean US/JP/SG/EU node to avoid 403 or model downgrade."
        } else {
            Write-Pass "Exit region ($ccLabel) is outside common OpenAI-blocked regions."
        }

        $expectedWinTz = Convert-IanaToWindowsTz $geo.Timezone
        if ($expectedWinTz) {
            if ($tz.Id -eq $expectedWinTz) {
                Write-Pass "Windows timezone ($($tz.Id)) matches exit node timezone ($($geo.Timezone))."
            } else {
                Write-Warn "Timezone mismatch: local is '$($tz.Id)', exit node '$($geo.Timezone)' expects '$expectedWinTz'. Align in Settings -> Time & language -> Date & time."
            }
        } elseif (($tz.Id -eq 'China Standard Time') -and ($geo.Timezone -notmatch 'Shanghai|Chongqing|Hong_Kong|Taipei|Singapore')) {
            Write-Warn "Local timezone is UTC+8 ($($tz.Id)) while exit node is $($geo.Timezone). Align Windows timezone with your node."
        } else {
            Write-Info "Could not map '$($geo.Timezone)' automatically on this .NET version; verify it matches '$($tz.Id)'."
        }

        # IPv6 dual-stack leak check via native Windows curl.exe (country ISO only; raw IPv6 never printed)
        $curlExe = Get-Command 'curl.exe' -ErrorAction SilentlyContinue
        if ($curlExe) {
            $v6cc = (& $curlExe.Source -6 -sS --connect-timeout 2 --max-time 4 'https://ifconfig.co/country-iso' 2>$null)
            if ($v6cc) { $v6cc = "$v6cc".Trim().ToUpperInvariant() }
            if (-not ($v6cc -match '^[A-Z]{2}$')) {
                $v6cc = (& $curlExe.Source -6 -sS --connect-timeout 2 --max-time 4 'https://ipapi.co/country/' 2>$null)
                if ($v6cc) { $v6cc = "$v6cc".Trim().ToUpperInvariant() }
            }
            if ($v6cc -match '^[A-Z]{2}$') {
                if (Test-UnsupportedRegion $v6cc) {
                    Write-Action "Possible IPv6 leak: IPv6 exits via unsupported region '$v6cc' while IPv4 exits via '$ccLabel'. Route IPv6 through TUN/proxy or disable IPv6."
                } elseif ($geo.Country -and ($v6cc -ne $geo.Country)) {
                    Write-Warn "IPv6 exit region ($v6cc) differs from IPv4 ($($geo.Country)) — dual-stack region split can trigger risk control."
                } else {
                    Write-Pass "IPv6 exit region ($v6cc) aligns with IPv4 ($ccLabel)."
                }
            } else {
                Write-Info 'No direct IPv6 egress detected (no IPv6 leak risk).'
            }
        }
    } else {
        Write-Warn 'Could not fetch exit node timezone/region (ipinfo.io / ipapi.co / ifconfig.co all unreachable or rate-limited).'
    }
} elseif ($offsetHours -eq 8 -and $tz.Id -eq 'China Standard Time') {
    Write-Warn 'System timezone is UTC+8 (China Standard Time). If using US/JP/EU nodes and seeing ChatGPT downgrade, align timezone with your node (tip: run with -IpCheck).'
} else {
    Write-Pass "System timezone ($($tz.Id)) is non-UTC+8; run with -IpCheck to verify against your exit node."
}

# 2. Conflicting OpenAI / Relay Env Vars
Write-Title '2. OpenAI & Third-Party Relay Environment Variables'
$conflictVars = @('OPENAI_API_KEY', 'OPENAI_BASE_URL', 'OPENAI_API_BASE', 'OPENAI_ORG_ID', 'OPENAI_PROJECT_ID')
$foundEnv = $false

foreach ($scope in @('Process', 'User', 'Machine')) {
    foreach ($name in $conflictVars) {
        $val = [Environment]::GetEnvironmentVariable($name, $scope)
        if (-not [string]::IsNullOrWhiteSpace($val)) {
            $foundEnv = $true
            if ($name -match 'BASE') {
                Write-Action "Detected [$scope] $name=$val — overrides official ChatGPT subscription login in Codex CLI."
            } else {
                Write-Warn "Detected [$scope] $name is set (value hidden). Clear it if you intend to use Plus/Pro subscription login."
            }
        }
    }
}

if (-not $foundEnv) {
    Write-Pass 'No conflicting OPENAI_* relay environment variables found (Process / User / Machine).'
}

if ($PROFILE -and (Test-Path $PROFILE)) {
    $profileHits = Select-String -Path $PROFILE -Pattern 'OPENAI_(BASE_URL|API_BASE|API_KEY)'
    if ($profileHits) {
        Write-Warn "Found OPENAI_* references in PowerShell profile: $PROFILE"
    } else {
        Write-Pass 'No persisted OPENAI_* exports detected in PowerShell profile.'
    }
}

# 3. Proxy & Virtual NIC (TUN)
Write-Title '3. Proxy & Virtual Network Interface (Reconnecting 5/5 Check)'
$proxyFound = $false
foreach ($pv in @('HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY')) {
    $pval = [Environment]::GetEnvironmentVariable($pv, 'Process')
    if (-not $pval) { $pval = [Environment]::GetEnvironmentVariable($pv, 'User') }
    if ($pval) {
        $proxyFound = $true
        Write-Info "Shell proxy set: $pv=$pval"
    }
}

$winProxy = (Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings').ProxyEnable
if ($winProxy -eq 1) {
    $proxyServer = (Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings').ProxyServer
    Write-Info "Windows System Proxy enabled: $proxyServer"
    $proxyFound = $true
}

$tunAdapters = Get-NetAdapter | Where-Object {
    $_.Status -eq 'Up' -and ($_.InterfaceDescription -match 'Wintun|WireGuard|TAP|TUN|sing-box|Clash|Meta|Mihomo' -or $_.Name -match 'Meta|Clash|Mihomo|sing-box|TUN|utun')
}

if ($tunAdapters) {
    $names = ($tunAdapters | ForEach-Object { $_.Name }) -join ', '
    Write-Pass "Virtual network adapter (TUN) active: $names — helps prevent 'Reconnecting 5/5'."
} elseif ($proxyFound) {
    Write-Warn "System/Shell proxy detected without an active TUN adapter. If Codex hits 'Reconnecting 5/5', enable TUN mode in your client."
} else {
    Write-Warn 'No proxy or active TUN adapter detected. Verify PowerShell traffic can reach OpenAI endpoints.'
}

# 4. Node.js, Codex CLI & Local Config
Write-Title '4. Node.js, Codex CLI & Local Config'
$nodeCmd = Get-Command node
if ($nodeCmd) {
    $nodeVer = & node -v
    Write-Pass "Node.js found: $nodeVer"
} else {
    Write-Warn 'Node.js not found in PATH (only needed if installing Codex via npm).'
}

$codexCmd = Get-Command codex
if ($codexCmd) {
    $codexVer = (& codex --version | Select-Object -First 1)
    Write-Pass "Codex CLI found: $codexVer"
} else {
    Write-Warn 'Codex CLI not found. Install via PowerShell (irm https://chatgpt.com/codex/install.ps1 | iex), npm, or Microsoft Store.'
}

$codexCfg = Join-Path $env:USERPROFILE '.codex\config.toml'
if (Test-Path $codexCfg) {
    $cfgOverride = Select-String -Path $codexCfg -Pattern '^\s*(base_url|model_provider)\s*='
    if ($cfgOverride) {
        Write-Warn "$codexCfg defines custom 'base_url' or 'model_provider'. Verify it is not pointing to an old relay."
    } else {
        Write-Pass "$codexCfg present with no relay override detected."
    }
} else {
    Write-Info "$codexCfg not present yet (see codex-starter\config.example.toml)."
}

# 5. Three-Endpoint HTTPS Reachability & Latency
Write-Title '5. OpenAI Endpoint Reachability & Latency'
if ($Offline) {
    Write-Info 'Skipped network checks (-Offline mode).'
} else {
    foreach ($url in @('https://chatgpt.com', 'https://auth.openai.com', 'https://api.openai.com')) {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try {
            $req = Invoke-WebRequest -Uri $url -Method Head -TimeoutSec 6 -UseBasicParsing
            $sw.Stop()
            Write-Pass "Reached $url (HTTP $([int]$req.StatusCode), ~$($sw.ElapsedMilliseconds) ms)."
        } catch {
            $sw.Stop()
            $statusCode = $_.Exception.Response.StatusCode.value__
            if ($statusCode) {
                Write-Pass "Reached $url (TLS handshake OK, HTTP $statusCode, ~$($sw.ElapsedMilliseconds) ms)."
            } else {
                Write-Action "Cannot reach $url from PowerShell (timeout / DNS / TLS blocked). Check proxy or TUN mode."
            }
        }
    }
}

# Summary
Write-Title 'Summary'
Write-Host "PASS: $($script:PassCount)  |  WARN: $($script:WarnCount)  |  ACTION: $($script:ActionCount)" -ForegroundColor White

if ($script:ActionCount -gt 0) {
    Write-Host "`nRecommended Next Steps:" -ForegroundColor Yellow
    Write-Host '  1. If exit IPv4/IPv6 is in an unsupported region (CN/HK/MO), switch to a clean US/JP/SG/EU node and route/disable IPv6.'
    Write-Host '  2. Remove leftover OPENAI_BASE_URL / relay variables in System Environment Variables or ~/.codex/config.toml.'
    Write-Host '  3. Enable TUN mode if endpoints time out or Codex hits Reconnecting 5/5.'
    Write-Host "  4. Re-authenticate: codex logout; codex  (select 'Sign in with ChatGPT')."
    Write-Host '  5. Full guide: docs\troubleshooting.md'
} else {
    Write-Host "`nEnvironment looks clean! See docs\codex-cli.md for subscription login & /status checks." -ForegroundColor Green
}
