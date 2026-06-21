# 公众号小红书封面图 Skill

> 把一篇文章的**思维过程**画成一张一看就懂的简笔画草图封面，本地直出高清 PNG，一次同时产出**公众号（2.35:1）**和**小红书（3:4）**两个比例。
>
> A "thinking-sketch" cover-image skill for Chinese content creators: turn an article's underlying logic into a hand-drawn napkin sketch, rendered locally to high-res PNG in both WeChat (2.35:1) and Xiaohongshu (3:4) aspect ratios.

---

## 这是什么

大多数封面图是"主题装饰"——一个机器人、一堆金币、一座赛博都市，跟正文关系很弱。

这个 skill 不一样：它把文章的**思维过程**（作者是怎么想清楚这件事的、论证沿着什么路径走）画成一张简笔画草图。读者点开之前，就已经"看懂"了这篇文章的逻辑形状。

灵感来自《餐巾纸的背面》（Dan Roam）：复杂问题都能用圆圈、线条、箭头、小人拆解清楚，人人都能画，丑也没关系。

工具链全程本地完成：AI 手写 SVG 矢量图 → Chrome headless 渲染成高清 PNG。**不依赖外部作图站、无水印、可批量、零成本。**

## 特性

- 🧠 **思维驱动构图**：先判断文章的论证结构（对比 / 数据 / 路径 / 时间 / 流程 / 因果），再据此画图，不是无脑配图
- ⚪ **纯白背景**：干净纯白底，绝不发黄（不用米黄 / 奶油色）
- 📐 **双比例一次出**：每次同时生成公众号 2.35:1 和小红书 3:4 两张
- ✏️ **真·简笔画感**：手抖位移滤镜 + 不规则线条，专门对抗 AI"自动美化成精致插画"
- 🖼 **本地高清直出**：Chrome `--headless` 4 倍渲染，输出 4700×2000 / 2700×3600 高清 PNG
- 📁 **自动归档**：成品自动落到桌面的 `简笔画图片` 文件夹

## 效果示例

`examples/` 里放了一组示例（同一构图的公众号版 + 小红书版）。

## 环境要求

- Windows（脚本为 PowerShell）
- 已安装 Google Chrome 或 Microsoft Edge（脚本自动探测）
- 一个能写 SVG 的 AI agent（Claude Code / Claude 等）来调用本 skill

## 安装

把本仓库克隆到本地任意位置：

```bash
git clone https://github.com/<your-name>/wechat-xhs-cover-skill.git
```

**作为 AI agent skill 使用**：把 `SKILL.md` 和 `references/` 放进你的 agent 技能目录（如 Claude Code 的 `~/.claude/skills/sketch-cover/`），渲染脚本 `render.ps1` 可直接命令行调用、无需额外配置。

## 用法

1. 写完文章后，把文章（或核心论点）发给 AI，说「**用简笔画 skill 做封面**」
2. AI 会先提炼文章的思维构图，手写两版 SVG（公众号 + 小红书）
3. 调用 `render.ps1` 渲染成高清 PNG，自动存到 `桌面\简笔画图片`

直接命令行渲染单个 SVG：

```powershell
# 公众号 2.35:1（4 倍 → 4700×2000）
.\render.ps1 -Svg "cover_gzh.svg" -Preset gzh -Scale 4
# 小红书 3:4（3 倍 → 2700×3600）
.\render.ps1 -Svg "cover_xhs.svg" -Preset xhs -Scale 3
```

不指定 `-Out` 时，PNG 自动落到 `桌面\简笔画图片\<同名>.png`。

## 目录结构

```
wechat-xhs-cover-skill/
├── README.md
├── LICENSE                       # MIT
├── SKILL.md                      # 技能主文件：思维构图法 + SVG 约定 + 渲染流程
├── render.ps1                    # SVG → 高清 PNG 渲染脚本（Chrome headless）
├── references/
│   └── sketch-style-guide.md     # 简笔画元素词库 + 子风格 prompt 模板 + 示例
└── examples/                     # 示例成品
```

## 交流

这是我的第一个开源项目，欢迎使用、提 issue、一起打磨。

微信：**batzyc**（备注一下来意，欢迎交流、探讨 👋）

## License

[MIT](LICENSE) © 2026 batzyc — 随意使用、修改、商用，保留版权声明即可。
