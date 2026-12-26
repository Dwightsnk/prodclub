# ChatGPT 防降智、Codex 容量不足、5 次重连与信用卡被拒排错手册

> 遇到问题先运行本仓库自带的一键本地自检脚本（纯只读，不碰密码和 Session，默认隐藏真实公网 IP）：
> ```bash
> # macOS / Linux（带出口 IP 时区自动比对）
> bash tools/codex-doctor.sh --ip-check
> ```
> ```powershell
> # Windows PowerShell 5.1 / 7+
> powershell -ExecutionPolicy Bypass -File tools\codex-doctor.ps1 -IpCheck
> ```

---

## 一、新号起步与防风控稳号清单（重点是干净稳定的 IP）

很多用户刚注册完 ChatGPT 账号立刻开 Plus / Pro 就遇到响应变笨（降智）或高频验证码。先说实话：**决定稳不稳的第一优先级是稳定、低污染的支持地区 IP 与一人独享，光靠免费版干等 3–7 天救不了脏 IP。** 按下面 4 条准备最实在：

1. **第一优先级：稳定、低污染的支持地区 IP**：尽量避开万人挤爆的廉价共享节点，减少高频跨国切 IP；拿不准当前出口 IP 干净度时，可先用官网免费的 [ProdClub IP 质量检测页](https://prodclub.ai/check/ip?pc=E6Q49F) 测一下，并配合 `bash tools/codex-doctor.sh --ip-check` 排查 IPv6 泄露与时区冲突。
2. **用本人长期掌握的常用邮箱注册，避免临时或批量成品号邮箱**：Gmail、Apple ID、QQ、163、个人长期自用 Outlook 均可正常注册与直充；坚决避开一次性临时邮箱和来路不明的低价成品号（详见 [国内注册 ChatGPT 账号与稳号清单](https://prodclub.party/guides/chatgpt-register/?utm_source=github&utm_medium=docs)）。
3. **开启 2FA 双重验证并开启 TUN 虚拟网卡**：在 ChatGPT 安全设置绑定 Authenticator App，同时代理客户端开 TUN 避免部分请求漏回直连或香港。
4. **把“新号先用几天”当成「节点体检」**：不急着当天付费的话，先用打算长期使用的节点在免费版自然用几天——既让新号建立正常设备记录、避免刚注册 5 分钟就拉满高并发，也能提前测出这条 IP 干不干净（如果免费版就频繁弹人机验证或降智，直接换干净 IP，干等不会自动变好）。

---

## 二、ChatGPT 降智自测与解决顺序

当你感觉模型突然回答极短、拒绝调用工具/搜索、代码能力明显下滑或频繁跳出验证挑战时，按以下顺序逐项排查：

### 第 1 步：检查网络与指纹一致性
- 先用官网免费的 [ProdClub IP 质量检测页](https://prodclub.ai/check/ip?pc=E6Q49F) 与 `codex-doctor --ip-check` 检查当前出口 IP 干净度与地区；
- 开启代理客户端的 **虚拟网卡模式（TUN）**，避免浏览器 WebRTC / DNS 泄露本地真实 IP；
- 尽量使用**相对固定的住宅/干净原生节点**，避免免费公共万人骑节点，也不要一小时内跨 4–5 个国家频繁切换；
- 调整电脑系统时区与常用节点所在地区一致。

### 第 2 步：账号安全加固、退出登录静置与观察
- 如果还没开 **2FA**，立刻绑定；
- 排查是否有浏览器插件在后台高频轮询接口或注入脚本，尝试用 **无痕窗口（禁用扩展）** 对比测试；
- **换节点后仍未恢复可尝试退出登录静置 1–2 天（实测案例）**：有实际用户反馈，账号降智后在周末主动退出登录、停用两天，周一用稳定节点重新登录后即恢复正常。如果不急着马上使用，建议退出登录并暂停高频试探与频繁切节点，静置 24–48 小时后再重登复测（属实际用户个案经验，具体冷却时长以 OpenAI 后台策略为准，不保证所有情况均有效）；
- 完成上述调整后，保持稳定节点持续观察，多数轻度 IP 信任分下降会在 2–5 天内逐步恢复。

### 第 3 步：如果仍未恢复——联系 OpenAI 官方人工客服
- 在 `help.openai.com` 右下角发起工单时，先明确说明你遇到的是账号访问/降级异常，耐心按流程转接**人工支持（Human Agent）**，客观描述自己的正常使用场景与已开启 2FA 的情况，通常比反复折腾本地环境更有效。

---

## 三、Codex CLI 报错 `Reconnecting 5/5` 排查顺序

在终端运行 Codex CLI 时，如果卡在 `Reconnecting 1/5 ... 5/5` 或反复断连，90% 是终端网络链路或残留配置导致：

1. **先跑自检脚本定位元凶**：
   ```bash
   bash tools/codex-doctor.sh
   ```
2. **清理残留的中转站环境变量（最常见！）**：
   之前配过第三方 API 中转站时，`~/.zshrc` 或 `~/.bashrc` 里往往残留了 `OPENAI_BASE_URL` / `OPENAI_API_KEY`，或者 `~/.codex/config.toml` 里写死了 `base_url`。清理掉之后执行：
   ```bash
   unset OPENAI_BASE_URL OPENAI_API_BASE OPENAI_API_KEY
   codex logout
   codex
   ```
3. **开启虚拟网卡（TUN）模式**：
   很多代理软件的「系统代理」只接管浏览器 HTTP 流量，不接管终端的流式长连接（SSE / WebSocket）。开启 **TUN 模式** 或在终端显式配置 `HTTPS_PROXY` 后通常立刻恢复。
4. **切换节点协议与地区**：
   部分节点的流式连接会被中间链路中断或触发 Cloudflare 拦截，更换一条延迟稳、支持长连接的节点重试。
5. **检查 OpenAI 官方服务状态**：
   如果同一时间网页端也在报错，先去 [status.openai.com](https://status.openai.com/) 或 [AI PASS 官方动态页（含实时状态条）](https://prodclub.party/updates/?utm_source=github&utm_medium=docs) 确认是否是 OpenAI 官方接口抖动。

---

## 四、Codex 报错「所选模型当前容量不足」排查与转人工流程

部分 Codex 用户会遇到提示：**「所选模型当前容量不足。请尝试更换模型。」**（英文：`Selected model is at capacity. Please try a different model.`）。遇到这条报错**先别慌，也不要急着换新号或更改订阅地区**。

### 先分清三件事（事实边界）
- 按 [OpenAI 官方说明](https://help.openai.com/en/articles/10258669-troubleshooting-model-feature-access)，**模型临时容量不足**、**个人用量耗尽**与**账号安全限制**是三件不同的事；
- 即使 [status.openai.com](https://status.openai.com/) 显示全部正常，个别模型在高峰期仍可能短时容量紧张；
- **仅凭这一条报错无法判断账号是否受安全限制**，在没有收到可疑活动提醒或陌生设备登录迹象时，也无需反复修改密码。

### 4 步排查与转人工 SOP

1. **先查状态、剩余用量与本地网络环境**
   - 核对 [OpenAI 服务状态页](https://status.openai.com/) 与 [Codex 剩余用量与重置时间](https://chatgpt.com/codex/settings/usage)（或 Codex CLI 内 `/status`，确认并非周额度或 5 小时窗口用尽）；
   - 等待几分钟，或通过模型选择器 / `/model` 尝试切换到其他可用模型；
   - 运行本仓库 `bash tools/codex-doctor.sh --ip-check`（Windows 运行 `tools\codex-doctor.ps1 -IpCheck`），先排除出口落在不支持地区、IPv6 泄露或残留第三方反代/中转配置。
2. **持续复现时，同步通过 Codex 应用内反馈与帮助中心提交（留存会话 ID）**
   - 对个人用户而言，**单独在应用内提交错误报告常只做记录备案、客服不会主动跟进**，建议同时配合 OpenAI 帮助中心工单；
   - 在 Codex 应用左下角找到「反馈 / 报告问题」（部分版本在输入框输入 `/feedback` 或 `/` 调出，参见官方 [Codex 反馈与日志](https://learn.chatgpt.com/docs/reference/troubleshooting#feedback-and-logs)）提交错误报告；
   - 尽量附上（敏感信息先打码）：**完整报错截图**、**问题发生的准确时间（含时区）**、**当时所用模型**、**剩余用量截图**与 **Codex 客户端版本号**；
   - **提交后务必保存返回的会话 ID（Session ID）**，后续对接人工支持时一并提供，便于官方定位日志。
3. **在 OpenAI Help Center 分步升级人工支持（社区实测经验）**
   - 访问 [help.openai.com](https://help.openai.com/) 打开右下角支持窗口（官方流程见 [如何联系 OpenAI 支持](https://help.openai.com/en/articles/6614161-how-can-i-contact-support)）；
   - **避免一上来只甩一整段报错原文**：AI 支持机器人很容易直接丢几篇帮助中心链接后就把工单关闭；
   - 推荐分步沟通：
     1. 先礼貌询问账号是否存在异常、安全限制或模型访问限制（注意 AI 支持机器人能获取的账号信息有限，**即便回复「账号一切正常」**，只要 Codex 仍无法使用也应继续下一步）；
     2. 简述现象及你已完成的基础排查（已查状态页、剩余用量充足、已等待并换模型复测仍复现）；
     3. 如果机器人只给出常规建议、或丢完文档后自动关闭对话而问题仍未解决，明确回复「已按建议排查但问题仍未恢复，请协助升级至人工支持人员（Human Support）进一步调查」，再附上完整报错、打码截图与第 2 步保存的 **Codex 会话 ID**。
   - <sub>注：此方法来自社区实测经验，能提高转入人工复核的概率，但不构成 100% 必转人工保证。</sub>
   - **可直接复制的英文工单话术模板**：
     - 第 1 轮（先问账号与访问限制）：
       ```text
       Hi, could you please check whether there are any anomalies, security restrictions, or model access limits on my account that could prevent me from using Codex normally?
       ```
     - 第 2 轮（排查无效后申请升级人工，发送前替换括号内容）：
       ```text
       Thank you, I have already checked status.openai.com, confirmed my Codex usage quota is still available, waited and tested switching models, and disabled third-party proxies, but I still consistently get "Selected model is at capacity. Please try a different model."

       Could you please escalate this ticket to a human support specialist for further investigation?
       - Time (with timezone): [e.g., 2026-12-22 20:30 UTC+8]
       - Model & Client Version: [e.g., GPT-6.3 Astra / Codex CLI v0.179.0]
       - In-app Feedback Session ID: [paste your session ID here]
       ```
4. **等待回复期间的正确做法**
   - 暂停不必要的并行任务、自动化脚本与第三方代理工具，切回官方客户端与单一稳定网络；
   - **不要重复提交大量相同工单**，留意绑定邮箱及垃圾邮件文件夹，妥善留存历史支持对话与工单编号；
   - 做好等待数日的准备（社区常见实际等待周期约 **4 至 7 天**，并非 OpenAI 官方承诺的固定时限）；
   - **是否需要改密码看情况**：仅遇到容量错误且无异常登录迹象时无需反复改密；如确实收到官方可疑活动提醒或发现陌生设备登录，则应立即改密、开启 2FA，并在 ChatGPT `Settings → Security` 执行「退出全部设备」。

### 降低触发概率的 4 个日常习惯
- **保持出口 IP 与设备环境稳定（官方安全建议）**：多台设备使用虽不强制共用同一 IP，但尽量保持网络出口地区一致，避免短时间内高频跨区切节点、多设备同时发起大量请求或日常使用模式突然大幅变化；个人账号严格独享（同地区/同 IP 共享同样违反 OpenAI [账号共享政策](https://help.openai.com/en/articles/10471989-openai-account-sharing-policy)）。
- **按需使用，避免突发用量激增（官方说明 + 社区经验）**：OpenAI 在 [《可疑活动提醒》](https://help.openai.com/en/articles/10471992-why-am-i-receiving-a-suspicious-activity-alert) 中明确提到异常登录地点、活动量突然激增与并发会话超常均可能触发安全提醒。不要在次日重置额度前为了“不浪费”突击开一堆并行任务刷空额度，也不要报错后反复重提交同一请求。
- **远离第三方反向代理与中转池（核心红线）**：排查期间按官方 [可疑活动排查指南](https://help.openai.com/en/articles/10471992-why-am-i-receiving-a-suspicious-activity-alert) 先停用所有第三方反代、中转服务、非必要代理工具与自动化脚本，在可信网络下直接用官方客户端复测。
- **新模型发布前后适度控并发（社区经验观察）**：新模型发布窗口期常伴随服务端容量波动，若无紧急任务可提前完成关键工作、减少非必要并发。<sub>注：OpenAI 未公开后台判定细节，以上预防建议供参考。</sub>

---

## 五、国内开通 ChatGPT Plus 信用卡被拒常见原因

如果你曾尝试自己在官网绑卡但一直提示 *Your card has been declined*，常见原因分为三类：

| 报错诱因 | 具体表现 | 解决思路 |
| :--- | :--- | :--- |
| **发卡行限制** | 国内双币/全币卡或部分虚拟卡被 OpenAI / Stripe 直接拒付 | 换用支持 Stripe 定期扣款的境外实体卡，或改用支持支付宝的自有账号直充 |
| **账单地址与节点不匹配** | 填了免税州账单地址，但当前 IP / 浏览器语言 / 时区高度冲突 | 保持干净节点与一致的账单地区信息 |
| **同卡/同设备触发上限** | 同一张卡或同一设备短时间多次失败重试，被 Stripe 临时拉黑 | 停止连续狂点重试（越试越锁），冷却或切换开通途径 |

> 延伸阅读：
> - [国内怎么注册 ChatGPT 个人账号？邮箱、稳定干净 IP 与 2FA 稳号清单](https://prodclub.party/guides/chatgpt-register/?utm_source=github&utm_medium=docs)
> - [ChatGPT 降智、Codex 容量不足、登录报错与封号排查指南](https://prodclub.party/guides/chatgpt-topup-risk/?utm_source=github&utm_medium=docs#codex-capacity)
> - [国内开通 ChatGPT Plus 信用卡被拒怎么办？主流开通方式对比](https://prodclub.party/guides/chatgpt-payment-declined/?utm_source=github&utm_medium=docs)
