# Verification Evidence Template（验证证据模板）

## 验证报告模板

```markdown
# 验证报告：<change-id>

## Summary

- 状态：就绪 / 未就绪
- 原因：[如果未就绪]

## OpenSpec 校验

- 命令：`openspec validate <change-id> --strict`
- 结果：通过 / 失败
- 输出：
  ```
  [校验命令输出摘要]
  ```

## 任务完成度

- 完成任务：X / Y
- 延期任务：Z
  - 延期任务 1：[原因]
  - 延期任务 2：[原因]

## Project Checks

| 检查项 | 命令 | 结果 | 备注 |
|--------|------|------|------|
| Lint | `npm run lint` | 通过 / 失败 | [具体错误如有] |
| Unit Tests | `pytest tests/unit/` | 通过 / 失败 | [覆盖率] |
| Integration Tests | `pytest tests/integration/` | 通过 / 失败 | [备注] |
| Build | `npm run build` | 通过 / 失败 | [备注] |
| Typecheck | `tsc --noEmit` | 通过 / 失败 | [备注] |

## Acceptance Criteria

| 验收标准 | 证据 | 状态 | 备注 |
|----------|------|------|------|
| 用户可以用邮箱注册 | `pytest tests/auth/test_register.py -v` | ✅ 通过 | 5 passed |
| 注册后收到验证邮件 | 手工测试：测试账号注册流程 | ✅ 通过 | 截图：~/Downloads/register.png |
| 未验证邮箱不能登录 | `pytest tests/auth/test_login_unverified.py` | ✅ 通过 | 3 passed |

## Remaining Risks

- [潜在风险 1]
- [潜在风险 2]

## Archive Readiness

- 可归档 / 不可归档
- 原因：[如果不可归档]
```

---

## 检查结果表格示例

### 通过示例

```markdown
| 检查项 | 命令 | 结果 | 备注 |
|--------|------|------|------|
| Lint | `npm run lint` | ✅ 通过 | 0 errors, 0 warnings |
| Unit Tests | `pytest tests/unit/` | ✅ 通过 | 42 passed, coverage 85% |
| Build | `npm run build` | ✅ 通过 | 无错误 |
```

### 失败示例

```markdown
| 检查项 | 命令 | 结果 | 备注 |
|--------|------|------|------|
| Lint | `npm run lint` | ❌ 失败 | 2 errors in auth/routes.py |
| Unit Tests | `pytest tests/unit/` | ❌ 失败 | 1 failed: test_login.py::test_invalid_email |
| Build | `npm run build` | ⏭️ 跳过 | 依赖 lint 通过 |
```

---

## 验收标准映射示例

### 有测试覆盖

```markdown
| 验收标准 | 证据 | 状态 |
|----------|------|------|
| 用户可以用邮箱注册 | `pytest tests/auth/test_register.py::test_email_register -v` | ✅ |
| 密码长度 >= 8 | `pytest tests/auth/test_register.py::test_password_length -v` | ✅ |
```

### 手工验证

```markdown
| 验收标准 | 证据 | 状态 |
|----------|------|------|
| 登录页面样式正确 | 手工验证步骤：1. 打开 /login 2. 对比设计稿 3. 截图保存 | ✅ |
| 验证邮件内容正确 | 手工验证：发送测试邮件，检查内容 | ✅ |
```

### 缺失证据

```markdown
| 验收标准 | 证据 | 状态 |
|----------|------|------|
| 登录失败显示错误 | 缺失 | ❌ 需补充测试 |
| 验证链接有效期 24h | 缺失 | ❌ 需补充测试 |
```