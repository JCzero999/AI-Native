#!/bin/bash
mkdir -p docs/modules src/core src/modules/_template src/shared/contracts src/shared/ui
DATE=$(date +%Y-%m-%d)

cat << 'EOF' > AGENTS.md
# AGENTS.md - 项目级 AI 协作与架构宪法（V3）

## 七条铁律（违反即视为任务失败）
1. **Web-First**：默认纯 Web。除非 goal.md 明确指定，禁止引入重型桌面端壳子或复杂微服务。
2. **零业务底座**：`src/core/` 仅负责布局、路由、类型化事件总线、模块自动注册、AI Tool 收集器、Skills 注册入口。严禁在 core 中编写任何业务逻辑或业务实体名。
3. **自包含积木**：所有新功能必须复制 `src/modules/_template/` 创建独立目录。模块可随时删除而不影响系统。
4. **隔离优先，共享显式**：严禁模块间直接 import。只允许通过 `src/shared/contracts/`、类型化事件总线、声明式全局状态进行通信。
5. **意图与策略外置**：每个模块必须在 `manifest.ts` 中暴露清晰的自然语言描述（含适用/不适用场景）与 `aiTools` 契约；复杂判断优先写在 `policy.md`。
6. **Skills 一等公民 + 完成即文档**：初始化时必须安装配套 Skills。每次代码修改后必须同步更新 `plan.md`、必要时更新 `docs/changelog.md` 与 `docs/solutions.md`，否则任务视为未完成。
7. **升维检查点强制触发**：同一处改 ≥3 次、方案互掐、规则越加越乱、说不清「怎样才算好」时，禁止继续改细节，必须先输出升维报告。

## Task Completion Hook
1. 在 `plan.md` 更新对应任务状态与进展。
2. 新增/下线模块或调整核心接口时，在 `docs/changelog.md` 顶部追加记录。
3. 解决棘手 Bug 后，将「现象 + 根因 + 已验证方案」写入 `docs/solutions.md`。
4. 触发升维时，简要记录「原问题 → 真正问题 → 更高层解法」。

## 报告先行
任何非 trivial 改动必须先输出计划/体检报告，等待确认后再改代码。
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
| \`core\` | 极简 Web 底座 | 布局、路由、事件总线、模块加载器、Tool 收集器、Skills 注册 | 无 | 🟡 待搭建 |
| \`mod-01\` | [核心模块名] | [一句话描述功能] | 无 | ⚪ 待开发 |

## 📋 当前 Sprint 执行清单
- [x] **Step 0**：初始化仓库骨架与活体文档体系（$DATE）
- [ ] **Step 1**：完善 \`goal.md\` 目标定义，确认技术栈选型
- [ ] **Step 2**：安装配套 Skills 并写入 docs/skills.md
- [ ] **Step 3**：搭建 \`src/core/\` 极简底座与自动模块注册器 + Tool/Skills 收集器
- [ ] **Step 4**：复制 \`_template\` 开发首个积木 \`mod-01\` 并跑通 MVP 闭环
EOF

cat << EOF > docs/changelog.md
# Changelog - 项目进化与变更日志

## [0.1.0] - $DATE
- **Init**: 初始化标准 AI-Native 项目骨架（V3），确立「极简底座 + 乐高模块化 + 文档驱动 + Skills 一等公民 + 升维检查点 + 进化接口闭合」规范。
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

> 初始化时安装，后续按需增补。弱 Agent 优先通过这些 Skills 的结构化命令工作。

## 已安装 / 推荐 Skills

| Skill | 用途 | 触发方式 | 状态 |
|-------|------|----------|------|
| 升维 (Zoom-Out) | 卡点时强制拉远镜头，先问对问题 | \`升维\` 或 \`/zoom-out\` | 待安装 |
| Impeccable 风格 UI 流程 | 报告先行、多变体、点选修改 UI | \`$impeccable shape/critique/live\` 等 | 待安装 |
| 需求/设计审查 | 需求盘问、架构图、边界澄清 | 按各 Skill 文档 | 可选 |
| TDD / 重构 / 修 Bug | 降低实现漂移 | 按各 Skill 文档 | 可选 |

## 使用纪律
- 出现升维触发信号时，必须先升维再动手。
- 非 trivial 改动必须先报告后改代码。
- 一次只改一块，改完更新 plan.md。
EOF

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
  // recommendedSkills: ['zoom-out'],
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
\`\`\`
\`\`\`
EOF

cat << 'EOF' > src/modules/_template/index.ts
export { manifest } from './manifest';
// 可选：模块初始化逻辑
export function init() {
  // 注册事件监听、初始化本地状态等
}
EOF

echo "✅ 项目初始化完成（V3）！请先编辑 goal.md，然后执行 Skills 安装，再复制【开工 Prompt】发给 AI。"
