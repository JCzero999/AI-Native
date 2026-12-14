# AI-Native 个人全栈开发哲学：乐高式解耦与文档驱动演进模型 V2

> **核心理念**：按需轻量 · 极简底座 · 乐高模块化 · 活体文档驱动 · 意图与策略外置 · 随 AI 进化而增强  
> **版本**：V2（对抗式审查强化版）  
> **适用场景**：个人开发者 + AI Agent 协同的全栈工具/效率/数据产品

---

## 〇、 六条铁律（宪法级，Agent 每次开工必读）

1. **Web-First，按需挂载本地能力**  
   默认纯网页交付。只有遇到浏览器物理边界时，才将本地能力抽象为独立的 Local Bridge 积木。

2. **零业务底座 + 自包含积木**  
   `src/core/` 只提供「水电煤」（布局、路由、事件总线、模块注册、Tool 收集器）。任何业务逻辑严禁进入 core。每个业务能力必须是独立可删除的目录。

3. **隔离优先，共享必须显式**  
   模块之间禁止直接 `import` 对方内部实现。允许的共享方式仅限：`src/shared/contracts/` 中的接口与类型、类型化事件总线、声明式全局状态切片。

4. **文档即状态，代码即实现**  
   `goal.md`、`plan.md`、`AGENTS.md`、`docs/` 是项目的实时状态库。任何代码变更必须同步更新对应文档，否则任务视为未完成。

5. **意图与策略外置**  
   每个模块必须通过 `manifest` 暴露清晰的自然语言能力描述与 JSON Schema 契约；复杂判断规则优先沉淀在 `policy.md`，代码中只保留薄调用层。

6. **完成即文档 + 进化接口闭合**  
   必须存在运行时 Tool 收集器与统一编排入口，让更强模型能在不改业务代码的情况下直接编排现有积木。

---

## 一、 核心形态哲学：按需轻量，绝不过度设计

### 1.1 Web 网页端即默认终极形态（Web-First）

90% 的工具、效率应用与数据产品，纯 Web 网页端就是最佳交付形态：
- 点开链接即用，迭代零成本
- 天然易于分享与多端访问
- 无需为了「显得专业」而在初期引入 Electron / Tauri 或原生移动端

### 1.2 特例按需挂载（Edge-Case On-Demand）

只有当业务遇到浏览器的物理边界时（必须读写本地机密文件、调用本地桌面软件、执行高权限脚本、直连内网），才将端侧能力抽象为独立的 **Local Bridge 积木**。

形成清晰的物理分离：
- **云端大脑**（Web）：负责交互、编排、展示、状态管理
- **本地手脚**（Local Bridge）：负责执行重活/脏活，通过标准化接口与 Web 通信

Local Bridge 必须满足：
- 通过模块的 `requiresLocalBridge: true` 显式声明
- 通信优先使用本地 WebSocket 或 HTTP
- 必须定义降级行为（无法连接时如何提示用户）
- 绝不污染 `src/core/`

---

## 二、 顶层架构哲学：分形模块化与「乐高式」拼装

### 2.1 零业务底座（The Core Shell）

底座就像一块乐高底板，只提供「水电煤」：

| 职责 | 说明 |
|------|------|
| 统一布局壳子 | 全局导航、侧边栏、内容区框架 |
| 路由分发器 | 基于模块声明的路由自动注册 |
| 类型化事件总线 | 跨模块通信的唯一推荐通道 |
| 模块自动注册中心 | 扫描并加载所有符合约定的模块 |
| AI Tool 收集器 | 汇总所有模块的 `aiTools`，暴露给编排层 |
| 全局状态声明式切片（可选） | 仅允许显式注册的共享状态 |

**铁律**：底座代码在项目中后期严禁膨胀。任何具体业务的 `if-else`、实体名、业务判断，绝对不允许写进底座。

### 2.2 完全自包含的积木模块（Self-Contained Modules）

每一个业务功能都是一个完全独立的微模块目录。模块内部自成闭环，包含：

```
src/modules/<module-name>/
├── manifest.ts          # 必须：能力声明 + AI Tool 契约
├── policy.md            # 必须：自然语言策略与规则
├── index.ts             # 必须：导出 manifest 与可选初始化
├── ui/                  # UI 组件（或 component.tsx）
├── logic/               # 核心业务逻辑（纯函数优先）
└── README.md            # 推荐：模块级说明
```

**可插拔性**：做到「做一块、拼一块、测一块」。任何一块实验性积木如果验证失败，直接删除该文件夹即可，系统其余部分零报错、零残留。

### 2.3 防腐化铁律（模块间绝对隔离 + 显式共享）

- **严禁跨模块直接引用**：模块 A 绝对禁止直接 `import` 模块 B 内部的任何文件或函数。
- **标准通信机制**：
  1. 类型化事件总线（`src/core/event-bus`）
  2. `src/shared/contracts/` 中的接口与类型定义
  3. 通过 core 声明式注册的全局状态切片（必须注明所属模块）
- **禁止隐式耦合**：事件名必须类型化，禁止随意字符串事件。

### 2.4 共享层的边界（防止过度隔离）

允许存在 `src/shared/`，但必须遵守：
- 只放真正跨模块复用的**无业务逻辑**工具、类型、UI 原子组件
- 任何带业务语义的共享必须提升为独立积木，或通过 contracts 声明
- 依赖方向永远是「模块 → shared / core」，禁止反向

---

## 三、 工程治理哲学：活体文档作为「第一数据库」（Docs-as-State）

在 AI 协同开发时代，人类与 AI 之间最高效、最持久的记忆介质是结构化的 Markdown 文件系统。**文件系统本身就是项目的实时状态库。**

### 3.1 核心文档角色

| 核心文档 | 角色定位 | 核心价值 | 更新时机 |
|----------|----------|----------|----------|
| **`AGENTS.md`** | 项目级 AI 宪法 | 任何新接手 Agent 的第一阅读入口。规定架构边界、编码规范、强制文档更新钩子 | 架构变更时 |
| **`goal.md`** | 北极星与红线 | 锚定终极愿景、核心 KPI、「绝对不做清单（Non-Goals）」 | 立项与重大方向调整时 |
| **`plan.md`** | 动态作战看板 | 实时反映当前阶段、正在拼的积木、任务排期与阻塞点 | 每次任务完成后 |
| **`docs/changelog.md`** | 项目进化史 | 按时间倒序记录模块上下线、接口变更、架构微调 | 模块新增/下线/核心接口变更时 |
| **`docs/solutions.md`** | 防踩坑免疫库 | 沉淀耗时 Bug 的「现象 + 根因 + 已验证方案」 | 解决棘手问题后 |
| **`docs/modules/<id>.md`** | 模块规格书 | 单个积木的详细规格、边界、验收标准 | 新模块设计时 |

### 3.2 防过期机制（Task Completion Hook）

每次完成代码修改或模块开发后，**必须同步执行以下动作**，否则任务视为未完成：

1. **进度同步**：在 `plan.md` 中更新对应任务状态（`[ ]` → `[x]`）及当前进展。
2. **变更留痕**：新增/下线模块或调整核心接口时，在 `docs/changelog.md` 顶部追加记录。
3. **排错沉淀**：解决任何耗时超过 15 分钟的 Bug 或配置问题后，将「现象 + 根因 + 方案」写入 `docs/solutions.md`。
4. **规格同步**：若模块能力发生实质性变化，同步更新对应的 `docs/modules/<id>.md`。

### 3.3 大项目文档分层

当模块数量超过 8–10 个时：
- Agent 强制阅读范围收窄为：`AGENTS.md` + `goal.md` + 当前相关的 `plan.md` 段落 + 相关 `docs/modules/*.md` + `docs/solutions.md`
- 避免每次都强制全文阅读导致 token 浪费与关键信息淹没

---

## 四、 终极进化密码：为什么「AI 越强，产品越强」？

传统软件的逻辑是死板的，底层大模型升级不会让传统软件自动变聪明。要让项目具备「随底层 AI 进化而自动增值」的能力，必须在设计之初埋下**三个闭合的进化接口**：

### 4.1 接口即意图（Schema over Code）—— Manifest 层

编写任何模块时，不要只为人类点击设计 UI 按钮，必须同步编写结构化的 `ModuleManifest`：

```ts
export interface ModuleManifest {
  id: string;                    // 唯一标识
  name: string;                  // 界面展示名称
  description: string;           // 自然语言能力描述（必须包含适用场景与不适用场景）
  route?: string;                // Web 路由（可选）
  component?: () => Promise<{ default: any }>;
  requiresLocalBridge?: boolean;
  aiTools?: Array<{
    name: string;
    description: string;
    parametersSchema: Record<string, any>;  // JSON Schema
    handler: (args: any) => Promise<any>;
  }>;
}
```

**进化效应**：底座在运行时自动收集所有模块的描述与 Tool，暴露给大模型。当未来更强的推理模型问世时，它无需修改一行业务代码，就能自主阅读模块说明书，将多个独立积木动态编排成全新的自动化工作流。

### 4.2 提示词策略化（Prompt-as-Policy）—— Policy 层

凡是涉及复杂分类、意图判断、规则校验、文本生成的逻辑，绝不写死在代码的 `if-else` 中，而是抽离为模块目录下的 `policy.md`。

**进化效应**：底层模型智力每提升一代，模块处理边缘复杂场景的准确率就会免费提升一个台阶。代码层只负责「读取 policy + 调用模型 + 处理结果」。

### 4.3 统一编排入口（Orchestration Layer）—— 闭合关键

必须存在一个**项目级 Agent 入口**（可放在 `src/core/orchestrator` 或独立页面），它能：
1. 读取 `goal.md` 的当前目标
2. 获取运行时收集到的所有可用 Tools（来自各模块 Manifest）
3. 按需读取相关 `policy.md`
4. 让模型自主决定如何组合现有积木完成更高阶任务

**没有这一层，「AI 越强产品越强」就只是口号。**

### 4.4 认知资产飞轮

随着开发推进，思考、业务规则与踩坑记录不断沉淀进 `docs/`，项目仓库最终会演变为「专属垂直知识库 + 标准化可插拔工具箱」，成为你自己最强大的数字资产。

---

## 五、 新项目开工极简「三步法」

1. **三分钟建骨架**  
   运行初始化脚本，生成标准目录与核心文档；花 3 分钟填好 `goal.md` 的核心愿景与不做清单。

2. **跑通最小 MVP 闭环**  
   不求大而全，只搭建最简 Web 底座，并拼上**第 1 块核心积木**，跑通从输入到输出的完整闭环。

3. **AI 接管滚雪球**  
   将 `AGENTS.md` 与 `goal.md` 交给开发 Agent，严格执行「一模块一目录、改代码必更文档」的纪律，像拼乐高一样持续叠加新能力。

---

## 六、 项目可操作性验证清单

用以下问题快速检验一个项目是否真正践行了本哲学：

| 检验项 | 通过标准 |
|--------|----------|
| 删除任意一个业务模块目录后，系统是否还能启动且无报错？ | 是 |
| 新增一个功能是否几乎只需要复制 `_template` 并填内容？ | 是 |
| 换一个全新的 Agent，只给它 `AGENTS.md` + `goal.md` + `plan.md`，它能否在不破坏架构的前提下继续开发？ | 是 |
| 模型升级后，是否存在「不改业务代码、只靠更强推理就能组合出新工作流」的路径？ | 有明确的 Orchestration 入口与 Tool 收集器 |
| 文档与代码是否长期保持可接受的一致性？ | 有强制更新钩子 |
| Local Bridge 是否被隔离在独立积木中，且定义了降级行为？ | 是 |

---

# 实战部分：新项目初始化脚手架与 AI 开工指令集

> **使用说明**：每次开启新项目（或重构旧项目）时，执行**第一步（运行一键脚本）**和**第二步（复制开工 Prompt 给 AI）**，即可在 3 分钟内完成高标准工程初始化。

---

## 第一步：一键生成全套骨架与模板脚本

### 方式 A：Windows PowerShell（保存为 `init-project.ps1`）

```powershell
# 创建标准目录结构
$dirs = @(
  "docs",
  "docs/modules",
  "src/core",
  "src/modules/_template",
  "src/shared/contracts",
  "src/shared/ui"
)
foreach ($d in $dirs) { New-Item -ItemType Directory -Force -Path $d | Out-Null }

$date = Get-Date -Format "yyyy-MM-dd"

# 1. AGENTS.md
@"
# AGENTS.md - 项目级 AI 协作与架构宪法

## 六条铁律（违反即视为任务失败）
1. **Web-First**：默认纯 Web。除非 goal.md 明确指定，禁止引入重型桌面端壳子或复杂微服务。
2. **零业务底座**：``src/core/`` 仅负责布局、路由、类型化事件总线、模块自动注册、AI Tool 收集器。严禁在 core 中编写任何业务逻辑或业务实体名。
3. **自包含积木**：所有新功能必须复制 ``src/modules/_template/`` 创建独立目录。模块可随时删除而不影响系统。
4. **隔离优先，共享显式**：严禁模块间直接 import。只允许通过 ``src/shared/contracts/``、类型化事件总线、声明式全局状态进行通信。
5. **意图与策略外置**：每个模块必须在 ``manifest.ts`` 中暴露清晰的自然语言描述（含适用/不适用场景）与 ``aiTools`` 契约；复杂判断优先写在 ``policy.md``。
6. **完成即文档**：每次代码修改后必须同步更新 ``plan.md``、必要时更新 ``docs/changelog.md`` 与 ``docs/solutions.md``，否则任务视为未完成。

## Task Completion Hook
1. 在 ``plan.md`` 更新对应任务状态与进展。
2. 新增/下线模块或调整核心接口时，在 ``docs/changelog.md`` 顶部追加记录。
3. 解决棘手 Bug 后，将「现象 + 根因 + 已验证方案」写入 ``docs/solutions.md``。
"@ | Set-Content -Path "AGENTS.md" -Encoding UTF8

# 2. goal.md
@"
# Goal - 项目北极星与边界定义

## 1. 一句话核心愿景
> [请在此填写：这个项目解决什么核心痛点？带来什么核心价值？]

## 2. Phase 1 最小可行性闭环（MVP）
- [ ] **核心积木 1（mod-01）**：[描述最核心的单一业务闭环]
- [ ] **验收标准**：[达到什么具体效果，证明该方向成立？]

## 3. 架构边界与「绝对不做清单」（Non-Goals）
- **交付形态**：纯 Web 网页端（是否需要按需挂载 Local Bridge：[否 / 是，请注明原因]）
- **绝对不做清单**：
  - ❌ 现阶段不做复杂的多用户权限与登录系统
  - ❌ 现阶段不做过度设计的花哨 UI 动效
  - ❌ 现阶段不做 [其他明确不做的事项]
"@ | Set-Content -Path "goal.md" -Encoding UTF8

# 3. plan.md
@"
# Plan - 动态作战看板与排期

> **当前阶段**：Phase 1 - 骨架初始化与 MVP 闭环验证  
> **最后更新**：$date

## 🧱 乐高积木模块矩阵
| 模块 ID | 模块名称 | 核心职责 | 依赖外部/端侧能力 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| ``core`` | 极简 Web 底座 | 布局、路由、事件总线、模块加载器、Tool 收集器 | 无 | 🟡 待搭建 |
| ``mod-01`` | [核心模块名] | [一句话描述功能] | 无 | ⚪ 待开发 |

## 📋 当前 Sprint 执行清单
- [x] **Step 0**：初始化仓库骨架与活体文档体系（$date）
- [ ] **Step 1**：完善 ``goal.md`` 目标定义，确认技术栈选型
- [ ] **Step 2**：搭建 ``src/core/`` 极简底座与自动模块注册器 + Tool 收集器
- [ ] **Step 3**：复制 ``_template`` 开发首个积木 ``mod-01`` 并跑通 MVP 闭环
"@ | Set-Content -Path "plan.md" -Encoding UTF8

# 4. docs/changelog.md
@"
# Changelog - 项目进化与变更日志

## [0.1.0] - $date
- **Init**: 初始化标准 AI-Native 项目骨架（V2），确立「极简底座 + 乐高模块化 + 文档驱动 + 进化接口闭合」规范。
"@ | Set-Content -Path "docs/changelog.md" -Encoding UTF8

# 5. docs/solutions.md
@"
# Solutions & Troubleshooting - 问题与防踩坑记忆库

> 规则：凡是耗时超过 15 分钟解决的 Bug 或环境问题，必须按以下格式沉淀。

## [示例] 解决某依赖冲突或配置问题（$date）
- **现象**：[具体报错信息]
- **根因**：[底层原因分析]
- **已验证方案**：[具体解决步骤]
"@ | Set-Content -Path "docs/solutions.md" -Encoding UTF8

# 6. 标准积木模板
@"
export interface ModuleManifest {
  id: string;
  name: string;
  description: string; // 必须包含：这个模块能做什么、适用场景、不适用场景
  route?: string;
  component?: () => Promise<{ default: any }>;
  requiresLocalBridge?: boolean;
  aiTools?: Array<{
    name: string;
    description: string;
    parametersSchema: Record<string, any>;
    handler: (args: any) => Promise<any>;
  }>;
}

export const manifest: ModuleManifest = {
  id: 'template',
  name: '模板模块',
  description: '这是模块模板。请替换为真实描述，并明确写出适用场景与不适用场景。',
  // route: '/template',
  // component: () => import('./ui'),
  // aiTools: [],
};
"@ | Set-Content -Path "src/modules/_template/manifest.ts" -Encoding UTF8

@"
# 模块业务规则与 AI 策略 (Policy)

> 在此用自然语言定义本模块的判断规则、分类标准、边界条件或 Prompt 模板。
> 代码中应尽量只保留「读取本文件 + 调用模型 + 处理结果」的薄层，避免硬编码复杂逻辑。

## 适用场景
- 

## 不适用场景
- 

## 核心判断规则
- 

## 示例 Prompt 模板（如有）
\`\`\`
\`\`\`
"@ | Set-Content -Path "src/modules/_template/policy.md" -Encoding UTF8

@"
export { manifest } from './manifest';
// 可选：模块初始化逻辑
export function init() {
  // 注册事件监听、初始化本地状态等
}
"@ | Set-Content -Path "src/modules/_template/index.ts" -Encoding UTF8

Write-Host "✅ 项目初始化完成（V2）！请先编辑 goal.md，然后复制【开工 Prompt】发给 AI。" -ForegroundColor Green
```

### 方式 B：Mac / Linux Bash（保存为 `init-project.sh`）

```bash
#!/bin/bash
mkdir -p docs/modules src/core src/modules/_template src/shared/contracts src/shared/ui
DATE=$(date +%Y-%m-%d)

cat << 'EOF' > AGENTS.md
# AGENTS.md - 项目级 AI 协作与架构宪法

## 六条铁律（违反即视为任务失败）
1. **Web-First**：默认纯 Web。除非 goal.md 明确指定，禁止引入重型桌面端壳子或复杂微服务。
2. **零业务底座**：`src/core/` 仅负责布局、路由、类型化事件总线、模块自动注册、AI Tool 收集器。严禁在 core 中编写任何业务逻辑或业务实体名。
3. **自包含积木**：所有新功能必须复制 `src/modules/_template/` 创建独立目录。模块可随时删除而不影响系统。
4. **隔离优先，共享显式**：严禁模块间直接 import。只允许通过 `src/shared/contracts/`、类型化事件总线、声明式全局状态进行通信。
5. **意图与策略外置**：每个模块必须在 `manifest.ts` 中暴露清晰的自然语言描述（含适用/不适用场景）与 `aiTools` 契约；复杂判断优先写在 `policy.md`。
6. **完成即文档**：每次代码修改后必须同步更新 `plan.md`、必要时更新 `docs/changelog.md` 与 `docs/solutions.md`，否则任务视为未完成。

## Task Completion Hook
1. 在 `plan.md` 更新对应任务状态与进展。
2. 新增/下线模块或调整核心接口时，在 `docs/changelog.md` 顶部追加记录。
3. 解决棘手 Bug 后，将「现象 + 根因 + 已验证方案」写入 `docs/solutions.md`。
EOF

cat << 'EOF' > goal.md
# Goal - 项目北极星与边界定义

## 1. 一句话核心愿景
> [请在此填写：这个项目解决什么核心痛点？带来什么核心价值？]

## 2. Phase 1 最小可行性闭环（MVP）
- [ ] **核心积木 1（mod-01）**：[描述最核心的单一业务闭环]
- [ ] **验收标准**：[达到什么具体效果，证明该方向成立？]

## 3. 架构边界与「绝对不做清单」（Non-Goals）
- **交付形态**：纯 Web 网页端（是否需要按需挂载 Local Bridge：[否 / 是，请注明原因]）
- **绝对不做清单**：
  - ❌ 现阶段不做复杂的多用户权限与登录系统
  - ❌ 现阶段不做过度设计的花哨 UI 动效
  - ❌ 现阶段不做 [其他明确不做的事项]
EOF

cat << EOF > plan.md
# Plan - 动态作战看板与排期

> **当前阶段**：Phase 1 - 骨架初始化与 MVP 闭环验证  
> **最后更新**：$DATE

## 🧱 乐高积木模块矩阵
| 模块 ID | 模块名称 | 核心职责 | 依赖外部/端侧能力 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| \`core\` | 极简 Web 底座 | 布局、路由、事件总线、模块加载器、Tool 收集器 | 无 | 🟡 待搭建 |
| \`mod-01\` | [核心模块名] | [一句话描述功能] | 无 | ⚪ 待开发 |

## 📋 当前 Sprint 执行清单
- [x] **Step 0**：初始化仓库骨架与活体文档体系（$DATE）
- [ ] **Step 1**：完善 \`goal.md\` 目标定义，确认技术栈选型
- [ ] **Step 2**：搭建 \`src/core/\` 极简底座与自动模块注册器 + Tool 收集器
- [ ] **Step 3**：复制 \`_template\` 开发首个积木 \`mod-01\` 并跑通 MVP 闭环
EOF

cat << EOF > docs/changelog.md
# Changelog - 项目进化与变更日志

## [0.1.0] - $DATE
- **Init**: 初始化标准 AI-Native 项目骨架（V2），确立「极简底座 + 乐高模块化 + 文档驱动 + 进化接口闭合」规范。
EOF

cat << EOF > docs/solutions.md
# Solutions & Troubleshooting - 问题与防踩坑记忆库

> 规则：凡是耗时超过 15 分钟解决的 Bug 或环境问题，必须按以下格式沉淀。

## [示例] 解决某依赖冲突或配置问题（$DATE）
- **现象**：[具体报错信息]
- **根因**：[底层原因分析]
- **已验证方案**：[具体解决步骤]
EOF

cat << 'EOF' > src/modules/_template/manifest.ts
export interface ModuleManifest {
  id: string;
  name: string;
  description: string; // 必须包含：这个模块能做什么、适用场景、不适用场景
  route?: string;
  component?: () => Promise<{ default: any }>;
  requiresLocalBridge?: boolean;
  aiTools?: Array<{
    name: string;
    description: string;
    parametersSchema: Record<string, any>;
    handler: (args: any) => Promise<any>;
  }>;
}

export const manifest: ModuleManifest = {
  id: 'template',
  name: '模板模块',
  description: '这是模块模板。请替换为真实描述，并明确写出适用场景与不适用场景。',
  // route: '/template',
  // component: () => import('./ui'),
  // aiTools: [],
};
EOF

cat << 'EOF' > src/modules/_template/policy.md
# 模块业务规则与 AI 策略 (Policy)

> 在此用自然语言定义本模块的判断规则、分类标准、边界条件或 Prompt 模板。
> 代码中应尽量只保留「读取本文件 + 调用模型 + 处理结果」的薄层，避免硬编码复杂逻辑。

## 适用场景
- 

## 不适用场景
- 

## 核心判断规则
- 

## 示例 Prompt 模板（如有）
```
```
EOF

cat << 'EOF' > src/modules/_template/index.ts
export { manifest } from './manifest';
// 可选：模块初始化逻辑
export function init() {
  // 注册事件监听、初始化本地状态等
}
EOF

echo "✅ 项目初始化完成（V2）！请先编辑 goal.md，然后复制【开工 Prompt】发给 AI。"
```

---

## 第二步：标准化 AI 开工指令集（直接复制发给开发 Agent）

### 场景 1：开启一个全新项目（从 0 到 1）

```text
请先完整阅读当前仓库根目录下的 AGENTS.md、goal.md 和 plan.md。

你需要作为本项目的首席架构师与全栈开发 Agent，严格遵守 AGENTS.md 中的六条铁律：
1. 默认纯 Web 优先，极简底座 + 乐高模块化。
2. src/core/ 只能包含布局、类型化事件总线、基于 ModuleManifest 的自动模块扫描加载器、AI Tool 收集器，严禁混入业务逻辑。
3. 所有业务功能必须复制 src/modules/_template/ 创建独立目录，严禁跨模块直接引用。
4. 意图与策略外置：manifest 描述必须清晰（含适用/不适用场景），复杂判断优先写在 policy.md。
5. 活体文档同步：每完成一步必须更新 plan.md，必要时更新 changelog 与 solutions。

【你的当前任务】：
不要急着写业务代码。请先根据 goal.md 的需求：
1. 推荐一套最轻量、最适合本项目的 Web 技术栈，并更新到 plan.md 中；
2. 给出 src/core/ 底座的详细设计方案（重点包含：类型化事件总线、模块自动注册、AI Tool 收集器、统一编排入口的设计）；
3. 给出第一个核心积木 mod-01 的模块规格书（写入 docs/modules/mod-01.md）；
4. 确认方案后，我们再开始逐个文件落地代码。
```

### 场景 2：重构一个已有的旧项目（盘整迁移）

```text
我需要将当前这个已有项目，按照 AGENTS.md 和 goal.md 定义的新架构进行模块化重构。

【你的第一步任务（只盘点、不动手改代码）】：
1. 扫描现有项目的全部代码目录，梳理出所有核心业务功能点、外部依赖以及需要特殊本地权限的动作；
2. 输出一份《现有项目重构盘整方案》，明确指出：
   - 哪些代码应剥离进 src/core/ 极简底座；
   - 现有功能应该拆解成哪几个独立的乐高积木（填入 plan.md 的模块矩阵中）；
   - 是否存在必须依赖 Local Bridge 才能执行的特例动作，以及如何隔离；
3. 将这份盘整计划更新到 plan.md 中，等我确认后再开始按模块逐一迁移代码。
```

### 场景 3：日常追加新功能（拼装新积木）

```text
请先阅读 AGENTS.md、plan.md 和 docs/solutions.md（避免踩历史坑）。

现在我需要为项目新增一个功能积木：【在此描述你的新功能需求】。

请严格按以下标准流程执行：
1. 先在 docs/modules/ 下为该新模块创建一份简明的规格说明书（含目标、边界、验收标准）；
2. 复制 src/modules/_template/ 创建新的独立模块目录，完整实现 UI、核心逻辑，并在 manifest.ts 中写清楚供 AI 调用的 description（必须含适用/不适用场景）和 aiTools 契约；
3. 复杂判断规则优先写进 policy.md；
4. 确保不修改任何其他已有模块的内部实现；
5. 完成后，同步更新 plan.md 看板状态和 docs/changelog.md 变更记录。
```

---

## 附录：src/core/ 最小参考实现要点（供落地时参考）

实现底座时建议至少覆盖以下能力（可用 React + TypeScript 或你选择的技术栈）：

1. **类型化事件总线**  
   禁止任意字符串事件名，使用泛型或映射类型约束事件与 payload。

2. **模块自动扫描与注册**  
   使用 `import.meta.glob`（Vite）或等价机制扫描 `src/modules/*/index.ts`，收集所有 manifest，注册路由与初始化。

3. **AI Tool 收集器**  
   遍历所有已注册模块的 `aiTools`，汇总成统一列表，供编排层使用。

4. **统一编排入口（Orchestration）**  
   提供一个可被模型调用的入口，能够：
   - 获取当前所有可用 Tools
   - 读取 goal.md 与相关 policy
   - 让模型决定调用顺序与参数

5. **错误边界与模块隔离**  
   单个模块加载失败不应导致整个应用崩溃。

（具体代码可在实际技术栈确定后由 Agent 生成，本附录只定义必须具备的能力边界。）

---

**V2 相对 V1 的核心强化点**：
- 明确六条可被 Agent 直接执行的铁律
- 补齐「共享必须显式」的边界，防止过度隔离与隐式耦合
- 闭合进化接口：增加统一编排入口与运行时 Tool 收集器要求
- 强化 Manifest 描述必须包含适用/不适用场景
- 完善模块模板结构与文档防过期机制
- 增加项目可操作性验证清单
- Local Bridge 接口与降级要求明确化

这份文档可直接作为个人项目的顶层方法论与开工手册使用。
```
