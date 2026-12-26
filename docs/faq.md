# 全量高频问答（FAQ · 24 问速查）

> 核对日期：`2026-12-26`。覆盖购买前核对、Session 安全、封号/降智、菲区与升级退差价、Codex 接码、Gemini 个人 Gmail 直充、续费退款与开票全流程。完整专题文章见在线主站 [AI PASS（prodclub.party）](https://prodclub.party/?utm_source=github&utm_medium=docs)。

---

## 一、靠谱度、安全与防风控（Q1–Q5）

### 1. 自有账号代充靠谱吗？和成品号、合租有什么区别？
- **自有账号直充（ProdClub 仅做这种）**：直接充到你自己的 ChatGPT 账号，不换号、不共享，原有对话和自定义设置全部保留，到期可继续原号续费。
- **成品号**：别人注册的陌生账号，有原注册人找回或上游黑卡封号风险。
- **合租号**：多人共用，额度互抢、隐私易泄露，一人违规连累整号。

### 2. 代充会不会封号或掉订阅？
**正常个人独享使用一般不会封号，也不会掉订阅。** 封号多与违规使用有关（如第三方反代/脚本滥用、越狱提示词、多人共享）。在报价标注的售后期内（通常 30 天）若订阅本身异常，凭订单号联系平台客服按「售后条款」处理。详见 [`safety-and-renew.md`](safety-and-renew.md)。

### 3. 什么是 Session？交 Session 安全吗？需要发密码吗？
**不需要密码，也不要在任何聊天窗口发送密码或 Session。** Session 是你登录 ChatGPT 后访问 `chatgpt.com/api/auth/session` 得到的一次性临时登录凭据，只提交到已付款的官方订单页用于当次开通，开通后即销毁。如需进一步安心，开通后可随时在 ChatGPT 设置里执行「退出全部设备」并重新登录。

### 4. 新注册的账号可以直接开 Plus / Pro 吗？必须先“养号 3–7 天”吗？
技术上可以直接开通，而且**光靠干等 3–7 天救不了高污染的脏 IP**。决定稳不稳的第一优先级始终是**稳定、低污染的支持地区 IP + 客户端开启 TUN + 绑定 2FA + 一人独享**（可用官网免费的 [IP 质量检测页](https://prodclub.ai/check/ip?pc=E6Q49F) 提前测节点）。不急用的话，先用打算长期使用的干净节点在免费版自然对话几天，顺带就能验出节点是否会触发降智或频繁弹人机验证。详见 [`troubleshooting.md`](troubleshooting.md) 与 [国内注册 ChatGPT 账号与稳号清单](https://prodclub.party/guides/chatgpt-register/?utm_source=github&utm_medium=docs)。

### 5. 遇到 ChatGPT 降智、Codex 报「所选模型当前容量不足」或 `Reconnecting 5/5` 怎么办？
先运行本仓库自检脚本 `bash tools/codex-doctor.sh --ip-check`（Windows 运行 `tools\codex-doctor.ps1 -IpCheck`）排除不支持地区、IPv6 泄露、时区偏差、残留中转站与 TUN 状态；若更换干净节点并用无痕窗口测试仍降智，可尝试主动退出登录静置 1–2 天后再在稳定节点重登复测（属实际用户个案经验）。若遇「所选模型当前容量不足」，先别急着换号或改密：先查状态页与 `/status`、换模型等待，持续复现时先在 Codex 提交反馈保存会话 ID，再在 `help.openai.com` 分步申请转人工（避免一上来只丢报错原文被 AI 机器人自动关单），完整排查与转人工 SOP 见 [`troubleshooting.md`](troubleshooting.md)。

---

## 二、可充边界、菲区与升级规则（Q6–Q10）

### 6. 哪些账号可以开，哪些暂时开不了？
- **可以开**：无有效订阅的免费个人号（Plus / Pro 均可）；菲区有效 Plus 想用支付宝直接覆盖升级 Pro。
- **暂时开不了**：已有有效订阅想续/叠加 Plus；非菲区 Plus 想直接升 Pro（需等到期变免费版）；USDT 付款不支持覆盖已有订阅；iOS 订阅刚过期处于约 72 小时宽限期内；Team / Business / Enterprise 账号。

### 7. 「菲区」是什么意思？以后用 ChatGPT 要一直挂菲律宾节点吗？
「菲区」仅指开通订阅时走的结算地区，开通后的会员权益与官网直充一致。**日常使用时完全不需要挂菲律宾节点**，正常干净地区节点均可使用。

### 8. 已经有 Plus 了，能直接升级到 Pro 10x / 20x / 50x 吗？
- **菲区 Plus / 低档 Pro + 支付宝付款**：可直接覆盖升级到更高档 Pro，无需等到期——**无论原来的菲区订阅是在 ProdClub 还是在其他平台订的，只要在 ProdClub 成功升级 Pro，系统都会自动原路退差价，无需申请、无需联系客服**（具体金额以官方核算为准）；
- **非菲区 Plus 或 USDT 付款**：需先取消原渠道自动续费，等当前周期结束恢复免费版后再开通 Pro。

### 9. 为什么需要免卡密直充？和买 CDK 卡密兑换有什么区别？
传统卡密（CDK）需要买了卡密再跳转第三方兑换站手动操作，链路长且出问题难追踪。免卡密直充在同一个订单页完成付款、提交 Session、实时看进度与自助退款，全程透明。

### 10. 以前在官网 / App Store / Google Play 订阅过，怎么换渠道续费？
必须先回原渠道手动取消自动续费（**只删信用卡不会取消订阅**），等到期恢复免费版（iOS 留意约 72 小时宽限期）后再用原账号代充，历史聊天记录不会丢失。详见 [`safety-and-renew.md`](safety-and-renew.md)。

---

## 三、价格、付款、退款与开票（Q11–Q15）

### 11. 支持哪些付款方式（支持微信支付吗）？有手续费吗？
当前全线商品支持**支付宝人民币扫码付款**，部分档位支持 **USDT（BEP20 / Polygon / TRC20）**，平台服务费为 `¥0`。是否支持微信支付请以实时订单结算页实际展示的付款通道为准（当前默认以支付宝与 USDT 为主）。

### 12. 开通要多久？一直没充上或充上后不想要了能退款吗？
正常 **1–2 分钟**自动完成，进度在订单页实时可见。**付款后尚未开通前**，可直接点击订单页上的「申请退款」，全额原路退回付款账户（通常 24 小时内到账，申请后不可撤回）。**订阅一旦充值生效到个人账号，即不支持无理由退款、折算退费或换绑其他账号**（生效后享 30 天订阅异常售后）。

### 13. 可以开发票报销吗？
可以。下单前确认商品带有「**可开发票**」标记，开通成功后凭订单号联系平台客服开票，另收开票金额 **5% 的税点**。

### 14. 优惠码 `E6Q49F` 怎么用？可以重复用吗？
直接通过带码入口进入即可自动带入优惠价（也可在下单页优惠码栏核对填入 `E6Q49F`），续费或下次购买时可重复使用。当前核对快照：ChatGPT Plus `¥128.88`、Pro 10x `¥685.80`、Pro 20x `¥1,109`、Pro 50x `¥3,549`、Codex 接码当前在售短效 `¥16.50` / 长效参考 `¥26.88`、Gemini Pro `¥168` / Ultra 5x `¥819` / Ultra 20x `¥1,549`（以结算页实时在售规格与金额为准）。

### 15. 国内信用卡自己在官网付老被拒怎么办？
通常是发卡行拒付跨境订阅、账单地址与 IP 地区冲突或同卡/同设备触发 Stripe 限制。不要连续狂点重试，可按 [`troubleshooting.md`](troubleshooting.md) 排查，或直接改用支持支付宝的自有账号直充。

---

## 四、Codex CLI 与 API 计费（Q16–Q20）

### 16. 买了 ChatGPT Plus / Pro，包含 OpenAI API 余额吗？
**ChatGPT Plus 不包含独立 API Key 余额。** 日常在网页、App 和官方 Codex CLI 中通过 `Sign in with ChatGPT` 登录，直接消耗订阅内自带的额度；如果你写程序调用 OpenAI API Key，需要在 OpenAI Platform 单独充值按 Token 计费。

### 17. Codex CLI 一定要买美国 `+1` 接码吗？
**不一定。** 只有当你登录 Codex 时系统明确要求验证手机号、不支持 `+86` 且你手头没有海外号码时才需要买接码。接码分**短效号**（当前大厅在售，参考 `¥16.50 / 份`，过期未收码或换号不收费）与**长效号**（21–30 天反复收码，参考 `¥26.88 / 份`），两者按供应切换、大厅通常仅上架其中一种。没弹窗就直接用。

### 18. 之前用过第三方中转站，现在 Codex CLI 怎么切回官方 Plus / Pro 订阅登录？
先用 `bash tools/codex-doctor.sh` 查出残留的 `OPENAI_BASE_URL` / `OPENAI_API_KEY` 环境变量和 `~/.codex/config.toml` 自定义配置，全部清理后再执行 `codex logout && codex`，选择 `Sign in with ChatGPT` 即可。

### 19. Pro 10x、20x、50x 怎么选最划算？
90% 从 Plus 升级上来的个人重度用户选 **Pro 10x（¥685.80/月）** 即可享受无 5 小时限额 + 10 倍周额度（原 5x 升级）；如果用 10x 依然周中见底，**Pro 20x（¥1,109/月）** 额度翻倍仅多 ¥423.20，单位额度性价比最高。可直接用本仓库的离线工具 [`../tools/plan-calculator.html`](../tools/plan-calculator.html) 测算。

### 20. Gemini Pro / Ultra 直充有什么门槛？和 ChatGPT 流程一样吗？
使用普通个人 `@gmail.com` 账号即可原号直充、无需交密码（非 Workspace / 监护号，且无生效中的 Google One / Gemini 订阅、无其他地区家庭组或旧 Play 余额）。**从未消费过的纯新空白 Gmail** 几分钟即可走完；**有过消费记录的老号**开通前按指引在电脑端核对 Play 验证偏好、删除/关闭旧 Google 付款资料（留空即可，不要自己新建美区资料），并在 Chrome / Edge 加载 ProdClub 扩展一键导出 Cookie 提交即可自动开通（30 天质保）。**特别提醒（冲着 Antigravity 买的必看）**：Google 后台的「账号服务关联地区」与「付款资料地区」相互独立——若老 Gmail 服务关联地区仍停在中国大陆，即便开通了 Gemini Pro / Ultra，登录 Antigravity 仍可能报地区不可用。建议付费前先看 `policies.google.com/terms` 并用免费态试登一次 Antigravity 确认无地区拦截后再充值（开通生效后不支持无理由退款）。完整教程见 [Gemini Pro / Ultra 选购指南](https://prodclub.party/guides/gemini-pro-ultra/?utm_source=github&utm_medium=docs) 与 [ChatGPT Plus vs Gemini Pro 对比](https://prodclub.party/guides/chatgpt-plus-vs-gemini-pro/?utm_source=github&utm_medium=docs)。

### 21. 选购前有疑问或下单后售后分别找谁？
- **选购前咨询**（档位选择、优惠码 `E6Q49F`、流程核对与卡点协助）：QQ **`2079651488`**（请勿发送账号密码或 Session）；
- **已下单交付、未开通退款、开票与掉订阅售后**：直接打开邮件里的 ProdClub 订单页联系平台官方客服（夜间 01:00–08:00 留言次日早 8 点后处理）。

### 22. 市面上几十块钱的 ChatGPT Team / Business 拼车席位靠谱吗？
**不建议个人为了省钱去买陌生人的低价 Team 拼车。** 官方 Business 至少 2 席起订（月付 $25 / 年付 $20/席），低价拼车常拿试用或高风险卡段建母号，母号风控会全员连坐掉线；而且 Team 工作空间与你的个人空间完全隔离，到期或被移出后记录立刻锁死且不支持合并回个人空间。详见 [Business（Team）vs Plus 避坑指南](https://prodclub.party/guides/chatgpt-team-vs-plus/?utm_source=github&utm_medium=docs)。

### 23. 新出的 $8/月 ChatGPT Go 和 Plus 差在哪？能用来跑 Codex 吗？
Go 约有免费版 10 倍日常对话额度，但**界面带有广告**，且高阶深度推理、深度研究和 Codex 开发额度受限；写代码、跑 Codex 或希望完全无广告体验，仍建议直接起步选 Plus。详见 [ChatGPT Go 和 Plus 区别](https://prodclub.party/guides/chatgpt-go-vs-plus/?utm_source=github&utm_medium=docs)。

### 24. 没充上钱会不会白付？充上后还能退吗？
未开通前不会白付：没开通成功的订单要么排查后继续完成开通，要么全额原路退回（0 手续费），支付宝付款一般在申请后 **24 小时内原路退回**，USDT 付款需带订单号联系客服人工转回原/指定钱包地址。正规退款绝不索要密码、验证码或额外转账。**但订阅一旦充值生效到你的个人账号，即不支持无理由退款或换绑其他账号**（售后期内非违规掉订阅享 30 天售后）。详见 [退款与售后边界说明](https://prodclub.party/guides/prodclub-refund/?utm_source=github&utm_medium=docs)。
