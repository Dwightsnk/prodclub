# 免卡密直充 5 步保姆级教程（含可充边界、退款与开票说明）

> 整个流程无需自己购买卡密（CDK）再去第三方兑换页手工核销，也**不需要提供 ChatGPT 账号密码**。在同一个订单页内提交一次一次性 Session，通常 **1–2 分钟** 自动开通到你自己的账号上。

---

## 一、下单前必看：哪些账号能充？哪些暂时不能？

在付款前，先花 10 秒核对你的账号状态（可用本地离线工具 [`../tools/plan-calculator.html`](../tools/plan-calculator.html) 切换至「自检器」判断；拿不准账号地区是不是菲区或 Session 是否有效，也可在官方 [免费账号检测页](https://prodclub.ai/check?pc=E6Q49F) 不下单直接查询，测完记得返回点带码入口或结算页填 `E6Q49F`）：

### 可以直接开通
- **当前无有效订阅的免费个人账号**：Plus / Pro 10x / Pro 20x / Pro 50x 均可，支付宝与 USDT 均支持；
- **菲区有效 Plus / 低档 Pro 想直接升级更高档 Pro**：无需等到期，选择**支付宝**付款可直接覆盖升级——**无论原来的菲区订阅是在 ProdClub 还是在其他平台订的，只要在 ProdClub 成功升级 Pro，系统都会自动原路退差价，无需申请、无需联系客服**（具体金额以官方核算为准）。

### 暂时不能直接开通
- **已有有效订阅想续费/叠加 Plus**：需先取消原渠道自动续费，等当前周期到期恢复免费版后再买；
- **非菲区有效 Plus 想直接升 Pro**：需等当前 Plus 到期变回免费版后再买；
- **使用 USDT 付款想覆盖升级 Pro**：USDT 仅支持免费版账号新开，不支持覆盖已有订阅；
- **iOS App Store 订阅刚过期（处于约 72 小时宽限期内）**：请等满宽限期、网页端明确显示为 Free 后再下单；
- **Team / Business / Enterprise 团队或企业账号**：仅支持个人账号。

> **新号提醒**：如果是刚注册不到 3 天的新号，强烈建议先按 [`troubleshooting.md`](troubleshooting.md) 完成 2FA 绑定、时区对齐并免费版正常使用 3–7 天后再开订阅，能大幅降低新号触发风控降智的概率。

---

## 二、图文 5 步全流程

> 注：以下步骤图均为与主站同源的双主题（冰川白玉 / 曜石水银）**脱敏 1:1 流程示意图**——画面中展示的 `¥168 / ¥800` 等均为**官方原价示例**（实际经带码 `E6Q49F` 进入结算页自动享折），订单号、邮箱、二维码与 Session 均为虚构占位数据，实时界面与报价以官方订单页为准。

### 第 1 步：核对优惠码与实时报价，选择档位

通过优惠入口确认页面已带入优惠码 **`E6Q49F`**，核对最新人民币参考价（当前快照 ChatGPT Plus `¥128.88` / Pro 10x `¥685.80` / Pro 20x `¥1,109` / Pro 50x `¥3,549` / Codex 接码短效 `¥16.50`·长效 `¥26.88` / Gemini Pro `¥168`·Ultra 5x `¥819`·Ultra 20x `¥1,549`）与「可开发票」标记：

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/step-1-plans-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/step-1-plans.png" />
  <img src="../assets/step-1-plans.png" alt="Step 1 选档位与官方原价示例" width="100%" />
</picture>

### 第 2 步：阅读买家须知与 30 天售后条款，填写常用邮箱

点开目标套餐后，务必先确认左侧的**买家须知**（支付宝与 USDT 差异）和**售后条款**（30 天售后 / 未开通可退），在右侧填写**你本人能正常收信的常用邮箱**（无需注册平台账号，订单链接与售后凭证都会发到这个邮箱）：

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/step-2-order-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/step-2-order.png" />
  <img src="../assets/step-2-order.png" alt="Step 2 核对条款并填邮箱下单" width="100%" />
</picture>

### 第 3 步：支付宝或 USDT 扫码付款（服务费 ¥0）

提交订单后生成专属订单号，支持**支付宝人民币扫码**（部分档位支持 USDT BEP20 / Polygon / TRC20）。收款码通常 20 分钟内有效，付款完成后页面会自动推进，无需手动刷新：

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/step-3-pay-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/step-3-pay.png" />
  <img src="../assets/step-3-pay.png" alt="Step 3 扫码付款与收款回执" width="100%" />
</picture>

### 第 4 步：获取并粘贴一次性 Session（不交密码）

1. 在电脑浏览器中先登录你自己的 ChatGPT 账号；
2. 在同一浏览器的新标签页打开官方地址：
   ```text
   https://chatgpt.com/api/auth/session
   ```
3. 页面会显示一整段很长的 JSON 文本（占满一页属正常现象），按 `Ctrl + A`（macOS 按 `⌘ + A`）**全选并复制**（切勿只复制一半）；
4. 回到 ProdClub 订单页粘贴到 Session 输入框，系统会自动识别出你的账号邮箱，确认无误后点击「提交并开通」。

> **退款边界（先看清再提交）**：付款后尚未开通成功前，不想继续可直接点订单页右侧的「申请退款」，全额原路退回付款账户（支付宝一般 24 小时内到账）；**订阅一旦充值生效到个人账号，即不支持无理由退款或换绑账号**（生效后享 30 天订阅异常售后）。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/step-4-session-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/step-4-session.png" />
  <img src="../assets/step-4-session.png" alt="Step 4 提交一次性 Session 或申请退款" width="100%" />
</picture>

**提交前 3 秒核对（常见复制失败对照）：**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/session-check-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/session-check.png" />
  <img src="../assets/session-check.png" alt="Session 复制正误 3 秒对照卡" width="100%" />
</picture>

### 第 5 步：等待 1–2 分钟自动完成

提交后订单页实时显示开通进度（偶尔需要按提示完成一次安全校验）。看到「开通完成」后，刷新 ChatGPT 官网即可看到会员状态已生效，**原有历史对话、Memory 与设置全部原样保留**：

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/step-5-done-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/step-5-done.png" />
  <img src="../assets/step-5-done.png" alt="Step 5 自动开通完成与会员开通回执" width="100%" />
</picture>

> 想看完整动态交互过程，可访问在线主站的 1:1 交互演示：[AI PASS「看看怎么买」](https://prodclub.party/?utm_source=github&utm_medium=docs)

---

## 三、发票与售后规则速查

| 项目 | 规则说明 |
| :--- | :--- |
| **平台服务费** | `¥0`（不额外加收手续费） |
| **售后质保** | 按报价详情页「售后条款」执行（通常为开通后 30 天内）；售后期内如订阅异常掉档，凭订单号联系平台官方客服按条款处理 |
| **退款边界** | **未开通前**可在订单页点「申请退款」全额原路退回（支付宝一般 24 小时内到账）；**开通生效后不支持无理由退款或换绑账号**（享 30 天异常售后） |
| **开发票说明** | 带「可开发票」标记的商品，开通成功后可联系平台客服开票，另收开票金额 **5% 税点** |
| **「菲区」说明** | 仅指充值结算渠道所在地区，开通后的会员与官网直充体验一致；**日常使用无需挂菲律宾节点**，正常地区节点均可 |

---

## 四、延伸阅读

- [ProdClub 是什么？代充怎么用与靠谱吗](https://prodclub.party/guides/what-is-prodclub/?utm_source=github&utm_medium=docs)
- [ProdClub 邀请码 E6Q49F 怎么用？步骤与下单核对](https://prodclub.party/guides/prodclub-code/?utm_source=github&utm_medium=docs)
- [ChatGPT Session 是什么？怎么获取与安全提交](https://prodclub.party/guides/session-safety/?utm_source=github&utm_medium=docs)
- [ChatGPT Plus 怎么升级 Pro？菲区覆盖升级与退差价说明](https://prodclub.party/guides/chatgpt-plus-to-pro/?utm_source=github&utm_medium=docs)
- [ChatGPT 订阅可以开发票吗？企业报销与 5% 税点说明](https://prodclub.party/guides/chatgpt-invoice/?utm_source=github&utm_medium=docs)
- [Gemini Pro / Ultra 5x / 20x 个人 Gmail 原号直充 4 步准备教程](https://prodclub.party/guides/gemini-pro-ultra/?utm_source=github&utm_medium=docs)
- [ProdClub 代充退款和售后边界说明（没充上怎么办、多久到账）](https://prodclub.party/guides/prodclub-refund/?utm_source=github&utm_medium=docs)
