---
name: /team-propose
description: 使用团队护栏创建 OpenSpec 变更提案。
argument-hint: <change-id-or-description>
allowed-tools: Bash(openspec:*) Read Write Edit
---

# Team Propose（团队提案）

## 目标

创建一个 OpenSpec 变更并生成规划产物。**本阶段不要实现代码。**

## 输入

用户输入：$ARGUMENTS

可以是：
- 一个 kebab-case 的 change id，例如 `add-user-auth`
- 或一段自然语言描述，例如 `add login with email verification`

如果 `$ARGUMENTS` 为空，在做任何事情之前先询问用户要构建的变更是什么。

## 必选 Skill

在开始写产物之前，先使用 `TeamOpenSpecGuard` skill。

## 工作流

1. **读取项目背景**
   - 读取 `openspec/project.md`
   - 如果存在则读取 `openspec/AGENTS.md`
   - 如果存在则读取 `.claude/rules/TeamAiDelivery.mdc`

2. **了解当前状态**
   - 运行 `openspec list`
   - 运行 `openspec list --specs`
   - 了解当前活跃工作与既有 specs

3. **确定 Change ID**
   - 选择一个唯一、以动词开头的 change id
   - 格式：`<动词-名词>`，例如 `add-user-auth`、`fix-login-timeout`
   - 如果 change id 已存在，先询问是继续还是新建

4. **创建目录结构**
   ```
   openspec/changes/<change-id>/
   ├── proposal.md
   ├── design.md        # 当存在架构或取舍时生成
   ├── tasks.md
   └── specs/<capability>/spec.md
   ```

5. **生成产物**
   - `proposal.md`：问题、目标、非目标、验收标准、未决问题
   - `design.md`（可选）：架构决策、取舍、技术方案
   - `tasks.md`：按依赖排序的任务列表，每个任务可验证
   - `spec.md`：spec deltas，每条需求至少一个场景

6. **运行校验**
   ```bash
   openspec validate <change-id> --strict
   ```

7. **停止并请求评审**
   - 报告产物位置
   - 报告校验结果
   - 报告未决问题
   - **等待人工评审**

## 强制停止条件

- **如果校验失败**，先修复 OpenSpec 产物再对外输出
- **如果未决问题会影响**：
  - API 字段
  - 权限
  - 数据迁移
  - 支付或安全相关行为
  - UX 分支行为
  - 向后兼容

  **必须保持未决问题显式可见，并在实现前停止。**

- **如果 change id 已存在**，先询问是继续还是新建一个 id
- **本阶段不要实现代码**

## 输出格式

```markdown
# 提案创建完成

- Change ID：`<change-id>`
- 目录：`openspec/changes/<change-id>/`

## 产物清单

- proposal.md ✓
- design.md ✓（或说明为何不需要）
- tasks.md ✓
- specs/<capability>/spec.md ✓

## 校验结果

[openspec validate 输出]

## 未决问题（如有）

- [未决问题列表]

## 下一步

请人工评审上述产物。评审通过后可执行：
```
/team-plan <change-id>
/team-apply <change-id>
```
```

## 示例

**示例：创建认证提案**
```
用户：/team-propose add user authentication with email verification

AI：
1. 读取 openspec/project.md
2. 运行 openspec list
3. 确定 change-id: add-user-auth
4. 创建 openspec/changes/add-user-auth/
5. 生成 proposal.md, tasks.md, specs/auth/spec.md
6. 运行 openspec validate add-user-auth --strict
7. 停止，请求评审
```