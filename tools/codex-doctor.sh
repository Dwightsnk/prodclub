#!/usr/bin/env bash
# codex-doctor.sh v2.1 — Read-only local diagnostic tool for Codex CLI & ChatGPT (macOS / Linux)
# License: MIT | Repo: https://github.com/Dwightsnk/prodclub
# Privacy: Strictly read-only. Never reads, prints, or uploads passwords, API keys, or Sessions.
#          Output hides your raw public IPv4/IPv6 so logs are safe to share in Issues.

set -u

VERSION="2.1.0"
OFFLINE=0
IP_CHECK=0
NO_COLOR=0

for arg in "$@"; do
  case "$arg" in
    --offline)   OFFLINE=1 ;;
    --ip-check)  IP_CHECK=1 ;;
    --no-color)  NO_COLOR=1 ;;
    -v|--version)
      echo "codex-doctor.sh v${VERSION}"
      exit 0
      ;;
    -h|--help)
      cat <<'EOF'
Usage: bash tools/codex-doctor.sh [OPTIONS]

Read-only local environment doctor for ChatGPT Plus / Pro & Codex CLI (macOS / Linux).
Checks:
  1. Local system timezone, OpenAI unsupported-region check, exit-IP timezone alignment,
     and IPv6 egress leak detection (--ip-check, with multi-source fallback)
  2. Conflicting third-party relay env vars (OPENAI_BASE_URL / OPENAI_API_KEY)
  3. Shell proxy & active IPv4 TUN / utun virtual NIC status for 'Reconnecting 5/5'
  4. Node.js, Codex CLI, ~/.codex/config.toml overrides, and auth file permissions
  5. HTTPS TLS handshake & latency check for chatgpt.com, auth.openai.com, api.openai.com

Options:
  --ip-check   Compare local timezone & region against exit IPv4/IPv6 (raw IP stays hidden)
  --offline    Skip all network requests (strictly local checks only)
  --no-color   Disable ANSI terminal colors
  -v,--version Show script version
  -h, --help   Show this help message
EOF
      exit 0
      ;;
    *)
      echo "Unknown option: $arg (use --help)" >&2
      exit 1
      ;;
  esac
done

if [ "$NO_COLOR" -eq 0 ] && [ -t 1 ]; then
  C_RESET='\033[0m'
  C_BOLD='\033[1m'
  C_DIM='\033[2m'
  C_GREEN='\033[32m'
  C_YELLOW='\033[33m'
  C_RED='\033[31m'
  C_BLUE='\033[34m'
else
  C_RESET='' C_BOLD='' C_DIM='' C_GREEN='' C_YELLOW='' C_RED='' C_BLUE=''
fi

PASS_COUNT=0
WARN_COUNT=0
ACTION_COUNT=0

pass()   { PASS_COUNT=$((PASS_COUNT + 1));   printf "${C_GREEN}[PASS]${C_RESET}   %s\n" "$1"; }
warn()   { WARN_COUNT=$((WARN_COUNT + 1));   printf "${C_YELLOW}[WARN]${C_RESET}   %s\n" "$1"; }
action() { ACTION_COUNT=$((ACTION_COUNT + 1)); printf "${C_RED}[ACTION]${C_RESET} %s\n" "$1"; }
info()   { printf "${C_BLUE}[INFO]${C_RESET}   %s\n" "$1"; }
title()  { printf "\n${C_BOLD}== %s ==${C_RESET}\n" "$1"; }

is_unsupported_region() {
  local cc
  cc="$(printf '%s' "$1" | tr '[:lower:]' '[:upper:]')"
  case "$cc" in
    CN|HK|MO|RU|BY|IR|KP|SY|CU|VE) return 0 ;;
    *) return 1 ;;
  esac
}

extract_json_str() {
  printf '%s' "$1" | sed -n "s/.*\"$2\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n 1
}

fetch_exit_geo() {
  local body tz cc
  REMOTE_TZ=""
  REMOTE_CC=""
  GEO_SOURCE=""

  # Primary: ipinfo.io
  body="$(curl -4 -sS --connect-timeout 4 --max-time 6 "https://ipinfo.io/json" 2>/dev/null || true)"
  tz="$(extract_json_str "$body" "timezone")"
  cc="$(extract_json_str "$body" "country")"
  if [ -n "$tz" ]; then
    REMOTE_TZ="$tz"
    REMOTE_CC="$(printf '%s' "$cc" | tr '[:lower:]' '[:upper:]')"
    GEO_SOURCE="ipinfo.io"
    return 0
  fi

  # Fallback 1: ipapi.co (helps when shared proxy IPs hit ipinfo 429)
  body="$(curl -4 -sS --connect-timeout 4 --max-time 6 "https://ipapi.co/json/" 2>/dev/null || true)"
  tz="$(extract_json_str "$body" "timezone")"
  cc="$(extract_json_str "$body" "country_code")"
  if [ -n "$tz" ]; then
    REMOTE_TZ="$tz"
    REMOTE_CC="$(printf '%s' "$cc" | tr '[:lower:]' '[:upper:]')"
    GEO_SOURCE="ipapi.co"
    return 0
  fi

  # Fallback 2: ifconfig.co
  body="$(curl -4 -sS --connect-timeout 4 --max-time 6 -H "Accept: application/json" "https://ifconfig.co/json" 2>/dev/null || true)"
  tz="$(extract_json_str "$body" "time_zone")"
  cc="$(extract_json_str "$body" "country_iso")"
  if [ -n "$tz" ]; then
    REMOTE_TZ="$tz"
    REMOTE_CC="$(printf '%s' "$cc" | tr '[:lower:]' '[:upper:]')"
    GEO_SOURCE="ifconfig.co"
    return 0
  fi

  return 1
}

printf "${C_BOLD}Codex CLI & ChatGPT Environment Doctor v%s${C_RESET}\n" "$VERSION"
printf "${C_DIM}Read-only local check · Never reads passwords, API key values, or Sessions${C_RESET}\n"

# 1. OS, Timezone, Exit Region & IPv6 Leak Check
title "1. System, Timezone & Exit Region (Anti-Downgrade Check)"
OS_NAME="$(uname -s)"
TZ_ABBR="$(date +%Z)"
TZ_OFFSET="$(date +%z)"
TZ_IANA="unknown"

if [ -L /etc/localtime ]; then
  TZ_IANA="$(readlink /etc/localtime | sed 's|.*/zoneinfo/||')"
elif [ -f /etc/timezone ]; then
  TZ_IANA="$(cat /etc/timezone)"
fi

info "OS: ${OS_NAME} · Local Timezone: ${TZ_IANA} (${TZ_ABBR} ${TZ_OFFSET})"

if [ "$IP_CHECK" -eq 1 ] && [ "$OFFLINE" -eq 0 ] && command -v curl >/dev/null 2>&1; then
  if fetch_exit_geo; then
    info "Exit Node Region: ${REMOTE_CC:-unknown} · Exit Timezone: ${REMOTE_TZ} (via ${GEO_SOURCE}, raw IP hidden)"
    if [ -n "$REMOTE_CC" ] && is_unsupported_region "$REMOTE_CC"; then
      action "Exit region '${REMOTE_CC}' is NOT supported by OpenAI — switch to a clean US/JP/SG/EU node to avoid 403 or model downgrade."
    else
      pass "Exit region (${REMOTE_CC:-unknown}) is outside common OpenAI-blocked regions."
    fi

    if [ "$REMOTE_TZ" = "$TZ_IANA" ]; then
      pass "Local timezone exactly matches your exit node timezone (${REMOTE_TZ})."
    else
      warn "Timezone mismatch: local is '${TZ_IANA}', exit node is '${REMOTE_TZ}'."
      if [ "$OS_NAME" = "Darwin" ]; then
        info "macOS fix: System Settings -> General -> Date & Time, or run: sudo systemsetup -settimezone ${REMOTE_TZ}"
      else
        info "Linux fix: sudo timedatectl set-timezone ${REMOTE_TZ}"
      fi
    fi

    # IPv6 dual-stack leak check (fetches ISO country code only; raw IPv6 is never queried or printed)
    V6_CC="$(curl -6 -sS --connect-timeout 2 --max-time 4 "https://ifconfig.co/country-iso" 2>/dev/null | tr -d '[:space:]' | tr '[:lower:]' '[:upper:]' || true)"
    if [ -z "$V6_CC" ] || ! printf '%s' "$V6_CC" | grep -Eq '^[A-Z]{2}$'; then
      V6_CC="$(curl -6 -sS --connect-timeout 2 --max-time 4 "https://ipapi.co/country/" 2>/dev/null | tr -d '[:space:]' | tr '[:lower:]' '[:upper:]' || true)"
    fi
    if printf '%s' "$V6_CC" | grep -Eq '^[A-Z]{2}$'; then
      if is_unsupported_region "$V6_CC"; then
        action "Possible IPv6 leak: IPv6 exits via unsupported region '${V6_CC}' while IPv4 exits via '${REMOTE_CC:-unknown}'. Route IPv6 via TUN/proxy or disable IPv6."
      elif [ -n "$REMOTE_CC" ] && [ "$V6_CC" != "$REMOTE_CC" ]; then
        warn "IPv6 exit region (${V6_CC}) differs from IPv4 (${REMOTE_CC}) — dual-stack region split can trigger risk control."
      else
        pass "IPv6 exit region (${V6_CC}) aligns with IPv4 (${REMOTE_CC:-unknown})."
      fi
    else
      info "No direct IPv6 egress detected (no IPv6 leak risk)."
    fi
  else
    warn "Could not fetch exit node timezone/region (ipinfo.io / ipapi.co / ifconfig.co all unreachable or rate-limited)."
  fi
elif [ "$TZ_OFFSET" = "+0800" ] || [ "$TZ_IANA" = "Asia/Shanghai" ] || [ "$TZ_IANA" = "Asia/Chongqing" ]; then
  warn "System timezone is UTC+8 (${TZ_IANA}). If you use US/JP/EU nodes and see ChatGPT downgrade, align timezone with your node (tip: run with --ip-check)."
else
  pass "System timezone (${TZ_IANA} ${TZ_OFFSET}) is non-UTC+8; run with --ip-check to verify exact match with your exit node."
fi

# 2. Conflicting OpenAI / Relay Env Vars
title "2. OpenAI & Third-Party Relay Environment Variables"
CONFLICT_VARS=(OPENAI_API_KEY OPENAI_BASE_URL OPENAI_API_BASE OPENAI_ORG_ID OPENAI_PROJECT_ID)
FOUND_ENV=0

for v in "${CONFLICT_VARS[@]}"; do
  val="$(printenv "$v" 2>/dev/null || true)"
  if [ -n "$val" ]; then
    FOUND_ENV=1
    if [ "$v" = "OPENAI_BASE_URL" ] || [ "$v" = "OPENAI_API_BASE" ]; then
      action "Detected ${v}=${val} — overrides official ChatGPT subscription login in Codex CLI."
    else
      warn "Detected ${v} is set (value hidden). Unset it if you intend to use Plus/Pro subscription login."
    fi
  fi
done

if [ "$FOUND_ENV" -eq 0 ]; then
  pass "No conflicting OPENAI_* relay environment variables found in current shell."
fi

RC_HITS=()
for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.bash_profile" "$HOME/.profile" "$HOME/.zprofile" "$HOME/.config/fish/config.fish"; do
  if [ -f "$rc" ]; then
    if grep -Eq '^[[:space:]]*(export|set([[:space:]]+-[a-zA-Z]+)*)[[:space:]]+(OPENAI_BASE_URL|OPENAI_API_BASE|OPENAI_API_KEY)([[:space:]]|=)' "$rc" 2>/dev/null; then
      RC_HITS+=("$rc")
    fi
  fi
done

if [ "${#RC_HITS[@]}" -gt 0 ]; then
  warn "Found persisted OPENAI_* exports in: ${RC_HITS[*]}"
  info "Tip: comment out old relay exports, reload your shell, then run: codex logout && codex"
else
  pass "No persisted OPENAI_BASE_URL / OPENAI_API_KEY exports in common shell profiles."
fi

# 3. Proxy & Active Virtual NIC (TUN) Check
title "3. Proxy & Virtual Network Interface (Reconnecting 5/5 Check)"
PROXY_FOUND=0
for pv in http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY; do
  pval="$(printenv "$pv" 2>/dev/null || true)"
  if [ -n "$pval" ]; then
    PROXY_FOUND=1
    info "Shell proxy set: ${pv}=${pval}"
  fi
done

TUN_IFACES=""
if [ "$OS_NAME" = "Darwin" ] && command -v ifconfig >/dev/null 2>&1; then
  # Filter out macOS built-in link-local-only utun interfaces (e.g. iCloud/system utun0/1/2)
  # and match only UP utun interfaces carrying a non-loopback IPv4 address.
  TUN_IFACES="$(ifconfig 2>/dev/null | awk '
    /^[^[:space:]]/ {
      if (iface != "" && up && inet) print iface;
      iface = ""; up = 0; inet = 0;
      if ($1 ~ /^utun[0-9]+:$/) {
        iface = $1; sub(/:$/, "", iface);
        up = ($0 ~ /UP/);
      }
    }
    /^[[:space:]]+inet [0-9]/ {
      if (iface != "" && $2 !~ /^127\./) inet = 1;
    }
    END {
      if (iface != "" && up && inet) print iface;
    }
  ' | tr '\n' ' ' | sed 's/[[:space:]]*$//')"
elif command -v ip >/dev/null 2>&1; then
  TUN_IFACES="$(ip -o -4 addr show up 2>/dev/null | awk '$2 ~ /^(tun|utun|Meta|mihomo|singbox|clash|wg)/ {print $2}' | sort -u | tr '\n' ' ' | sed 's/[[:space:]]*$//')"
fi

if [ -n "$TUN_IFACES" ]; then
  pass "Active IPv4 virtual network interface (TUN) detected: ${TUN_IFACES} — reduces SSE/WebSocket drops ('Reconnecting 5/5')."
elif [ "$PROXY_FOUND" -eq 1 ]; then
  warn "Shell HTTP(S)_PROXY set without an active IPv4 TUN interface. If Codex hits 'Reconnecting 5/5', enable TUN mode."
else
  warn "No shell proxy or active IPv4 TUN interface detected (system link-local utun ignored). Verify terminal traffic routes cleanly to OpenAI."
fi

# 4. Node.js, Codex CLI, Config & Auth File Permissions
title "4. Node.js, Codex CLI & Local Config Safety"
if command -v node >/dev/null 2>&1; then
  NODE_VER="$(node -v 2>/dev/null || echo unknown)"
  pass "Node.js found: ${NODE_VER}"
else
  warn "Node.js not found in PATH (only needed if installing Codex via npm)."
fi

if command -v codex >/dev/null 2>&1; then
  CODEX_VER="$(codex --version 2>/dev/null | head -n 1 || echo installed)"
  pass "Codex CLI found: ${CODEX_VER}"
else
  warn "Codex CLI not found in PATH. Install: curl -fsSL https://chatgpt.com/codex/install.sh | sh (or brew install --cask codex)"
fi

CODEX_CFG="$HOME/.codex/config.toml"
if [ -f "$CODEX_CFG" ]; then
  if grep -Eq '^[[:space:]]*(base_url|model_provider)[[:space:]]*=' "$CODEX_CFG" 2>/dev/null; then
    warn "~/.codex/config.toml defines custom 'base_url' or 'model_provider'. Confirm it isn't an old relay."
  else
    pass "~/.codex/config.toml present with no relay override detected."
  fi
else
  info "~/.codex/config.toml not present yet (see codex-starter/config.example.toml for a clean template)."
fi

CODEX_AUTH="$HOME/.codex/auth.json"
if [ -f "$CODEX_AUTH" ]; then
  if [ "$OS_NAME" = "Darwin" ]; then
    PERM="$(stat -f '%Lp' "$CODEX_AUTH" 2>/dev/null || echo unknown)"
  else
    PERM="$(stat -c '%a' "$CODEX_AUTH" 2>/dev/null || echo unknown)"
  fi
  if [ "$PERM" = "600" ] || [ "$PERM" = "400" ]; then
    pass "~/.codex/auth.json permissions are locked down (${PERM})."
  elif [ "$PERM" != "unknown" ]; then
    warn "~/.codex/auth.json has broad permissions (${PERM}). Restrict with: chmod 600 ~/.codex/auth.json"
  fi
fi

# 5. Three-Endpoint HTTPS TLS & Latency Check
title "5. OpenAI Endpoint Reachability & Latency"
if [ "$OFFLINE" -eq 1 ]; then
  info "Skipped network checks (--offline mode)."
elif command -v curl >/dev/null 2>&1; then
  for endpoint in "https://chatgpt.com" "https://auth.openai.com" "https://api.openai.com"; do
    RESULT="$(curl -sS -o /dev/null -w '%{http_code} %{time_starttransfer}' --connect-timeout 5 --max-time 8 "$endpoint" 2>/dev/null || echo "000 0")"
    HTTP_CODE="${RESULT%% *}"
    TTFB_SEC="${RESULT#* }"
    TTFB_MS="$(awk -v s="$TTFB_SEC" 'BEGIN { printf "%.0f", s * 1000 }' 2>/dev/null || echo "?")"
    if [ "$HTTP_CODE" = "000" ]; then
      action "Cannot reach ${endpoint} from terminal (timeout / DNS / TLS blocked). Check proxy or TUN mode."
    elif [ "$HTTP_CODE" = "403" ] || [ "$HTTP_CODE" = "401" ] || [ "$HTTP_CODE" = "404" ] || [ "$HTTP_CODE" = "421" ]; then
      pass "Reached ${endpoint} (TLS handshake OK, HTTP ${HTTP_CODE}, TTFB ~${TTFB_MS} ms)."
    else
      pass "Reached ${endpoint} (HTTP ${HTTP_CODE}, TTFB ~${TTFB_MS} ms)."
    fi
  done
else
  warn "curl not installed; skipped reachability check."
fi

# Summary
title "Summary"
printf "PASS: ${C_GREEN}%d${C_RESET}  |  WARN: ${C_YELLOW}%d${C_RESET}  |  ACTION: ${C_RED}%d${C_RESET}\n" "$PASS_COUNT" "$WARN_COUNT" "$ACTION_COUNT"

if [ "$ACTION_COUNT" -gt 0 ]; then
  printf "\n${C_YELLOW}Recommended Next Steps:${C_RESET}\n"
  printf "  1. If exit IPv4/IPv6 is in an unsupported region (e.g. CN/HK/MO), switch to a clean US/JP/SG/EU node and route/disable IPv6.\n"
  printf "  2. Remove leftover OPENAI_BASE_URL / relay overrides in your shell or ~/.codex/config.toml.\n"
  printf "  3. Enable TUN mode if terminal endpoints time out or Codex hits Reconnecting 5/5.\n"
  printf "  4. Re-authenticate: codex logout && codex  (select 'Sign in with ChatGPT').\n"
  printf "  5. Full guide: docs/troubleshooting.md\n"
else
  printf "\n${C_GREEN}Environment looks clean!${C_RESET} See docs/codex-cli.md for subscription login & /status checks.\n"
fi
