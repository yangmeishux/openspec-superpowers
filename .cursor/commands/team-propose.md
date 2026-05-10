---
name: /team-propose
id: team-propose
category: Team AI Workflow
description: 使用团队护栏创建 OpenSpec 变更提案。
---

<!-- TEAM-AI:START -->
**目的**
创建一个 OpenSpec 变更并生成规划产物。**本阶段不要实现代码。**

**输入**
可以是：
- 一个 kebab-case 的 change id，例如 `add-user-auth`
- 或一段自然语言描述

**必选 Skill**
在开始写产物之前，先使用 `team-openspec-guard`。

**步骤**
1. 读取 `openspec/project.md`，如果存在则读取 `openspec/AGENTS.md`
2. 运行 `openspec list` 与 `openspec list --specs`
3. 选择一个唯一、以动词开头的 change id
4. 创建 `openspec/changes/<change-id>/`
5. 生成：
   - `proposal.md`
   - 当存在架构或取舍时生成 `design.md`
   - `tasks.md`
   - `specs/<capability>/spec.md`
6. 确保每条需求至少有一个 `#### 场景:`
7. 运行 `openspec validate <change-id> --strict`
8. 停止并请用户评审

**强制停止条件**
- 如果 Open Questions 会影响字段、数据契约、权限、迁移或 UX 行为分支，请保持它们显式可见，并在实现前停止
- 如果校验失败，请先修复 OpenSpec 产物再对外输出
- 如果 change id 已存在，先询问是继续还是新建一个 id
- 本阶段不要实现代码
<!-- TEAM-AI:END -->