# TDD Guide（TDD 指南）

## 核心原则

测试驱动开发：先写测试，再写实现，最后重构。

## 适用场景

以下场景**尽量 test-first**：
- ✅ 新增行为
- ✅ 修复 bug
- ✅ 修改校验逻辑
- ✅ 修改数据转换
- ✅ 修改权限或安全行为

以下场景**可以在实现后补测试**：
- 📝 纯文档变更
- 📝 配置文件修改
- 📝 UI 样式调整（需手工验证）

## TDD 工作流

### Step 1：RED（写失败测试）

```python
# 示例：新增密码重置功能
def test_reset_token_expires_after_24_hours():
    token = create_reset_token(created_at=datetime.now() - timedelta(hours=25))
    assert not token.is_valid()  # 应该过期
```

运行测试：`pytest tests/auth/test_reset_token.py -v`
结果：❌ FAILED（因为 `create_reset_token` 还不存在）

### Step 2：GREEN（最小实现）

```python
# 最小实现：让测试通过
class ResetToken:
    def __init__(self, created_at):
        self.created_at = created_at
    
    def is_valid(self):
        return (datetime.now() - self.created_at) < timedelta(hours=24)
```

运行测试：`pytest tests/auth/test_reset_token.py -v`
结果：✅ PASSED

### Step 3：REFACTOR（优化）

- 提取常量：`TOKEN_EXPIRY_HOURS = 24`
- 添加类型注解
- 补充更多测试场景

## 测试类型

### Unit Tests

测试单个函数或类：
```python
def test_password_hash():
    hashed = hash_password("secret")
    assert verify_password("secret", hashed)
    assert not verify_password("wrong", hashed)
```

### Integration Tests

测试多个组件协作：
```python
def test_user_registration_flow():
    response = client.post("/register", data={"email": "test@example.com"})
    assert response.status_code == 200
    assert User.query.filter_by(email="test@example.com").first()
```

### Edge Cases

测试边界情况：
```python
def test_empty_email():
    response = client.post("/register", data={"email": ""})
    assert response.status_code == 400

def test_duplicate_email():
    # 注册两次相同邮箱
    ...
```

## 测试命名

- ✅ `test_reset_token_expires_after_24_hours` - 清晰描述场景
- ❌ `test_token` - 不清楚测试什么

## 测试覆盖要求

- **新增功能**：必须有测试
- **Bug 修复**：必须有回归测试
- **覆盖率**：建议 >= 80%

## 如果 Test-First 不现实

说明原因，并在编辑前给出等价验证路径：

```markdown
## 理由

本任务涉及 UI 组件调整，无法编写自动化测试。

## 替代验证路径

1. 运行 `npm run dev` 启动开发服务器
2. 打开 `http://localhost:3000/login`
3. 手工验证：
   - 登录按钮样式正确
   - 悬停效果正常
   - 点击响应正常
```

## 常见陷阱

| 陷阱 | 避免方法 |
|------|----------|
| 测试只覆盖正向情况 | 补充负向测试（错误输入） |
| 测试依赖外部服务 | 使用 mock 或本地 fixture |
| 测试太慢 | 只测必要逻辑，不测框架 |
| 断言太弱 | 使用具体值，不用 `assert result` |