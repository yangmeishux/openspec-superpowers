---
name: /team-verify
description: 按 OpenSpec 与团队质量闸门验证实现结果。
argument-hint: <change-id>
allowed-tools: Bash(openspec:*) Bash(npm:*) Bash(pnpm:*) Bash(bun:*) Bash(make:*) Bashpytest:*) Bash(go:*) Read Edit
---

# Team Verify（团队验证）

## 目标

验证一个 OpenSpec 变更是否已实现，并且是否可进入评审或归档阶段。

## 输入

变更 id：$ARGUMENTS

如果 `$ARGUMENTS` 为空：
1. 运行 `openspec list`
2. 请用户选择
3. 当存在多个活跃变更时不要猜

## 必选 Skill

使用 `TeamVerificationGuard` skill。

## 工作流

1. **读取产物**
   - `openspec/changes/<change-id>/proposal.md`
   - `openspec/changes/<change-id>/tasks.md`
   - `openspec/changes/<change-id>/design.md`（如存在）
   - 相关 spec deltas

2. **Layer 1：OpenSpec 有效性**
   ```bash
   openspec validate <change-id> --strict
   ```
   - 如果校验失败，该变更不就绪

3. **Layer 2：任务完成度**
   - 检查 `tasks.md`
   - 每个必需任务都被标记为完成
   - 延期任务有明确说明
   - 已完成任务带有验证说明或证据

4. **Layer 3：项目级检查**
   根据项目约定选择命令：
   - lint
   - unit tests
   - integration tests
   - build
   - typecheck
   - migration dry run
   - browser QA for UI changes

5. **Layer 4：验收标准对齐**
   - 对每条验收标准
   - 映射到测试或手工证据
   - 标记 通过 / 失败 / 缺失证据

6. **生成验证报告**

## 输出格式

使用 `TeamVerificationGuard` skill 的 EvidenceTemplate.md：

```markdown
# 验证报告：<change-id>

## Summary

- 状态：就绪 / 未就绪
- 原因：[如果未就绪]

## OpenSpec 校验

- 命令：`openspec validate <change-id> --strict`
- 结果：通过 / 失败

## 任务完成度

- 完成任务：X / Y
- 延期任务：Z（原因：...）

## Project Checks

| 检查项 | 命令 | 结果 |
|--------|------|------|
| Lint | `npm run lint` | 通过 / 失败 |
| Unit Tests | `pytest tests/unit/` | 通过 / 失败 |
| Integration Tests | `pytest tests/integration/` | 通过 / 失败 |
| Build | `npm run build` | 通过 / 失败 |
| Typecheck | `tsc --noEmit` | 通过 / 失败 |

## Acceptance Criteria

| 验收标准 | 证据 | 状态 |
|----------|------|------|
| 用户可以用邮箱注册 | `pytest tests/auth/test_register.py` | 通过 |
| 注册后收到验证邮件 | 手工测试：测试账号注册流程 | 通过 |
| 未验证邮箱不能登录 | `pytest tests/auth/test_login_unverified.py` | 通过 |

## Remaining Risks

- [潜在风险]

## Archive Readiness

- 可归档 / 不可归档
- 原因：[如果不可归档]
```

## 强制停止条件

- **任何必需任务未完成**，不得宣称就绪
- **OpenSpec 校验失败**，不得宣称就绪
- **未运行测试且未给出理由**，不得宣称就绪
- **如果某项检查跑不了**，说明原因，并给出替代证据
- **不要根据"对话里没报错"推断通过**
- **不要隐藏跳过的检查**

## 示例

**示例：验证认证实现**
```
用户：/team-verify add-user-auth

AI：
1. 读取 proposal.md, tasks.md, spec deltas
2. 运行 openspec validate add-user-auth --strict
3. 检查 tasks.md：5/5 完成
4. 运行 pytest tests/ - 全通过
5. 运行 npm run build - 成功
6. 对齐验收标准：
   - 邮箱注册 ✓
   - 验证邮件 ✓
   - 未验证限制 ✓
7. 输出验证报告：就绪
```