#!/bin/bash
# AI-Native Philosophy V4 项目骨架初始化脚本
# 推荐优先使用《精简启动手册》中的一键 Prompt（含苏格拉底澄清）。
# 本脚本适合已经想清楚需求、或想先生成骨架再澄清的用户。

mkdir -p docs/modules src/core src/modules/_template src/shared/contracts src/shared/ui skills/ai-native-philosophy
DATE=$(date +%Y-%m-%d)

# AGENTS.md
cat << 'EOF' > AGENTS.md
# AGENTS.md - 项目级 AI 协作与架构宪法（V4）

## 七条铁律（违反即视为任务失败）
1. **Web-First**：默认纯 Web。除非 goal.md 明确指定，禁止引入重型桌面端壳子或复杂微服务。
2. **零业务底座**：`src/core/` 仅负责布局、路由、类型化事件总线、模块自动注册、AI Tool 收集器、Skills 注册入口。严禁在 core 中编写任何业务逻辑或业务实体名。
3. **自包含积木**：所有新功能必须复制 `src/modules/_template/` 创建独立目录。模块可随时删除而不影响系统。
4. **隔离优先，共享显式**：严禁模块间直接 import。只允许通过 `src/shared/contracts/`、类型化事件总线、声明式全局状态进行通信。
5. **意图与策略外置**：每个模块必须在 `manifest.ts` 中暴露清晰的自然语言描述（含适用/不适用场景）与 `aiTools` 契约；复杂判断优先写在 `policy.md`。
6. **Skills 一等公民 + 完成即文档**：本理论已安装为 `skills/ai-native-philosophy/SKILL.md`。每次代码修改后必须同步更新 `plan.md`、必要时更新 `docs/changelog.md` 与 `docs/solutions.md`，否则任务视为未完成。
7. **升维检查点强制触发**：同一处改 ≥3 次、方案互掐、规则越加越乱、说不清「怎样才算好」时，禁止继续改细节，必须先输出升维报告。

## Task Completion Hook
1. 在 `plan.md` 更新对应任务状态与进展。
2. 新增/下线模块或调整核心接口时，在 `docs/changelog.md` 顶部追加记录。
3. 解决棘手 Bug 后，将「现象 + 根因 + 已验证方案」写入 `docs/solutions.md`。
4. 触发升维时，简要记录「原问题 → 真正问题 → 更高层解法」。

## 报告先行
任何非 trivial 改动必须先输出计划/体检报告，等待确认后再改代码。

## 理论常驻 Skill
任何新会话开始时，优先阅读 `skills/ai-native-philosophy/SKILL.md`。
EOF

# goal.md 模板（建议用一键 Prompt 的苏格拉底澄清后再认真填写）
cat << 'EOF' > goal.md
# Goal - 项目北极星与边界定义

## 1. 一句话核心愿景
> [请通过苏格拉底式澄清后填写：这个项目解决什么核心痛点？带来什么核心价值？]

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

# plan.md
cat << EOF > plan.md
# Plan - 动态作战看板与排期

> **当前阶段**：Phase 1 - 骨架初始化与 MVP 闭环验证  
> **最后更新**：$DATE

## 🧱 乐高积木模块矩阵
| 模块 ID | 模块名称 | 核心职责 | 依赖外部/端侧能力 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| \`core\` | 极简 Web 底座 | 布局、路由、事件总线、模块加载器、Tool 收集器、Skills 注册 | 无 | 🟡 待搭建 |
| \`mod-01\` | [核心模块名] | [一句话描述功能] | 无 | ⚪ 待开发 |

## 📋 当前 Sprint 执行清单
- [x] **Step 0**：初始化仓库骨架与活体文档体系（$DATE）
- [ ] **Step 1**：完成苏格拉底式需求澄清，认真填写 goal.md
- [ ] **Step 2**：确认理论 Skill 已安装，并安装外部配套 Skills
- [ ] **Step 3**：搭建 src/core/ 极简底座与自动模块注册器 + Tool/Skills 收集器
- [ ] **Step 4**：复制 _template 开发首个积木 mod-01 并跑通 MVP 闭环
EOF

# docs
cat << EOF > docs/changelog.md
# Changelog - 项目进化与变更日志

## [0.1.0] - $DATE
- **Init**: 初始化标准 AI-Native 项目骨架（V4），确立「极简底座 + 乐高模块化 + 文档驱动 + Skills 一等公民 + 理论常驻 Skill + 升维检查点 + 苏格拉底需求澄清」规范。
EOF

cat << EOF > docs/solutions.md
# Solutions & Troubleshooting - 问题与防踩坑记忆库

> 规则：凡是耗时超过 15 分钟解决的 Bug 或环境问题，必须按以下格式沉淀。升维案例也建议记录。

## [示例] 解决某依赖冲突或配置问题（$DATE）
- **现象**：[具体报错信息]
- **根因**：[底层原因分析]
- **已验证方案**：[具体解决步骤]
EOF

cat << 'EOF' > docs/skills.md
# Skills 清单与触发协议

> 初始化时安装，后续按需增补。弱用户与强用户都通过这些 Skills 完整实践 V4 理论。

## 已安装 / 推荐 Skills

| Skill | 用途 | 触发方式 | 状态 |
|-------|------|----------|------|
| AI-Native 哲学（本项目） | 项目宪法，时刻提醒七条铁律 | 新会话优先阅读 `skills/ai-native-philosophy/SKILL.md` | 已安装 |
| 升维 (Zoom-Out) | 卡点时强制拉远镜头 | `升维` 或 `/zoom-out` | 待安装 |
| Impeccable 风格 UI 流程 | 报告先行、多变体、点选修改 UI | `$impeccable shape/critique/live` 等 | 待安装 |
| 需求/设计审查 (grill-me 等) | 需求盘问、边界澄清 | 按各 Skill 文档 | 可选 |

## 使用纪律
- 出现升维触发信号时，必须先升维再动手。
- 非 trivial 改动必须先报告后改代码。
- 一次只改一块，改完更新 plan.md。
- 新项目必须先经过多轮需求澄清再写 goal.md。
EOF

# 理论 Skill（复制自标准内容）
cat << 'EOF' > skills/ai-native-philosophy/SKILL.md
# AI-Native 个人全栈开发哲学 Skill（项目内常驻）

> 本 Skill 是项目级「开发宪法」。任何 Agent 在本项目中工作前，应先阅读本文件。  
> 版本：V4  
> 触发：新会话开始、新增模块、架构调整、卡点、重构时自动提醒自己遵守。

## 七条铁律（违反即视为任务失败）

1. **Web-First，按需挂载本地能力**  
   默认纯网页交付。只有遇到浏览器物理边界时，才将本地能力抽象为独立的 Local Bridge 积木，并显式声明降级行为。

2. **零业务底座 + 自包含积木**  
   `src/core/` 只提供布局、路由、类型化事件总线、模块注册、Tool 收集器、Skills 注册入口。任何业务逻辑严禁进入 core。每个业务能力必须是独立可删除的目录。

3. **隔离优先，共享必须显式**  
   模块之间禁止直接 `import` 对方内部实现。只允许通过 `src/shared/contracts/`、类型化事件总线、声明式全局状态切片共享。

4. **文档即状态，代码即实现**  
   `goal.md`、`plan.md`、`AGENTS.md`、`docs/` 是项目的实时状态库。任何代码变更必须同步更新对应文档，否则任务视为未完成。

5. **意图与策略外置**  
   每个模块必须通过 `manifest` 暴露清晰的自然语言能力描述（含适用/不适用场景）与 JSON Schema 契约；复杂判断优先写在 `policy.md`。

6. **Skills 一等公民 + 完成即文档 + 进化接口闭合**  
   Skills 与业务积木同级。必须存在运行时 Tool 收集器与统一编排入口，让更强模型能在不改业务代码的情况下直接编排现有积木与 Skills。

7. **升维检查点强制触发（Zoom-Out Protocol）**  
   同一处连续修改 ≥ 3 次仍不满意、两个方案互掐、规则越加越乱、说不清「怎样才算好」时，**禁止继续改细节**，必须先输出升维报告再决定是否动手。

## 报告先行协议

任何非 trivial 改动（新模块、UI 重构、架构调整、复杂 Bug 修复）必须先输出计划或体检报告，等待确认后再改代码。

## 升维报告标准格式

```markdown
## 升维报告
**原表面问题**：
**真正该问的问题**：
**根因所在层级**：（方向 / 结构 / 接口 / 细节）
**不用做 / 该停的动作**：
**更高层解法或换法**：
**只改这一处的可用版本**（如有）：
**是否建议推倒重来**：是 / 否，理由
```

## 模块标准结构

```
src/modules/<module-name>/
├── manifest.ts          # 必须
├── policy.md            # 必须
├── index.ts             # 必须
├── ui/                  # 可选
├── logic/               # 可选
└── README.md            # 推荐
```

## Task Completion Hook（完成即文档）

1. 更新 `plan.md` 对应任务状态与进展
2. 新增/下线模块或调整核心接口时，在 `docs/changelog.md` 顶部追加记录
3. 解决耗时超过 15 分钟的问题后，写入 `docs/solutions.md`
4. 触发升维时，简要记录「原问题 → 真正问题 → 更高层解法」

## 使用建议

- 新会话开始时，先快速回顾本 Skill 与当前 `plan.md`、`goal.md`
- 卡点时主动建议用户使用「升维」
- 弱用户也要被引导完整实践本哲学，而不是绕过它
EOF

# 模块模板
cat << 'EOF' > src/modules/_template/manifest.ts
export interface ModuleManifest {
  id: string;
  name: string;
  description: string; // 必须包含：这个模块能做什么、适用场景、不适用场景
  route?: string;
  component?: () => Promise<{ default: any }>;
  requiresLocalBridge?: boolean;
  recommendedSkills?: string[];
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
  // recommendedSkills: ['zoom-out', 'ai-native-philosophy'],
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

echo "✅ V4 项目骨架初始化完成！"
echo "推荐下一步：使用《精简启动手册_V4.md》中的一键 Prompt 进行苏格拉底式需求澄清，并完善 goal.md。"
```
