下面为你整理成**两份独立、完整、可直接保存沉淀为 `.md` 文件的终极文档**。

* **文档一：`01_AI-Native_开发哲学与理论指南.md**` —— 你的顶层方法论与架构思想，用于指导未来所有项目的选型、拆解与演进。
* **文档二：`02_新项目初始化脚手架与AI开工指令集.md**` —— 实战开工手册，内含“一键生成全套目录与初始内容的自动化脚本”以及“直接复制喂给 AI Agent 的标准化开工 Prompt”。

---

# 文档一：`01_AI-Native_开发哲学与理论指南.md`

```markdown
# AI-Native 个人全栈开发哲学与理论指南
> **核心理念**：按需轻量 · 极简底座 · 乐高模块化 · 活体文档驱动 · 随 AI 进化而增强

---

## 一、 核心形态哲学：按需轻量，绝不过度设计

在启动任何新项目时，首要原则是**拒绝重型架构与盲目跨端**，以最小成本验证最高价值：

1. **Web 网页端即默认终极形态（Web-First）**：
   * 90% 的工具、效率应用与数据产品，纯 Web 网页端就是最佳交付形态。点开链接即用，迭代零成本，天然易于分享与多端访问。
   * 绝不为了“显得专业”而在初期引入重型桌面端壳子（如 Electron/Tauri）或原生移动端开发。
2. **特例按需挂载（Edge-Case On-Demand）**：
   * 只有当业务遇到浏览器的物理边界时（例如：必须读写本地机密文件、调用本地桌面软件、执行本地高权限脚本、直连内网环境），才将端侧能力抽象为一个独立的**“本地桥接插件（Local Bridge）”**按需挂载。
   * 此时形成**“云端大脑（Web 负责交互、编排、展示） + 本地手脚（Local Bridge 负责执行重活/脏活）”**的物理分离模式，确保核心应用永远保持轻量。

---

## 二、 顶层架构哲学：分形模块化与“乐高式”拼装

为了保证项目在持续迭代半年、一年后依然不腐化、不臃肿，所有工程必须严格遵循**“零业务底座 + 自包含积木”**的拓扑结构：

### 1. 零业务底座（The Core Shell）
* **职责**：底座就像一块乐高底板，只提供“水电煤”——**统一布局壳子、路由分发器、全局事件总线、模块自动注册中心、以及 AI Tool 收集器**。
* **铁律**：底座代码在项目中后期**严禁膨胀**。任何具体业务的 `if-else` 判断，绝对不允许写进底座。

### 2. 完全自包含的积木模块（Self-Contained Modules）
* **职责**：每一个业务功能都是一个完全独立的微模块目录。模块内部自成闭环，包含：**独立 UI 界面 + 局部状态 + 核心逻辑 + AI 技能声明（Manifest） + 自然语言策略（Policy）**。
* **可插拔性**：做到“做一块、拼一块、测一块”。任何一块实验性积木如果验证失败，直接删除该文件夹即可，系统其余部分零报错、零残留。

### 3. 防腐化铁律（模块间绝对隔离）
* **严禁跨模块直接引用**：模块 A 绝对禁止直接 `import` 模块 B 内部的任何文件或函数。
* **标准通信机制**：模块之间的数据传递与联动，必须通过底座提供的**全局事件总线（Event Bus）**或标准数据契约进行，彻底消除网状耦合。

---

## 三、 工程治理哲学：活体文档作为“第一数据库”（Docs-as-State）

在 AI 协同开发时代，人类与 AI 之间最高效、最持久的记忆介质不是复杂的数据库，而是结构化的 Markdown 文件系统。**文件系统本身就是项目的实时状态库：**

| 核心文档 | 角色定位 | 核心价值 |
| :--- | :--- | :--- |
| **`AGENTS.md`** | **项目级 AI 宪法** | 任何新接手的 AI Agent 的第一阅读入口。规定架构边界、编码规范、以及改完代码后的强制文档更新钩子。 |
| **`goal.md`** | **北极星与红线** | 锚定项目终极愿景、核心 KPI 以及“绝对不做清单（Non-Goals）”，防止项目在迭代中范围蔓延、偏离初心。 |
| **`plan.md`** | **动态作战看板** | 实时反映当前处于哪个阶段、正在拼哪块积木、任务排期与阻塞点，实现人类与 AI 的进度对齐。 |
| **`docs/solutions.md`** | **防踩坑免疫库** | 沉淀所有耗时的 Bug 现象、底层根因与已验证的 Fix 方案。确保换了任何 AI 接手，都不会在同一个坑里跌倒两次。 |
| **`docs/changelog.md`** | **项目进化史** | 按时间倒序记录每一次模块的上下线、接口变更与架构微调，随时可回溯项目演进脉络。 |

---

## 四、 终极进化密码：为什么“AI 越强，产品越强”？

传统软件的逻辑是死板的，底层大模型升级不会让传统软件自动变聪明。要让你的项目具备**“随底层 AI 进化而自动增值”**的能力，必须在设计之初埋下三个进化接口：

1. **接口即意图（Schema over Code）**：
   * 编写任何模块时，不要只为人类点击设计 UI 按钮，必须同步编写一份结构化的 `ModuleManifest`（包含清晰的自然语言功能描述与 JSON Schema 参数契约）。
   * *进化效应*：底座在运行时自动收集所有模块的描述暴露给大模型。当未来更强的推理模型问世时，它无需你修改一行业务代码，就能自主阅读模块说明书，将多个独立积木动态编排成全新的自动化工作流。
2. **提示词策略化（Prompt-as-Policy）**：
   * 凡是涉及复杂分类、意图判断、规则校验、文本生成的逻辑，绝不写死在代码的 `if-else` 中，而是抽离为模块目录下的 `policy.md` 策略文件。
   * *进化效应*：底层模型智力每提升一代，模块处理边缘复杂场景的准确率就会免费提升一个台阶。
3. **认知资产飞轮**：
   * 随着开发推进，你的思考、业务规则与踩坑记录不断沉淀进 `docs/`，项目仓库最终会演变为**“专属垂直知识库 + 标准化可插拔工具箱”**，成为你自己最强大的数字资产。

---

## 五、 新项目开工极简“三步法”

每当脑海中涌现新想法准备立项时，严格按以下节奏推进：
1. **三分钟建骨架**：运行初始化脚本，生成标准目录与五份核心文档；花 3 分钟填好 `goal.md` 的核心愿景与不做清单。
2. **跑通最小 MVP 闭环**：不求大而全，只搭建最简 Web 底座，并拼上**第 1 块核心积木**，跑通从输入到输出的完整闭环。
3. **AI 接管滚雪球**：将 `AGENTS.md` 与 `goal.md` 交给开发 Agent，严格执行“一模块一目录、改代码必更文档”的纪律，像拼乐高一样持续叠加新能力。

```

---

# 文档二：`02_新项目初始化脚手架与AI开工指令集.md`

```markdown
# 新项目初始化脚手架与 AI 开工指令集
> **使用说明**：每次开启新项目（或重构旧项目）时，只需执行本手册的 **第一步（运行一键脚本）** 和 **第二步（复制开工 Prompt 给 AI）**，即可在 3 分钟内完成高标准工程初始化。

---

## 第一步：一键生成全套骨架与模板脚本

在新建的空项目根目录下，打开终端运行以下任意一种脚本，系统将自动创建标准目录树，并将所有初始规范内容自动写入对应文件。

### 方式 A：Windows PowerShell 一键脚本（保存为 `init-project.ps1` 运行）

```powershell
# 创建标准目录结构
$dirs = @("docs", "docs/modules", "src/core", "src/modules/_template", "src/shared")
foreach ($d in $dirs) { New-Item -ItemType Directory -Force -Path $d | Out-Null }

$date = Get-Date -Format "yyyy-MM-dd"

# 1. 写入 AGENTS.md
@"
# AGENTS.md - 项目级 AI 协作与架构宪法

## 1. 核心架构铁律（所有 Agent 必须无条件遵守）
- **默认纯 Web 优先**：本项目默认采用轻量化 Web 架构。除非 ``goal.md`` 明确指定，否则禁止引入重型桌面端壳子或复杂微服务。
- **底座与积木彻底解耦**：
  - ``src/core/`` 是极简底座，仅负责布局、路由分发、事件总线与模块自动注册，**严禁在 core 中编写具体业务逻辑**。
  - 所有新功能必须作为独立积木放入 ``src/modules/<module-name>/``（直接复制 ``src/modules/_template/`` 创建）。
- **模块间绝对隔离**：严禁模块 A 直接 ``import`` 模块 B 的内部文件。跨模块通信必须通过 ``src/core/`` 的事件总线或全局状态契约进行。
- **AI-Native 演进设计**：每个模块必须在 ``manifest.ts`` 中暴露清晰的自然语言描述与 ``aiTools`` 契约；复杂判断规则优先沉淀在模块内的 ``policy.md`` 中，避免硬编码写死。

## 2. “活体文档”强制更新钩子（Task Completion Hook）
每次完成代码修改或模块开发后，**必须同步执行以下动作**，否则任务视为未完成：
1. **进度同步**：在 ``plan.md`` 中更新对应任务状态（``[ ]`` -> ``[x]``）及当前进展。
2. **变更留痕**：新增/下线模块或调整核心接口时，在 ``docs/changelog.md`` 顶部追加记录。
3. **排错沉淀**：解决任何棘手 Bug 或配置报错后，将“现象 + 根因 + 方案”写入 ``docs/solutions.md``。
"@ | Set-Content -Path "AGENTS.md" -Encoding UTF8

# 2. 写入 goal.md
@"
# Goal - 项目北极星与边界定义

## 1. 一句话核心愿景
> [请在此填写：这个项目解决什么核心痛点？带来什么核心价值？]

## 2. Phase 1 最小可行性闭环（MVP）
- [ ] **核心积木 1（mod-01）**：[描述最核心的单一业务闭环]
- [ ] **验收标准**：[达到什么具体效果，证明该方向成立？]

## 3. 架构边界与“绝对不做清单”（Non-Goals）
- **交付形态**：纯 Web 网页端（是否需要按需挂载本地唤醒能力：[否 / 是，请注明原因]）
- **绝对不做清单**：
  - ❌ 现阶段不做复杂的多用户权限与登录系统。
  - ❌ 现阶段不做过度设计的花哨 UI 动效。
"@ | Set-Content -Path "goal.md" -Encoding UTF8

# 3. 写入 plan.md
@"
# Plan - 动态作战看板与排期

> **当前阶段**：Phase 1 - 骨架初始化与 MVP 闭环验证  
> **最后更新**：$date

## 🧱 乐高积木模块矩阵
| 模块 ID | 模块名称 | 核心职责 | 依赖外部/端侧能力 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| ``core`` | 极简 Web 底座 | 布局、路由、事件总线、模块加载器 | 无 | 🟡 待搭建 |
| ``mod-01`` | [核心模块名] | [一句话描述功能] | 无 | ⚪ 待开发 |

## 📋 当前 Sprint 执行清单
- [x] **Step 0**：初始化仓库骨架与活体文档体系（$date）
- [ ] **Step 1**：完善 ``goal.md`` 目标定义，确认技术栈选型
- [ ] **Step 2**：搭建 ``src/core/`` 极简底座与自动模块注册器
- [ ] **Step 3**：复制 ``_template`` 开发首个积木 ``mod-01`` 并跑通 MVP 闭环
"@ | Set-Content -Path "plan.md" -Encoding UTF8

# 4. 写入 docs/changelog.md & docs/solutions.md
@"
# Changelog - 项目进化与变更日志

## [0.1.0] - $date
- **Init**: 初始化标准 AI-Native 项目骨架，确立“极简底座 + 乐高模块化 + 文档驱动”规范。
"@ | Set-Content -Path "docs/changelog.md" -Encoding UTF8

@"
# Solutions & Troubleshooting - 问题与防踩坑记忆库

> 规则：凡是耗时超过 15 分钟解决的 Bug 或环境问题，必须按以下格式沉淀，防止重复踩坑。

## [示例] 解决某依赖冲突或配置问题（$date）
- **现象**：[具体报错信息]
- **根因**：[底层原因分析]
- **已验证方案**：[具体解决步骤]
"@ | Set-Content -Path "docs/solutions.md" -Encoding UTF8

# 5. 写入标准积木模板文件
@"
export interface ModuleManifest {
  id: string;               // 模块唯一标识，如 "data-sync"
  name: string;             // 界面菜单展示名称
  description: string;      // 用自然语言清晰描述模块能力（供人类与 AI 调度器阅读）
  route: string;            // Web 端访问路由路径
  component: () => Promise<{ default: any }>; // 懒加载 UI 入口
  requiresLocalBridge?: boolean; // 按需扩展：是否需要唤醒本地端能力（默认 false）
  aiTools?: Array<{
    name: string;
    description: string;
    parametersSchema: Record<string, any>;
    handler: (args: any) => Promise<any>;
  }>;
}
"@ | Set-Content -Path "src/modules/_template/manifest.ts" -Encoding UTF8

@"
# 模块业务规则与 AI 策略 (Policy)
> 在此用自然语言定义本模块的判断规则、分类标准或 Prompt 模板，避免在代码中写死硬编码逻辑。
"@ | Set-Content -Path "src/modules/_template/policy.md" -Encoding UTF8

Write-Host "✅ 项目初始化完成！请先编辑 goal.md，然后复制【开工 Prompt】发给 AI。" -ForegroundColor Green

```

### 方式 B：Mac / Linux Bash 一键脚本（保存为 `init-project.sh` 运行）

```bash
#!/bin/bash
mkdir -p docs/modules src/core src/modules/_template src/shared
DATE=$(date +%Y-%m-%d)

cat << 'EOF' > AGENTS.md
# AGENTS.md - 项目级 AI 协作与架构宪法

## 1. 核心架构铁律（所有 Agent 必须无条件遵守）
- **默认纯 Web 优先**：本项目默认采用轻量化 Web 架构。除非 `goal.md` 明确指定，否则禁止引入重型桌面端壳子或复杂微服务。
- **底座与积木彻底解耦**：
  - `src/core/` 是极简底座，仅负责布局、路由分发、事件总线与模块自动注册，**严禁在 core 中编写具体业务逻辑**。
  - 所有新功能必须作为独立积木放入 `src/modules/<module-name>/`（直接复制 `src/modules/_template/` 创建）。
- **模块间绝对隔离**：严禁模块 A 直接 `import` 模块 B 的内部文件。跨模块通信必须通过 `src/core/` 的事件总线或全局状态契约进行。
- **AI-Native 演进设计**：每个模块必须在 `manifest.ts` 中暴露清晰的自然语言描述与 `aiTools` 契约；复杂判断规则优先沉淀在模块内的 `policy.md` 中，避免硬编码写死。

## 2. “活体文档”强制更新钩子（Task Completion Hook）
每次完成代码修改或模块开发后，**必须同步执行以下动作**，否则任务视为未完成：
1. **进度同步**：在 `plan.md` 中更新对应任务状态（`[ ]` -> `[x]`）及当前进展。
2. **变更留痕**：新增/下线模块或调整核心接口时，在 `docs/changelog.md` 顶部追加记录。
3. **排错沉淀**：解决任何棘手 Bug 或配置报错后，将“现象 + 根因 + 方案”写入 `docs/solutions.md`。
EOF

cat << 'EOF' > goal.md
# Goal - 项目北极星与边界定义

## 1. 一句话核心愿景
> [请在此填写：这个项目解决什么核心痛点？带来什么核心价值？]

## 2. Phase 1 最小可行性闭环（MVP）
- [ ] **核心积木 1（mod-01）**：[描述最核心的单一业务闭环]
- [ ] **验收标准**：[达到什么具体效果，证明该方向成立？]

## 3. 架构边界与“绝对不做清单”（Non-Goals）
- **交付形态**：纯 Web 网页端（是否需要按需挂载本地唤醒能力：[否 / 是，请注明原因]）
- **绝对不做清单**：
  - ❌ 现阶段不做复杂的多用户权限与登录系统。
  - ❌ 现阶段不做过度设计的花哨 UI 动效。
EOF

cat << EOF > plan.md
# Plan - 动态作战看板与排期

> **当前阶段**：Phase 1 - 骨架初始化与 MVP 闭环验证  
> **最后更新**：$DATE

## 🧱 乐高积木模块矩阵
| 模块 ID | 模块名称 | 核心职责 | 依赖外部/端侧能力 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| \`core\` | 极简 Web 底座 | 布局、路由、事件总线、模块加载器 | 无 | 🟡 待搭建 |
| \`mod-01\` | [核心模块名] | [一句话描述功能] | 无 | ⚪ 待开发 |

## 📋 当前 Sprint 执行清单
- [x] **Step 0**：初始化仓库骨架与活体文档体系（$DATE）
- [ ] **Step 1**：完善 \`goal.md\` 目标定义，确认技术栈选型
- [ ] **Step 2**：搭建 \`src/core/\` 极简底座与自动模块注册器
- [ ] **Step 3**：复制 \`_template\` 开发首个积木 \`mod-01\` 并跑通 MVP 闭环
EOF

cat << EOF > docs/changelog.md
# Changelog - 项目进化与变更日志

## [0.1.0] - $DATE
- **Init**: 初始化标准 AI-Native 项目骨架，确立“极简底座 + 乐高模块化 + 文档驱动”规范。
EOF

cat << EOF > docs/solutions.md
# Solutions & Troubleshooting - 问题与防踩坑记忆库

> 规则：凡是耗时超过 15 分钟解决的 Bug 或环境问题，必须按以下格式沉淀，防止重复踩坑。

## [示例] 解决某依赖冲突或配置问题（$DATE）
- **现象**：[具体报错信息]
- **根因**：[底层原因分析]
- **已验证方案**：[具体解决步骤]
EOF

cat << 'EOF' > src/modules/_template/manifest.ts
export interface ModuleManifest {
  id: string;
  name: string;
  description: string;
  route: string;
  component: () => Promise<{ default: any }>;
  requiresLocalBridge?: boolean;
  aiTools?: Array<{
    name: string;
    description: string;
    parametersSchema: Record<string, any>;
    handler: (args: any) => Promise<any>;
  }>;
}
EOF

cat << 'EOF' > src/modules/_template/policy.md
# 模块业务规则与 AI 策略 (Policy)
> 在此用自然语言定义本模块的判断规则、分类标准或 Prompt 模板，避免在代码中写死硬编码逻辑。
EOF

echo "✅ 项目初始化完成！请先编辑 goal.md，然后复制【开工 Prompt】发给 AI。"

```

---

## 第二步：标准化 AI 开工指令集（直接复制发给开发 Agent）

初始化脚本跑完并简单填写 `goal.md` 后，根据你的场景选择以下对应的 Prompt 喂给 AI Agent：

### 场景 1：开启一个全新项目（从 0 到 1 启动指令）

```text
请先完整阅读当前仓库根目录下的 `AGENTS.md`、`goal.md` 和 `plan.md`。

你需要作为本项目的首席架构师与全栈开发 Agent，严格遵守 `AGENTS.md` 中的所有架构铁律：
1. **默认纯 Web 优先，极简底座 + 乐高模块化**：`src/core/` 只能包含基础布局、事件总线和基于 `ModuleManifest` 的自动模块扫描加载器，严禁混入业务逻辑。
2. **自包含积木开发**：所有业务功能必须复制 `src/modules/_template/` 创建独立目录，严禁跨模块直接引用。
3. **活体文档同步**：每完成一步代码编写，必须同步更新 `plan.md` 进度和 `docs/changelog.md`。

【你的当前任务】：
不要急着写业务代码。请先根据 `goal.md` 的需求：
1. 推荐一套最轻量、最适合本项目的 Web 技术栈，并更新到 `plan.md` 中；
2. 给出 `src/core/` 底座的详细设计方案，以及第一个核心积木 `mod-01` 的模块规格书（写入 `docs/modules/mod-01.md`）；
3. 确认方案后，我们再开始逐个文件落地代码。

```

### 场景 2：重构一个已有的旧项目（盘整迁移指令）

```text
我需要将当前这个已有项目，按照 `AGENTS.md` 和 `goal.md` 定义的新架构进行模块化重构。

【你的第一步任务（只盘点、不动手改代码）】：
1. 扫描现有项目的全部代码目录，梳理出所有核心业务功能点、外部依赖以及需要特殊本地权限的动作；
2. 输出一份《现有项目重构盘整方案》，明确指出：
   - 哪些代码应剥离进 `src/core/` 极简底座；
   - 现有功能应该拆解成哪几个独立的乐高积木（填入 `plan.md` 的模块矩阵中）；
   - 是否存在必须依赖本地端（Local Bridge）才能执行的特例动作；
3. 将这份盘整计划更新到 `plan.md` 中，等我确认后再开始按模块逐一迁移代码。

```

### 场景 3：日常追加新功能（拼装新积木指令）

```text
请先阅读 `AGENTS.md`、`plan.md` 和 `docs/solutions.md`（避免踩历史坑）。

现在我需要为项目新增一个功能积木：【在此描述你的新功能需求】。

请严格按以下标准流程执行：
1. 先在 `docs/modules/` 下为该新模块创建一份简明的规格说明书；
2. 复制 `src/modules/_template/` 创建新的独立模块目录，完整实现 UI、核心逻辑，并在 `manifest.ts` 中写清楚供 AI 调用的 `description` 和 `aiTools` 契约；
3. 确保不修改任何其他已有模块的代码；
4. 完成后，同步更新 `plan.md` 看板状态和 `docs/changelog.md` 变更记录。

```

```

<FollowUp label="Want me to generate a starter src/core/ auto-loader implementation in TypeScript/React to complete the boilerplate?" query="请帮我补充一份配套的 src/core/ 极简底座参考代码（包含模块自动扫描加载器、事件总线和 AI Tool 注册器），方便我需要时直接参考。"/>

```