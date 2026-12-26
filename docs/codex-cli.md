# Codex CLI 全平台安装、订阅直连、接码与限额实战手册

> **核心优势**：用 ChatGPT Plus（`¥128.88/月`）或 Pro（`10x / 20x / 50x`）订阅账号直接登录官方 Codex CLI（`Sign in with ChatGPT`），**消耗订阅自带的 Codex 额度，无需额外充值按 Token 计费的 OpenAI API 余额**。

---

## 一、全平台官方安装命令

| 平台 / 包管理器 | 官方安装命令 |
| :--- | :--- |
| **macOS / Linux 官方脚本** | `curl -fsSL https://chatgpt.com/codex/install.sh \| sh` |
| **Windows PowerShell** | `powershell -ExecutionPolicy ByPass -c "irm https://chatgpt.com/codex/install.ps1 \| iex"` |
| **npm（需 Node.js）** | `npm install -g @openai/codex` |
| **macOS Homebrew** | `brew install --cask codex` |

安装完成后运行以下命令确认版本号：

```bash
codex --version
```

> 配套开箱配置模板（`config.toml` 与项目 `AGENTS.md`）见 [`../codex-starter/`](../codex-starter/)。
>
> **Windows 桌面版免微软商店直下**：网络正常时建议直接走微软商店（ID `9PLM9XGG6VKS`）；若国内连不上商店或精简版系统缺商店组件，可在 [Windows 版 Codex 官方签名 `.msix` 原包直下页](https://prodclub.ai/download/codex?pc=E6Q49F) 直接从微软服务器下载官方原包（支持 x64 / ARM64，安装窗口显示「发布者：OpenAI」，系统自动验签防篡改；双击无响应时在管理员 PowerShell 执行 `Add-AppxPackage -Path <拖入msix文件>`；后续开通订阅记得走带码入口或结算页填 `E6Q49F`）。切勿下载陌生 `.exe` 魔改安装器。

---

## 二、用 ChatGPT Plus / Pro 订阅直连登录

1. **先跑一次本地自检**（排除中转站环境变量干扰）：
   ```bash
   bash tools/codex-doctor.sh
   ```
2. **启动并选择官方订阅登录**：
   在你的代码项目目录下运行 `codex`，认证菜单中选择 **`Sign in with ChatGPT`**，浏览器完成授权后即自动缓存本地登录态。
3. **无桌面 / SSH 远程服务器登录**：
   如果在远程 Linux 服务器或容器内无法拉起本地浏览器，使用设备码登录：
   ```bash
   codex login --device-auth
   ```
4. **查看当前套餐与剩余额度**：
   进入 Codex 交互界面后输入 `/status`，即可实时看到当前登录账号、套餐档位及 5 小时窗口 / 周额度消耗。

---

## 三、登录时弹出手机验证：Codex 美国 `+1` 接码说明

- **不是每个账号都会触发**：只有当你在登录或激活 Codex 时，页面明确要求验证手机号且不支持 `+86`、同时手头没有可接收 OpenAI 短信的海外手机号时，才需要购买接码。
- **长效与短效规格对照（核对于 `2026-12-22`）**：
  - **短效接码（当前大厅在售）**：参考价 **`¥16.50 / 份`**（原价 ¥25），在短窗口内完成当次验证，**过期未收到短信或换号不收费**；
  - **长效接码**：参考价 **`¥26.88 / 份`**（原价 ¥35），美国 `+1` 号码有效期通常 **21–30 天**，有效期内收到的短信都留在订单页，可反复接收二次验证码；
  - **在售说明**：长效与短效会随上游号码池供应切换，**大厅通常同一时间仅上架其中一种**，下单前请以 ProdClub 结算页实际在售规格与金额为准。
- **注意区分**：接码商品**不包含** ChatGPT Plus / Pro 订阅，仅用于接收短信验证码。

---

## 四、看懂 Codex 限额：5 小时窗口 vs 周额度

| 维度 | ChatGPT Plus（¥128.88/月） | Pro 10x（¥685.80/月） | Pro 20x（¥1,109/月） | Pro 50x（¥3,549/月） |
| :--- | :--- | :--- | :--- | :--- |
| **5 小时短窗口限制** | **有**（密集写代码易触发临时暂停） | **无** | **无** | **无** |
| **周额度基准** | 1x 基准 | 约 10 倍 Plus | 约 20 倍 Plus | 约 50 倍 Plus |
| **适合开发强度** | 轻中度辅助、修小 Bug | 个人重度全天主力 | 多仓库持续重度研发 | 极限多代理并发 |

- **为什么周额度还剩 50% 却用不了？** 如果你是 Plus，大概率是撞上了 **5 小时短窗口上限**，输入 `/status` 看具体重置倒计时即可；如果频繁被打断，升级 **Pro 10x** 即可彻底移除 5 小时短窗口限制。
- **共享额度提醒**：OpenAI 自 2026 年 12 月起调整 Plus 与 Pro 的 ChatGPT 和 Codex 共用部分高阶额度（快速聊天 Instant 不扣），同时重度使用网页深度研究和终端 Codex 时建议留出一周观察真实消耗。

---

## 五、Codex CLI vs Claude Code 客观对比

| 对比维度 | Codex CLI | Claude Code |
| :--- | :--- | :--- |
| **开源透明度** | CLI 本体开源（`openai/codex`） | 闭源官方 CLI |
| **订阅直连门槛** | ChatGPT Plus（参考价 **¥128.88/月**）即可直连，Pro 10x/20x/50x 平滑扩容 | 需 Claude Pro / Max 订阅或 API 账单，国内支付与风控门槛相对更高 |
| **远程 SSH 登录** | 原生支持 `codex login --device-auth` | 需配合终端/浏览器授权流程 |
| **典型适配场景** | 预算友好入门、大仓库测试/重构、配合 GPT-5 / Pro 推理模型 | 重度偏好 Claude 代码风格与长对话协作的团队 |

---

## 六、延伸阅读

- [Codex CLI 安装与登录教程：用 ChatGPT Plus / Pro 订阅直连](https://prodclub.party/guides/codex-cli-setup/?utm_source=github&utm_medium=docs)
- [Codex CLI 和 Claude Code 怎么选？订阅直连成本与场景对比](https://prodclub.party/guides/codex-cli-vs-claude-code/?utm_source=github&utm_medium=docs)
- [Codex 手机验证与美国 +1 长效接码说明](https://prodclub.party/guides/codex-sms/?utm_source=github&utm_medium=docs)
- [Codex 额度用完了怎么办？5 小时限额与周额度怎么看](https://prodclub.party/guides/codex-usage-limits/?utm_source=github&utm_medium=docs)
- [Awesome Codex CLI 中文学习资料导览](https://prodclub.party/resources/awesome-codex-cli/?utm_source=github&utm_medium=docs)
- [OpenAI & Codex 官方动态（含实时状态条）](https://prodclub.party/updates/?utm_source=github&utm_medium=docs)
