<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="assets/banner.png" />
    <img src="assets/banner.png" alt="ProdClub Guide & Codex Toolkit — ChatGPT Plus/Pro 与 Gemini 选型、跨平台 Codex CLI 排错脚本与自有号免卡密直充指南" width="100%" />
  </picture>
</p>

<h1 align="center">ProdClub Guide &amp; Codex Toolkit</h1>

<p align="center">
  面向国内开发者的 <strong>ChatGPT Plus / Pro 订阅选型工具箱</strong>、<strong>跨平台 Codex CLI 排错脚本（macOS / Linux / Windows）</strong>与 <strong>ProdClub 自有号免卡密直充百科</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/价格快照核对-2026--12--26-1f6b4c?style=flat-square&labelColor=1f2328" alt="价格核对日期" />
  <img src="https://img.shields.io/badge/ChatGPT_Plus-¥128.88%2F月-3b4252?style=flat-square&labelColor=1f2328" alt="ChatGPT Plus 参考价" />
  <img src="https://img.shields.io/badge/Gemini_Pro-¥168%2F月-3b4252?style=flat-square&labelColor=1f2328" alt="Gemini Pro 参考价" />
  <img src="https://img.shields.io/badge/Codex_+1_接码-短效¥16.50_%2F_长效¥26.88-3b4252?style=flat-square&labelColor=1f2328" alt="Codex 接码参考价" />
  <img src="https://img.shields.io/badge/License-MIT-4b5563?style=flat-square&labelColor=1f2328" alt="MIT License" />
</p>

<p align="center">
  <a href="#一最新全档位参考价格核对于-2026-12-26"><strong>最新价格表</strong></a> ·
  <a href="#二12-秒看懂免卡密直充全流程"><strong>动图教程</strong></a> ·
  <a href="#三3-秒判断我的账号能不能充"><strong>可充自检</strong></a> ·
  <a href="#四跨平台开源工具箱macos--linux--windows"><strong>排错脚本</strong></a> ·
  <a href="https://prodclub.party/resources/plan-calculator/?utm_source=github&utm_medium=readme"><strong>在线选型计算器</strong></a> ·
  <a href="#五高频排错与答疑"><strong>降智/重连 FAQ</strong></a> ·
  <a href="https://prodclub.ai/r/E6Q49F"><strong>实时报价（E6Q49F）</strong></a>
</p>

> **3 秒速览（TL;DR）**：ProdClub 支持国内用户通过**支付宝 / USDT（BEP20 / Polygon / TRC20）** 将 ChatGPT Plus / Pro（10x·100 档 / 20x·200 档 / 50x·500 档）与个人 `@gmail.com` **Gemini Pro / Ultra（5x / 20x）** **直接开通到自己的个人账号**——免卡密（CDK）兑换、不换号、不交密码、服务费 `¥0`、30 天售后、未开通前可自助原路退款（开通生效后不支持无理由退款）。常用可复用优惠码：**`E6Q49F`**（核对日 Plus `¥128.88/月`、Pro 10x `¥685.80/月`、Gemini Pro `¥168/月`、Codex 美国 `+1` 接码当前在售短效 `¥16.50` / 长效参考 `¥26.88`）。本仓库同时开源 **macOS / Linux / Windows 跨平台 Codex 排错脚本**与**选型计算器**。

---

## 这个仓库提供什么？

| 模块 | 解决什么问题 | 零门槛入口 / 源码 |
| :--- | :--- | :--- |
| **最新价表与 Pro / Gemini 选型** | 覆盖 ChatGPT Plus、Pro 10x / 20x / 50x、Gemini Pro / Ultra 三档与 Codex `+1` 接码核对快照 | [在线计算器](https://prodclub.party/resources/plan-calculator/?utm_source=github&utm_medium=readme) · [`tools/plan-calculator.html`](tools/plan-calculator.html) |
| **Codex 跨平台自检脚本** | 一键排查出口地区与时区偏差（防降智）、IPv6 泄露、残留中转站 `OPENAI_BASE_URL`、真实 TUN 虚拟网卡（5 次重连）与三端点延迟 | macOS/Linux：[`codex-doctor.sh`](tools/codex-doctor.sh) · Win：[`codex-doctor.ps1`](tools/codex-doctor.ps1) |
| **Codex CLI 开箱配置包** | 官方订阅直连 `config.toml` 与项目级 `AGENTS.md` 规范模板，外加 SSH `--device-auth` 登录速查 | [`codex-starter/`](codex-starter/) |
| **全生命周期中文百科** | 免卡密图文、Session 正误对照、干净 IP 防降智与稳号清单、Codex 容量不足英文话术与 5 次重连排查、Team 拼车避坑、退款售后及 24 问 FAQ | [`docs/`](#六完整文档目录与深度阅读) |

---

## 一、最新全档位参考价格（核对于 2026-12-26）

以下为使用优惠码 **`E6Q49F`** 时的参考价快照，平台服务费 `¥0`，支持**支付宝人民币付款**（部分档位支持 USDT BEP20 / Polygon / TRC20）。实际结算金额、接码在售规格与售后条款以 [ProdClub 结算页（E6Q49F）](https://prodclub.ai/r/E6Q49F) 实时显示为准；历史记录见 [`CHANGELOG.md`](CHANGELOG.md)。

| 服务档位（含常见口语别名） | 官方标价 | 优惠参考价 | 折合日均 / 周期 | 5 小时短窗口限额 | 典型适用人群 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **ChatGPT Plus** | $20 / 月 | **¥128.88 / 月** | 约 ¥4.3 / 天 | 有（密集使用可能暂停） | 日常问答、写作学习、轻中度 Codex 辅助 |
| **ChatGPT Pro 10x**（Pro 100，原 5x 升级） | $100 / 月 | **¥685.80 / 月** | 约 ¥22.9 / 天 | **无 5 小时限额** | 90% 重度个人开发者与研究者的甜蜜点（10x 周额度） |
| **ChatGPT Pro 20x**（Pro 200） | $200 / 月 | **¥1,109 / 月** | 约 ¥37.0 / 天 | **无 5 小时限额** | 全天候多仓库 Codex 主力（**单位额度性价比最高**） |
| **ChatGPT Pro 50x**（Pro 500） | $500 / 月 | **¥3,549 / 月** | 约 ¥118.3 / 天 | **无 5 小时限额** | 极限高并发个人生产力与大规模自动化任务 |
| **Codex 美国 +1 短效接码** | — | **¥16.50 / 份** | 当前大厅在售 | — | 单次/短时验证，未收码或换号不收费（不含订阅） |
| **Codex 美国 +1 长效接码** | — | **¥26.88 / 份** | 21–30 天反复收码 | — | 与短效按上游供应切换，大厅通常仅上架其中一种 |
| **Gemini Pro**（个人 `@gmail.com`） | $20 / 月 | **¥168 / 月** | 约 ¥5.6 / 天 | — | Gemini 4 Neon + 5 TB 云盘 + Antigravity + YouTube Lite |
| **Gemini Ultra 5x** | $99 / 月 | **¥819 / 月** | 约 ¥27.3 / 天 | — | 5x 额度 + Gemini 4 Carbon + 20 TB 云盘 + 家庭版 YouTube |
| **Gemini Ultra 20x** | $199 / 月 | **¥1,549 / 月** | 约 ¥51.6 / 天 | — | 20x 顶配额度 + 30 TB 云盘 + 最高优先级通道 |

> **Gemini 开通说明（含 Antigravity 地区提醒）**：需使用普通个人 `@gmail.com` 账号（非 Workspace / 监护号，且当前无生效中的 Google One / Gemini 订阅、无外区家庭组或旧 Play 余额），无需交密码。**从未消费过的纯新空白 Gmail** 省去清旧卡步骤、几分钟即可直充；**有过消费记录的老号**在电脑端按步骤清空旧 Google 付款资料并导出 Cookie 提交即可自动开通（享 30 天质保）。**特别提醒**：若冲着 **Antigravity** 下单，请先确认该 Gmail 的「Google 账号服务关联地区」不在中国大陆（查看 `policies.google.com/terms` 并用免费态试登一次 Antigravity 确认无地区拦截后再充值，开通生效后不支持无理由退款）。完整 4 步准备见 [Gemini Pro / Ultra 选购指南](https://prodclub.party/guides/gemini-pro-ultra/?utm_source=github&utm_medium=readme)，对比见 [ChatGPT Plus vs Gemini Pro](https://prodclub.party/guides/chatgpt-plus-vs-gemini-pro/?utm_source=github&utm_medium=readme)。
>
> 不确定 ChatGPT 选哪一档？无需下载，直接打开 [**在线选型计算器 & 账号可充自检器**](https://prodclub.party/resources/plan-calculator/?utm_source=github&utm_medium=readme)（开源离线源码见 [`tools/plan-calculator.html`](tools/plan-calculator.html)）；深度对比见 [`docs/plans.md`](docs/plans.md)。

---

## 二、12 秒看懂免卡密直充全流程

自有账号直充**无需购买卡密（CDK）再去第三方网站手动核销**，也**不需要交出账号密码**，在同一个订单页提交一次一次性 Session，通常 **1–2 分钟** 自动开通完成。

<sub>注：以下动图与步骤图均为与主站同源的双主题（冰川白玉 / 曜石水银）<strong>脱敏 1:1 流程示意图</strong>——画面中展示的 ¥168 / ¥800 等均为<strong>官方原价示例</strong>（经带码 <code>E6Q49F</code> 进入结算页自动享折），订单号、邮箱、二维码与 Session 均为虚构占位数据。</sub>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/walkthrough-dark.gif" />
    <source media="(prefers-color-scheme: light)" srcset="assets/walkthrough.gif" />
    <img src="assets/walkthrough.gif" alt="ProdClub 免卡密直充 5 步循环动图示意（官方原价示例）" width="100%" />
  </picture>
</p>

> 想自己动手点一遍？可访问在线主站体验完整交互版：[prodclub.party 1:1 交互演示](https://prodclub.party/?utm_source=github&utm_medium=readme)

<details>
<summary><strong>点击展开：5 张 Retina 高清分步静图（支持随 GitHub 明暗主题自动切换）</strong></summary>

#### 第 1 步：在资源大厅挑选套餐（画面为官方原价示例，经带码 `E6Q49F` 结算页自动享折）

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/step-1-plans-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="assets/step-1-plans.png" />
  <img src="assets/step-1-plans.png" alt="Step 1 选择档位与官方原价示例" width="100%" />
</picture>

#### 第 2 步：核对买家须知与 30 天售后条款，填写常用邮箱（免注册）

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/step-2-order-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="assets/step-2-order.png" />
  <img src="assets/step-2-order.png" alt="Step 2 核对售后条款并填邮箱下单" width="100%" />
</picture>

#### 第 3 步：使用支付宝或 USDT 扫码付款（服务费 ¥0，付完自动推进）

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/step-3-pay-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="assets/step-3-pay.png" />
  <img src="assets/step-3-pay.png" alt="Step 3 扫码付款与收款回执" width="100%" />
</picture>

#### 第 4 步：获取并粘贴一次性 Session（不交密码 · 未开通前随时可点「申请退款」）
在浏览器登录自己的 ChatGPT 账号后，打开 `https://chatgpt.com/api/auth/session`，按 `Ctrl + A`（macOS 为 `⌘ + A`）全选整页 JSON 复制，粘贴回订单页自动识别邮箱并提交：

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/step-4-session-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="assets/step-4-session.png" />
  <img src="assets/step-4-session.png" alt="Step 4 提交一次性 Session 或申请退款" width="100%" />
</picture>

#### 第 5 步：约 1–2 分钟自动完成，原账号聊天记录与设置全部保留

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/step-5-done-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="assets/step-5-done.png" />
  <img src="assets/step-5-done.png" alt="Step 5 自动开通完成与会员开通回执" width="100%" />
</picture>

</details>

### 第 4 步高频避坑：Session 复制正误 3 秒对照

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/session-check-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="assets/session-check.png" />
    <img src="assets/session-check.png" alt="chatgpt.com/api/auth/session 复制正误 3 秒对照卡" width="100%" />
  </picture>
</p>

### 为什么不交密码也能安全直充？（Session 一次性边界）

```mermaid
sequenceDiagram
    participant U as 你（本人浏览器）
    participant C as chatgpt.com（官方）
    participant P as ProdClub 订单页
    U->>P: 1. 留常用邮箱并扫码付款（不提供密码）
    U->>C: 2. 自行登录 ChatGPT 并打开 /api/auth/session
    C-->>U: 3. 返回临时 Session JSON
    U->>P: 4. 仅粘贴到已付款订单页（未开通前可一键退款）
    P->>C: 5. 自动完成订阅开通并销毁 Session
    P-->>U: 6. 约 1–2 分钟显示完成，刷新原号即可使用
    Note over U,C: 可选加固：开通后可在 ChatGPT 设置里「退出全部设备」并重登
```

> 完整图文细节、退款与 5% 税点开票规则见 [`docs/step-by-step.md`](docs/step-by-step.md)。

---

## 三、3 秒判断：我的账号能不能充？

下单前先对照下方决策树，避免因旧订阅未取消、iOS 宽限期或脏 IP 踩坑（拿不准节点干净度可先测 [ProdClub 免费 IP 检测页](https://prodclub.ai/check/ip?pc=E6Q49F)）：

```mermaid
flowchart TD
    A["开始：核对你的 ChatGPT 账号"] --> B{"是个人账号吗？"}
    B -- "否（Team / Business / Enterprise）" --> X1["暂不支持直充，请改用个人账号"]
    B -- "是（个人账号）" --> C{"当前是否有有效付费订阅？"}
    C -- "无（免费版 Free）" --> D{"是否为刚注册的新号？"}
    D -- "是" --> W1["技术可充，核心先确认出口 IP 干净稳定 + 开 TUN + 绑 2FA（光靠干等救不了脏 IP）"]
    D -- "否（成熟个人号）" --> OK1["可直接开通 Plus 或 Pro（支付宝 / USDT 均可）"]
    C -- "有：菲区 Plus 想升 Pro" --> E{"选择支付宝还是 USDT？"}
    E -- "支付宝" --> OK2["可直接覆盖升级 Pro（无论原菲区订阅在哪儿订的，升级成功后系统自动原路退差价，无需申请、无需联系客服）"]
    E -- "USDT" --> W2["USDT 不支持覆盖升级，请改用支付宝或等 Plus 到期"]
    C -- "有：非菲区 Plus / iOS 过期 72 小时内" --> W3["先在原渠道取消自动续费，等彻底变回 Free（iOS 等满约 72h）后再充"]
```

---

## 四、跨平台开源工具箱（macOS / Linux / Windows）

`codex-doctor` **v2.1** 为**纯本地只读脚本**，**绝不读取或上传任何密码、API Key 原文或 Session**，且默认**隐藏你的真实公网 IPv4 / IPv6**，诊断结果可直接放心贴进 Issue 求助。

### 检查项目一览
- **出口地区 + 时区 + IPv6 泄露检测（防降智）**：加 `--ip-check` / `-IpCheck` 自动核对出口是否落入 OpenAI 不支持地区（如 `CN / HK / MO`）、比对本机与节点时区（支持 `ipinfo.io` / `ipapi.co` / `ifconfig.co` 三源兜底），并顺手排查双栈 IPv6 泄露；
- **残留中转站环境变量**：扫描当前 Shell / Windows 环境变量及配置文件（含 fish / PowerShell）中的 `OPENAI_BASE_URL`、`OPENAI_API_KEY`；
- **真实 TUN 虚拟网卡（`Reconnecting 5/5`）**：精准过滤 macOS 系统自带链路本地 `utun0/1/2` 误报，检测真实活跃 IPv4 TUN / Linux `tun` / Windows `Wintun / WireGuard` 状态；
- **CLI 与安全权限**：检测 `node`、`codex --version`、`~/.codex/config.toml` 自定义覆盖及 `auth.json` 文件权限；
- **三端点 TLS 延迟**：分别测试 `chatgpt.com`、`auth.openai.com`、`api.openai.com` 连通性与首包延迟（`ms`），Windows 强制启用 TLS 1.2 兼容老 Win10。

### macOS / Linux 运行方式

```bash
# 方式 1：clone 完整仓库运行（支持 --ip-check / --offline）
git clone https://github.com/Dwightsnk/prodclub.git
cd prodclub
bash tools/codex-doctor.sh --ip-check

# 方式 2：仅下载单文件（建议先查看源码再运行）
curl -fsSL https://raw.githubusercontent.com/Dwightsnk/prodclub/main/tools/codex-doctor.sh -o codex-doctor.sh
bash codex-doctor.sh --offline
```

### Windows（PowerShell 5.1 / 7+）运行方式

```powershell
# 克隆仓库后运行（支持 -IpCheck / -Offline）
powershell -ExecutionPolicy Bypass -File tools\codex-doctor.ps1 -IpCheck

# 纯离线本地检查（不发任何网络请求）
powershell -ExecutionPolicy Bypass -File tools\codex-doctor.ps1 -Offline
```

---

## 五、高频排错与答疑

<details>
<summary><strong>1. 防降智、Codex 报「所选模型当前容量不足」或 Reconnecting 5/5 怎么办？</strong></summary>

1. 先运行自检脚本（macOS/Linux：`bash tools/codex-doctor.sh --ip-check`；Windows：`tools\codex-doctor.ps1 -IpCheck`）并结合官网免费的 [IP 质量检测页](https://prodclub.ai/check/ip?pc=E6Q49F)，排查**出口 IP 污染/不支持地区**、**IPv6 泄露**、**系统时区偏差**、**残留中转站 `OPENAI_BASE_URL` / `OPENAI_API_KEY`** 与 **真实 TUN 网卡状态**；若更换干净节点并用无痕窗口测试仍降智，可尝试**退出登录静置 1–2 天**后再在稳定节点重登复测（有实际用户反馈周末退出两天后恢复，属个案经验）；
2. 若遇到 **「所选模型当前容量不足。请尝试更换模型。」**：先别急着换号或反复改密——它与个人用量耗尽、账号风控是三件不同的事。先查 `status.openai.com` 与 `/status` 并尝试换模型等待；持续复现时先在 Codex 内提交反馈保存会话 ID，再在 `help.openai.com` 分步确认账号状态并请求转人工，详看 [`docs/troubleshooting.md`](docs/troubleshooting.md)；
3. 决定稳不稳的核心第一要素是**稳定、低污染的支持地区 IP + 一人独享 + 开启 2FA**（光靠免费版等 3–7 天救不了脏 IP），日常避免重置前突击开大量并发与接入第三方反代。
</details>

<details>
<summary><strong>2. 支持支付宝还是微信支付？有手续费吗？</strong></summary>

当前全线商品支持**支付宝人民币扫码付款**，部分档位支持 **USDT（BEP20 / Polygon / TRC20）**，平台服务费 `¥0`。关于**微信支付**：目前结算以支付宝和 USDT 为主，是否临时开放微信通道请以实时订单结算页显示为准（不提前虚标）。
</details>

<details>
<summary><strong>3. 自有账号代充会封号或掉订阅吗？聊天记录会丢吗？</strong></summary>

**正常个人独享使用一般不会封号，也不会掉订阅，原有历史对话和设置全部保留。** 真正容易触发风控的是多人共用合租号、第三方反代中转或自动化脚本滥用。售后期内若订阅异常，凭订单号联系平台官方客服按报价「售后条款」处理。详见 [`docs/safety-and-renew.md`](docs/safety-and-renew.md)。
</details>

<details>
<summary><strong>4. 「菲区」是什么意思？以后用 ChatGPT 要挂菲律宾节点吗？</strong></summary>

「菲区」仅指充值结算渠道所在地区，开通后的订阅权益与官网直充一致，**日常使用时不需要挂菲律宾节点**，正常干净地区节点均可。且菲区 Plus / 低档 Pro 用支付宝可直接覆盖升级更高档 Pro：无论原来的菲区订阅是在 ProdClub 还是在其他平台订的，升级成功后**系统都会自动原路退差价，无需申请、无需联系客服**（金额以官方核算为准）。
</details>

<details>
<summary><strong>5. 买了 ChatGPT Plus / Pro，用 Codex CLI 还需要另充 OpenAI API 余额吗？</strong></summary>

**不需要。** 在官方 Codex CLI 中选择 `Sign in with ChatGPT` 登录，直接消耗 Plus / Pro 订阅内自带的 Codex 额度；只有你自己开发程序调用 API Key 时才走独立的按 Token 计费账单。安装、清中转站配置与美国 `+1` 接码（当前在售短效 `¥16.50` / 长效参考 `¥26.88`，未收码或换号不收费）详见 [`docs/codex-cli.md`](docs/codex-cli.md)。
</details>

<details>
<summary><strong>6. 没开通成功或不想要了能退款吗？充上后还能退吗？可以开发票吗？</strong></summary>

- **未开通退款**：付款后尚未开通前，可在订单页直接点击「申请退款」，全额原路退回付款账户（支付宝一般 24 小时内到账）；
- **开通生效后不可无理由退**：订阅一旦充值生效到你的个人账号，即不支持无理由退款、折算退费或换绑其他账号（生效后按条款享 30 天订阅异常售后）；
- **开发票**：带「可开发票」标记的报价，开通成功后联系平台客服即可开票（另收 5% 税点）。
</details>

> 全部 24 条高频 QA（含 Team 拼车避坑、Go 对比、退款边界与 Gemini 准备）见 [`docs/faq.md`](docs/faq.md)。

---

## 六、完整文档目录与深度阅读

### 本仓库文档（`docs/`）
- [`docs/plans.md`](docs/plans.md) — Plus 与 Pro 10x（Pro 100）/ 20x（Pro 200）/ 50x（Pro 500）深度选购、代充 vs 成品号 vs 合租、API 计费区别
- [`docs/step-by-step.md`](docs/step-by-step.md) — 免卡密直充 5 步保姆级教程、Session 正误对照、可充账号边界、退款与开票说明
- [`docs/troubleshooting.md`](docs/troubleshooting.md) — 干净稳定 IP 稳号清单、防降智、Codex「容量不足」转人工 SOP、`Reconnecting 5/5` 与信用卡被拒排查
- [`docs/codex-cli.md`](docs/codex-cli.md) — Codex CLI 全平台安装、订阅直连、美国 `+1` 长效/短效接码、限额机制与 vs Claude Code 对比
- [`docs/safety-and-renew.md`](docs/safety-and-renew.md) — 封号真相、Session 安全加固、网页 / App Store / Google Play 取消自动续费指南
- [`docs/faq.md`](docs/faq.md) — 24 条全量高频答疑速查（含 Team 拼车、Go 对比、退款与 Gemini）
- [`CHANGELOG.md`](CHANGELOG.md) — 价格快照变动与工具迭代日志

### 在线深度专题与工具（AI PASS · `prodclub.party`）
- [首页与 1:1 交互购买演示](https://prodclub.party/?utm_source=github&utm_medium=readme) · [**在线档位计算器 & 可充自检器**](https://prodclub.party/resources/plan-calculator/?utm_source=github&utm_medium=readme) · [OpenAI & Codex 官方动态（含实时状态条）](https://prodclub.party/updates/?utm_source=github&utm_medium=readme)
- [ChatGPT Pro 10x、20x、50x 怎么选](https://prodclub.party/guides/chatgpt-pro-tiers/?utm_source=github&utm_medium=readme) · [ChatGPT Plus vs Gemini Pro 对比](https://prodclub.party/guides/chatgpt-plus-vs-gemini-pro/?utm_source=github&utm_medium=readme) · [Gemini Pro / Ultra 5x / 20x 对比与准备教程](https://prodclub.party/guides/gemini-pro-ultra/?utm_source=github&utm_medium=readme) · [Plus 升级 Pro 与退差价说明](https://prodclub.party/guides/chatgpt-plus-to-pro/?utm_source=github&utm_medium=readme)
- [国内注册 ChatGPT 账号与稳号清单](https://prodclub.party/guides/chatgpt-register/?utm_source=github&utm_medium=readme) · [Business（原 Team）vs Plus 拼车避坑](https://prodclub.party/guides/chatgpt-team-vs-plus/?utm_source=github&utm_medium=readme) · [ChatGPT Go（$8）vs Plus 区别](https://prodclub.party/guides/chatgpt-go-vs-plus/?utm_source=github&utm_medium=readme) · [退款与售后边界说明](https://prodclub.party/guides/prodclub-refund/?utm_source=github&utm_medium=readme)
- [Codex CLI vs Claude Code 对比](https://prodclub.party/guides/codex-cli-vs-claude-code/?utm_source=github&utm_medium=readme) · [2026 国内怎么开通 ChatGPT Plus](https://prodclub.party/guides/china-chatgpt-plus/?utm_source=github&utm_medium=readme) · [到期续费与取消自动续费](https://prodclub.party/guides/chatgpt-renew/?utm_source=github&utm_medium=readme)
- [企业报销与 5% 税点开票](https://prodclub.party/guides/chatgpt-invoice/?utm_source=github&utm_medium=readme) · [Codex CLI 安装与登录](https://prodclub.party/guides/codex-cli-setup/?utm_source=github&utm_medium=readme) · [Awesome Codex CLI 中文导览](https://prodclub.party/resources/awesome-codex-cli/?utm_source=github&utm_medium=readme) · [更多 AI 技术笔记](https://prodclub.party/blog/?utm_source=github&utm_medium=readme)

---

## 咨询与透明披露

- **实时报价与下单入口**：[ProdClub 优惠入口（`E6Q49F`）](https://prodclub.ai/r/E6Q49F)
- **选购前咨询**（档位区别、流程核对）：QQ `2079651488`（**请勿向任何聊天窗口发送账号密码、Session 或订单链接**；已下单订单的交付、退款与售后请直接通过 ProdClub 订单页联系平台官方客服）
- **透明披露**：本仓库为独立的开源排错工具与使用指南整理，并非 OpenAI 或 ProdClub 官方仓库。文中部分入口包含邀请参数（`E6Q49F`），通过入口下单可能产生推广收益；所有价格、交付规则与售后服务均以 ProdClub 实时订单页为准。
