# AI-Native

个人方法论文档仓库。主线是一套写给"个人开发者 + AI 助手"协作开发全栈产品的可执行方法论——**AI-Native 个人全栈开发哲学**（乐高式解耦 + 文档驱动演进），当前版本 **V7.1**，V1–V7 的完整历史保留在 [`philosophy/history/`](philosophy/history/)。仓库里还放着 SSA 理论、抗折旧工作系统等文档，见[其他文档](#其他文档)。

## 当前版本：V7.1

一句话：用分流的执行协议替代重流程，让 AI 在结构清晰的项目里持续干活而不跑偏。

核心理念：按需轻量 · 极简底座 · 乐高模块化 · 活体文档驱动 · 意图与策略外置 · Skills 一等公民 · 升维检查点 · 单 Agent 虚拟蜂群执行 · Token 效率优先 · 神灯式需求洞察

V7.1 相对 V7 的变化：把升维、Impeccable、神灯、Matt Pocock 等外部 Skills 的官方仓库和安装命令写进了 Skill、手册和三套提示词，Agent 不再回头向用户要下载地址。

### 快速开始

按场景选一套提示词，完整复制发给 AI：

| 场景 | 入口 |
|------|------|
| 新项目 | [`一键启动提示词-新项目.md`](philosophy/v7.1/一键启动提示词-新项目.md) |
| 重构已有项目 | [`一键启动提示词-重构项目.md`](philosophy/v7.1/一键启动提示词-重构项目.md) |
| 复刻他人项目 | [`一键启动提示词-复刻项目.md`](philosophy/v7.1/一键启动提示词-复刻项目.md) |

推荐阅读顺序：

1. [`skills/ai-native-philosophy/SKILL.md`](philosophy/v7.1/skills/ai-native-philosophy/SKILL.md) —— 最高约束
2. [`精简启动手册_V7.1.md`](philosophy/v7.1/精简启动手册_V7.1.md) —— 日常入口
3. 上面的场景提示词
4. [`AI-Native_个人全栈开发哲学_V7.1.md`](philosophy/v7.1/AI-Native_个人全栈开发哲学_V7.1.md) —— 总论
5. [`单Agent虚拟蜂群协作协议_优化落地版.md`](单Agent虚拟蜂群协作协议_优化落地版.md) —— 执行层专文

外部 Skills 的安装地址汇总在 [`外部Skills安装地址速查.md`](philosophy/v7.1/外部Skills安装地址速查.md)。

## 目录结构

```
.
├── README.md
├── philosophy/
│   ├── v7.1/              # 当前版本
│   └── history/           # V1–V7 历史版本（每个版本一个目录）
├── SSA_理论文档_v1.md
├── SSA_理论文档_v2.md
├── 单Agent虚拟蜂群协作协议_优化落地版.md
├── 抗折旧工作系统方法论.md
└── 药神：AI全链路创作_职场转型与教育落地实战手册_湫天整理.html
```

## 版本历史

| 版本 | 位置 | 要点 |
|------|------|------|
| V7.1 | [`philosophy/v7.1/`](philosophy/v7.1/) | 外部 Skills 官方安装地址写进 Skill / 手册 / 提示词 |
| V7 | [`history/v7/`](philosophy/history/v7/) | 收敛版：Token 分流、单 Agent 虚拟蜂群执行层、文档状态变了才写、三入口 + 常驻 Skill |
| V6.4 | [`history/v6.4/`](philosophy/history/v6.4/) | 三场景实操加固与自检 |
| V6.3 | [`history/v6.3/`](philosophy/history/v6.3/) | 文档驱动、少形式主义 |
| V6.2 | [`history/v6.2/`](philosophy/history/v6.2/) | 角色扩展纪律 + 弱模型防呆输出卡 |
| V6.1 | [`history/v6.1/`](philosophy/history/v6.1/) | 把 Token 控制写成硬规则 |
| V6 | [`history/v6/`](philosophy/history/v6/) | 角色扩展 + 三套场景提示词（新项目 / 重构 / 复刻） |
| V5 | [`history/v5/`](philosophy/history/v5/) | 启动时主动给出外部 Skills 安装命令 |
| V4 | [`history/v4/`](philosophy/history/v4/) | 理论常驻为项目内 Skill；需求澄清升级为苏格拉底多轮 |
| V3 | [`history/v3/`](philosophy/history/v3/) | 乐高式解耦 + 文档驱动演进模型成型；傻瓜式一键启动手册 |
| V2 | [`history/v2/`](philosophy/history/v2/) | 对抗式审查强化版，六条铁律 |
| V1 | [`history/v1/`](philosophy/history/v1/) | 最早的两篇文档：理论指南 + 脚手架与开工指令集 |

历史版本的组成和快照说明见 [`philosophy/history/README.md`](philosophy/history/README.md)。

## 其他文档

这几个主题暂时没有归档成体系，先以单篇文档放在根目录：

- [`SSA_理论文档_v2.md`](SSA_理论文档_v2.md) —— 自主主权智能体（SSA）的一般理论 v2：经济可行性、谱系持久性、选择漂移、自修改极限与可控性的统一框架。v2 是从自己的批判视角重建的分析理论，不是实现指南。
- [`SSA_理论文档_v1.md`](SSA_理论文档_v1.md) —— v1：对《自主维持型智能体实现宪章》的审核与展开。
- [`单Agent虚拟蜂群协作协议_优化落地版.md`](单Agent虚拟蜂群协作协议_优化落地版.md) —— 单 Agent 模拟四角色的执行协议，也是 V7.1 包的执行层专文。
- [`抗折旧工作系统方法论.md`](抗折旧工作系统方法论.md) —— 与其追会过时的 AI 技巧，不如搭一套随 AI 变强而放大的目标、标准与协作边界。
- [`药神：AI全链路创作_职场转型与教育落地实战手册_湫天整理.html`](药神：AI全链路创作_职场转型与教育落地实战手册_湫天整理.html) —— 一份浏览器直接打开的 HTML 实战手册。

## 更新约定

- 新版本放在 `philosophy/` 下新建目录（如 `v7.2/`），不动历史目录。
- 旧版本一旦被新版替代，整体移入 `philosophy/history/`。
- 根目录只放当前版本之外的单篇文档；同一主题攒够几篇再考虑建目录。
