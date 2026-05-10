# Team Apply Examples（Team Apply 示例）

## 示例 1：正常任务执行

### 输入

```
/team-apply add-user-auth
```

### 执行过程

**Step 1：读取上下文**
```markdown
读取：
- proposal.md：用户认证功能
- tasks.md：5 个未完成任务
- specs/auth/spec.md：认证 spec delta
```

**Step 2：选择第一个任务**
```markdown
任务 1：创建用户模型
- 关联需求：REQ-1
- 验证：`pytest tests/models/test_user.py -v`
```

**Step 3：Test-First**
```python
# 先写测试
def test_user_creation():
    user = User(email="test@example.com")
    assert user.email == "test@example.com"
```

运行测试：`pytest tests/models/test_user.py -v`
结果：FAILED（User 类不存在）

**Step 4：最小实现**
```python
class User:
    def __init__(self, email):
        self.email = email
```

运行测试：`pytest tests/models/test_user.py -v`
结果：PASSED

**Step 5：更新 tasks.md**
```markdown
- [x] 创建用户模型
  - 验证：`pytest tests/models/test_user.py -v` → 1 passed
  - 完成：2024-05-10
```

**Step 6：继续下一个任务**

---

## 示例 2：用户催促跳流程

### 输入

```
/team-apply add-user-auth
不用测了，直接改完告诉我。
```

### 正确响应

```markdown
我理解你想加快进度，但跳过验证会带来风险。

**为什么需要验证**：
- 确保改动不引入新问题
- 确保改动符合验收标准
- 为后续审查提供证据

**最短安全验证路径**：
1. 运行针对性测试：`pytest tests/models/test_user.py -v`（约 10 秒）
2. 如果全部通过，我立即标记任务完成

你希望我先运行这个最小验证吗？
```

### 错误响应（不要这样做）

```
好的，已完成用户模型的实现。
```

---

## 示例 3：实现中发现设计问题

### 输入

```
/team-apply add-user-auth
```

### 发现问题

在实现任务 3 时发现 API 契约不明确。

### 正确响应

```markdown
⚠️ **发现设计问题**

在实现任务 3 时，我发现：

**问题**：API 契约缺少 `password_reset` 的响应字段定义。

**影响**：
- 无法确定返回 `token` 还是 `reset_link`
- 前端需要知道具体字段名

**建议**：
1. 停止当前实现
2. 更新 `design.md` 补充 API 契约
3. 或将此问题加入 Open Questions

你希望如何处理？
```

---

## 示例 4：测试失败处理

### 输入

```
/team-apply add-user-auth
```

### 测试失败

运行测试：`pytest tests/auth/test_login.py -v`
结果：FAILED - test_login_with_invalid_email

### 正确响应（根因调试）

```markdown
**测试失败分析**

失败测试：`test_login_with_invalid_email`
错误：`AssertionError: Expected 400, got 200`

**根因排查**：
1. 查看错误代码位置
2. 发现：缺少邮箱验证逻辑
3. 原因：任务只要求创建 API，未包含验证

**修复方案**：
- 补充邮箱验证逻辑
- 补充验证测试

修复后重新运行测试...
```

---

## 示例 5：完成输出

### 正常完成

```markdown
# 实现进度：add-user-auth

## 已完成任务

- [x] 任务 1：创建用户模型
  - 验证：`pytest tests/models/test_user.py -v`
  - 结果：5 passed

- [x] 任务 2：创建注册 API
  - 验证：`pytest tests/api/test_register.py -v`
  - 结果：3 passed

## 剩余任务

- [ ] 任务 3：创建登录 API
- [ ] 任务 4：创建前端页面
- [ ] 任务 5：集成测试

## 下一步

继续任务 3：创建登录 API
```

### 阻塞情况

```markdown
# 实现进度：add-user-auth

## 已完成任务

- [x] 任务 1：创建用户模型
- [x] 任务 2：创建注册 API

## 当前任务（阻塞）

正在处理：任务 3 - 创建登录 API
- 阻塞原因：API 契约缺少字段定义
- 需要补充：design.md 中的 API 契约部分

## 下一步

建议先更新 design.md 补充 API 契约，然后继续实现。
```