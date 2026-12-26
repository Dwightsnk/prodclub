# 更新日志（Changelog）

本文件记录本仓库的参考价快照同步、工具脚本迭代与排错文档更新。所有价格均为核对当日的静态快照，实时金额以 ProdClub 结算页为准。

## [2026-12-26 v2026.12.9] ChatGPT Plus 参考价同步（¥128.88/月）

### 价格快照同步（优惠码 `E6Q49F`，核对于 2026-12-26）
- **ChatGPT Plus**：`¥126.88` → **`¥128.88 / 月`**（上调 ¥2.00，官方 $20/月）；
- ChatGPT Pro（10x `¥685.80` / 20x `¥1,109` / 50x `¥3,549`）、Gemini（Pro `¥168` / Ultra 5x `¥819` / Ultra 20x `¥1,549`）与 Codex 美国 `+1` 接码（在售短效 `¥16.50` / 长效参考 `¥26.88`）维持不变；
- 同步更新 `README.md`、`docs/plans.md`、`docs/step-by-step.md`、`docs/codex-cli.md`、`docs/faq.md` 与离线 [`tools/plan-calculator.html`](tools/plan-calculator.html) 的 Plus 参考价、日均折算（`¥4.30`）与 Pro 10x 差价（约 `¥557/月`）。

### 排错文档同步
- **Codex「所选模型当前容量不足」官方直达链接与细节补全（`docs/troubleshooting.md`）**：补齐 Codex 剩余用量页（`chatgpt.com/codex/settings/usage`）、OpenAI《可疑活动提醒》、Codex 反馈与日志及联系支持 4 条官方链接，补明 AI 机器人回复正常时仍需继续、应用内反馈与帮助中心双通道提交、社区常见 4–7 天等待周期与多设备出口一致建议，并修复底部 `#codex-capacity` 锚点参数顺序；
- **全仓库 ProdClub 非下单页链接统一带码（`docs/codex-cli.md`、`docs/step-by-step.md`）**：为 `prodclub.ai/download/codex` 与 `prodclub.ai/check` 补全 `?pc=E6Q49F` 归因参数。

## [2026-12-25 v2026.12.8] 同步官方 12 月 23 日新规：跨平台菲区 Plus 升级 Pro 全自动原路退差价

### 规则与文案同步
- **Plus / 低档 Pro 跨平台自动退差价同步（`README.md`、`docs/step-by-step.md`、`docs/faq.md`、`tools/plan-calculator.html`）**：
  - 核验 ProdClub 官方 2026-12-23 最新公告：无论原有的菲区 Plus / 低档 Pro 是在 ProdClub 还是在其他平台订的，只要在 ProdClub 用支付宝成功覆盖升级 Pro，系统现均自动原路退差价，无需申请、无需联系客服（金额以官方核算为准）；
  - 非菲区订阅、USDT 付款限制及开通生效后不支持无理由退款边界保持不变。

## [2026-12-22 v2026.12.7] 同步 Plus/Pro 升级支付宝自动退差价与开通后退款边界

### 规则与文案同步
- **Plus / 低档 Pro 升级退差价机制更新（`README.md`、`docs/step-by-step.md`、`docs/faq.md`、`tools/plan-calculator.html`）**：
  - 之前在 ProdClub 充值的菲区 Plus / 低档 Pro，通过支付宝覆盖升级更高档 Pro 成功后，支付宝自动原路退差价，无需手动申请；
  - 之前在其他渠道充值的菲区 Plus / 低档 Pro 升级后，可带新订单号联系 QQ `2079651488` 协助提交审核（或联系平台客服），审核通过后同样原路退差价；
- **明确开通前/后退款边界**：强调未开通前可自助全额原路退回，订阅一旦充值生效到个人账号即不支持无理由退款、折算退费或换绑其他账号（生效后享 30 天订阅异常售后）。

## [2026-12-22 v2026.12.6] 补齐转人工英文话术、Windows `.msix` 原包说明与 3 项避坑对比

### 排错与文档增强
- **Codex「容量不足」转人工英文模板（`docs/troubleshooting.md`）**：新增首轮查账号状态与二轮转接人工支持（Human Support）两段可直接复制的英文工单话术，降低被 AI 机器人自动关单的概率；
- **Windows 版 Codex 免微软商店直下指引（`docs/codex-cli.md`）**：补充官方签名 `.msix` 原包直下入口与 `Add-AppxPackage -Path` 精简系统离线安装命令；
- **补齐 3 项高频避坑与决策问答（`docs/plans.md`、`docs/step-by-step.md`、`docs/faq.md` 扩充至 24 问、`README.md`）**：新增低价 ChatGPT Business（原 Team）拼车风险、$8 ChatGPT Go vs Plus 对比、未开通退款与售后边界说明、官方免费账号检测页入口，以及 Gemini 纯新空白 Gmail vs 老号的分层准备提示。

## [2026-12-22 v2026.12.5] ChatGPT 与 Gemini 全线参考价下调同步

### 价格快照同步（优惠码 `E6Q49F`，核对于 2026-12-22）
- **ChatGPT Plus**：`¥128.88` → **`¥126.88 / 月`**（下调 ¥2.00，官方 $20/月）；
- **ChatGPT Pro 10x**：`¥699` → **`¥685.80 / 月`**（下调 ¥13.20，官方 $100/月）；
- **ChatGPT Pro 20x**：`¥1,159` → **`¥1,109 / 月`**（下调 ¥50.00，官方 $200/月）；
- **ChatGPT Pro 50x**：维持 **`¥3,549 / 月`**（官方 $500/月）；
- **Gemini Pro**：`¥169` → **`¥168 / 月`**（下调 ¥1.00，官方 $20/月）；
- **Gemini Ultra 5x**：`¥859` → **`¥819 / 月`**（下调 ¥40.00，官方 $99/月）；
- **Gemini Ultra 20x**：`¥1,589` → **`¥1,549 / 月`**（下调 ¥40.00，官方 $199/月）；
- **Codex 美国 `+1` 接码**：大厅在售短效维持 **`¥16.50 / 份`**（长效参考 `¥26.88 / 份`）；
- 同步更新 `README.md`、`docs/plans.md`、`docs/step-by-step.md`、`docs/codex-cli.md`、`docs/faq.md` 与离线 [`tools/plan-calculator.html`](tools/plan-calculator.html) 的参考价、预算阈值、日均成本与月差价（Plus → Pro 10x 约 `¥559`，Pro 10x → Pro 20x 为 `¥423.20`）。

## [2026-12-21 v2026.12.4] ChatGPT Plus 参考价同步与降智退出静置案例补充

### 价格快照同步（优惠码 `E6Q49F`，核对于 2026-12-21）
- **ChatGPT Plus**：`¥129.88` → **`¥128.88 / 月`**（下调 ¥1.00，官方 $20/月）；
- ChatGPT Pro（10x `¥699` / 20x `¥1,159` / 50x `¥3,549`）、Gemini（Pro `¥169` / Ultra 5x `¥859` / Ultra 20x `¥1,589`）与 Codex 美国 `+1` 接码（在售短效 `¥16.50` / 长效参考 `¥26.88`）维持不变；
- 同步更新 `README.md`、`docs/plans.md`、`docs/step-by-step.md`、`docs/codex-cli.md`、`docs/faq.md` 与离线 [`tools/plan-calculator.html`](tools/plan-calculator.html) 的 Plus 参考价、日均折算（`¥4.30`）与 Pro 10x 差价（约 `¥570/月`）。

### 排错文档补充
- **新增 ChatGPT 降智「退出登录静置 1–2 天」实测恢复案例**：在 `docs/troubleshooting.md`、`README.md` 与 `docs/faq.md` 补充换干净节点并用无痕窗口测试仍降智时的实操思路（主动退出登录并暂停高频试探与切节点，静置 24–48 小时后再在稳定节点重登复测，明确标注属个案实测经验、非官方保证）。

## [2026-12-19 v2026.12.3] 全线 ChatGPT 报价同步、新增 Gemini 三档与 USDT Polygon 说明

### 价格快照同步（优惠码 `E6Q49F`，核对于 2026-12-19）
- **ChatGPT Plus**：`¥126.88` → **`¥129.88 / 月`**（官方 $20/月）
- **ChatGPT Pro 10x**：`¥683.90` → **`¥699 / 月`**（官方 $100/月）
- **ChatGPT Pro 20x**：`¥1,109` → **`¥1,159 / 月`**（官方 $200/月）
- **ChatGPT Pro 50x**：`¥3,449` → **`¥3,549 / 月`**（官方 $500/月）
- **Codex 美国 `+1` 接码**：大厅当前在售短效 **`¥16.50 / 份`**（过期未收码或换号不收费），长效参考 **`¥26.88 / 份`**（按上游供应切换）。

### 新增与同步
- **升级跨平台排错脚本 `codex-doctor.sh` & `codex-doctor.ps1` 至 `v2.1.0`**：
  - 修复 macOS 系统自带链路本地 `utun0/1/2` 导致的 TUN 模式误报，改为校验带活跃 IPv4 地址的 `utun` 接口；
  - `--ip-check` / `-IpCheck` 新增 OpenAI 不支持地区（如 `CN / HK / MO` 等）`[ACTION]` 标红、`ipinfo.io` → `ipapi.co` → `ifconfig.co` 三源兜底防 429 限流，以及双栈 IPv6 出口泄露检测（全程隐藏真实 IPv4 / IPv6）；
  - Windows `codex-doctor.ps1` 强制启用 TLS 1.2（修复老 Win10 PowerShell 5.1 误报）、支持全时区 IANA → Windows 时区映射（.NET 6+ 原生映射 + PowerShell 5.1 内置对照表）；`codex-doctor.sh` 补充 `~/.config/fish/config.fish` 环境变量检查；
- **补充 Codex「所选模型当前容量不足」完整排错与转人工 SOP**：在 `docs/troubleshooting.md` 拆解模型容量不足 / 个人用量耗尽 / 账号安全限制三类边界、Codex 内提交反馈留存会话 ID 与 OpenAI Help Center 分步转人工实操流程，以及 4 条日常预防习惯，并在 `README.md` 与 `docs/faq.md` 建立单点索引；
- **更换去耦合低维护头图（`assets/banner.png`）**：移除静态图中的硬编码日期与具体金额，改为展示核心覆盖与交易边界矩阵（1920×960 Retina）；
- **新增个人 `@gmail.com` 直充 Gemini 三档参考价**：Pro `¥169/月`、Ultra 5x `¥859/月`、Ultra 20x `¥1,589/月`，附坦诚准备门槛说明（需清旧 Google 付款资料、电脑插件导 Cookie，步骤比 ChatGPT 繁琐）与主站 4 步准备教程入口；
- **补充 USDT 通道**：全仓库 USDT 网络说明更新为 `BEP20 / Polygon / TRC20`；
- **同步离线工具与文档**：更新 `README.md`、`docs/plans.md`、`docs/step-by-step.md`、`docs/codex-cli.md`、`docs/faq.md`（扩充至 21 问）及 [`tools/plan-calculator.html`](tools/plan-calculator.html) 的报价、预算阈值、日均成本与差价测算。

## [2026-12-15 v2026.12.2] Pro 10x 档位同步、长短效接码规格区分与仓库名更新

### 套餐与规格同步（优惠码 `E6Q49F`，核对于 2026-12-15）
- **Pro 5x 升级更名为 Pro 10x**：官方 $100 档周额度倍率由 5x 升级为 **10x**（优惠参考价维持 **`¥683.90 / 月`**），同步更新 `README.md`、`docs/` 与离线 [`tools/plan-calculator.html`](tools/plan-calculator.html)（同时修正 10x → 20x 额度倍率对比说明）。
- **明确区分 Codex 美国 `+1` 接码的长效与短效规格**：长效号（21–30 天反复收码，参考 `¥26.88 / 份`）与短效号（单次/短时，参考 `¥16.50 / 份`）按上游供应切换，大厅通常同一时间仅上架其中一种；修正此前快照将短效参考价与长效 21–30 天周期混写的问题。

### 仓库地址与主站联动
- 仓库更名为 `Dwightsnk/prodclub`，更新 `README.md` 中的 `git clone` / `curl` 命令与 [`tools/codex-doctor.sh`](tools/codex-doctor.sh) 头部仓库地址。
- 补充主站 `prodclub.party` 新增的 [官方动态（`/updates/`）](https://prodclub.party/updates/?utm_source=github&utm_medium=changelog) 及国内开通 Plus、Plus 升 Pro 退差价、开发票报销专题入口。

## [2026-12-09 v2026.12.1] 跨平台排错 v2、循环动图与在线计算器联动

### 新增与升级
- 新增 Windows 原生自检脚本 [`tools/codex-doctor.ps1`](tools/codex-doctor.ps1)（支持 PowerShell 5.1 / 7+、`-IpCheck`、`-Offline`）。
- 升级 [`tools/codex-doctor.sh`](tools/codex-doctor.sh) 至 `v2.0.0`：新增 `--ip-check`（只读比对出口节点真实时区与本机时区，默认隐藏原始公网 IP）、三端点（`chatgpt.com` / `auth.openai.com` / `api.openai.com`）TLS 延迟测速与 `~/.codex/auth.json` 权限检查。
- 新增 13 秒循环流程动图 [`assets/walkthrough.gif`](assets/walkthrough.gif)（415 KB）与 [`assets/session-check.png`](assets/session-check.png)（Session 复制正误 3 秒对照卡）。
- 优化 `README.md` 阅读与转化顺序：前置 TL;DR 速览与价格表、补充 `Pro 100 / Pro 200 / Pro 500` 常见口语别名与微信支付诚实说明、折叠 5 张高清分步静图减少手机端滑动，并修复 Mermaid 流程图中的 `<` 字符兼容性。
- 联动主站在线工具 [`prodclub.party/resources/plan-calculator/`](https://prodclub.party/resources/plan-calculator/?utm_source=github&utm_medium=changelog)，无需 `git clone` 即可直接使用档位计算器与账号自检器。

## [2026-12-09] 工具箱升级 & 全线价格同步

### 新增工具与模板
- 新增 [`tools/codex-doctor.sh`](tools/codex-doctor.sh)：纯本地只读的 ChatGPT / Codex CLI 环境自检脚本，支持排查时区偏差、残留中转站环境变量（`OPENAI_BASE_URL` / `OPENAI_API_KEY`）、TUN 虚拟网卡状态与终端连通性。
- 新增 [`tools/plan-calculator.html`](tools/plan-calculator.html)：离线可用的交互式「ChatGPT 档位成本计算器」与「3 秒账号能否开通自检器」。
- 新增 [`codex-starter/`](codex-starter/)：Codex CLI 官方订阅直连 `config.example.toml` 与项目 `AGENTS.example.md` 模板。

### 价格快照同步（优惠码 `E6Q49F`，服务费 ¥0）
- **ChatGPT Plus**：`¥128.88` → **`¥126.88 / 月`**（下调 ¥2.00）
- **ChatGPT Pro 5x**：`¥688.50` → **`¥683.90 / 月`**（下调 ¥4.60）
- **ChatGPT Pro 20x**：`¥1,159` → **`¥1,109 / 月`**（下调 ¥50.00）
- **ChatGPT Pro 50x**：`¥3,619` → **`¥3,449 / 月`**（下调 ¥170.00）
- **Codex 美国 +1 接码**：`¥27.88` → **`¥16.50 / 份`**（下调 ¥11.38）

### 文档与图解
- 新增 5 步脱敏实景演示图（[`assets/`](assets/)）与 Mermaid 账号可充决策树 / Session 安全时序图。
- 扩充 `docs/` 为 6 篇完整中文指南，重点补齐 **新号养号 3–7 天防降智**、**Codex 5 次重连排查**、**菲区 Plus 升 Pro 退差价**、**iOS 72 小时宽限期**与 **Pro 5x / 20x / 50x 深度选购**。

## [2026-11-23] 初始版本
- 建立仓库基础结构，整理初版 `README.md`、`docs/plans.md` 与 `docs/faq.md`。
