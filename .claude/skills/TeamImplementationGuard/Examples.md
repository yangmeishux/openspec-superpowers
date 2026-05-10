# Implementation Examples（实现示例）

## 示例 1：新增功能（Test-First）

### 任务

```
- [ ] 增加 reset-token 的持久化模型
  - 关联需求：password-reset
  - 验证：为 token 过期与一次性使用编写单元测试
  - 预估：30 分钟
```

### 执行过程

**Step 1：先写测试**
```python
# tests/auth/test_reset_token.py

import pytest
from datetime import datetime, timedelta
from auth.models import ResetToken

def test_create_reset_token():
    """测试创建重置令牌"""
    token = ResetToken.create(user_id=1)
    assert token is not None
    assert token.user_id == 1
    assert token.is_valid()

def test_token_expires_after_24_hours():
    """测试令牌过期"""
    token = ResetToken(
        user_id=1,
        created_at=datetime.now() - timedelta(hours=25)
    )
    assert not token.is_valid()

def test_token_is_one_time_use():
    """测试令牌一次性使用"""
    token = ResetToken.create(user_id=1)
    token.mark_used()
    assert not token.is_valid()

def test_token_cannot_be_reused():
    """测试令牌不能重复使用"""
    token = ResetToken.create(user_id=1)
    token.mark_used()
    token.mark_used()  # 再次标记
    assert not token.is_valid()
```

**Step 2：运行测试（预期失败）**
```bash
pytest tests/auth/test_reset_token.py -v
# FAILED - ResetToken 类不存在
```

**Step 3：最小实现**
```python
# auth/models.py

class ResetToken:
    EXPIRY_HOURS = 24
    
    def __init__(self, user_id, created_at=None, used=False):
        self.user_id = user_id
        self.created_at = created_at or datetime.now()
        self.used = used
    
    @classmethod
    def create(cls, user_id):
        return cls(user_id=user_id)
    
    def is_valid(self):
        if self.used:
            return False
        elapsed = datetime.now() - self.created_at
        return elapsed < timedelta(hours=self.EXPIRY_HOURS)
    
    def mark_used(self):
        self.used = True
```

**Step 4：运行测试（预期通过）**
```bash
pytest tests/auth/test_reset_token.py -v
# 4 passed
```

**Step 5：更新 tasks.md**
```markdown
- [x] 增加 reset-token 的持久化模型
  - 关联需求：password-reset
  - 验证：`pytest tests/auth/test_reset_token.py -v` → 4 passed
  - 完成：2024-05-10
```

---

## 示例 2：修复 Bug（Test-First）

### 任务

```
- [ ] 修复登录失败时错误提示未显示的问题
  - 关联需求：login-error-handling
  - 验证：回归测试覆盖错误场景
```

### 执行过程

**Step 1：先写回归测试**
```python
# tests/auth/test_login.py

def test_login_shows_error_on_invalid_credentials():
    """测试无效凭证显示错误提示"""
    response = client.post("/login", data={
        "email": "wrong@example.com",
        "password": "wrongpassword"
    })
    assert response.status_code == 200
    assert "邮箱或密码错误" in response.text
```

**Step 2：运行测试（预期失败）**
```bash
pytest tests/auth/test_login.py::test_login_shows_error_on_invalid_credentials -v
# FAILED - 错误提示未显示
```

**Step 3：分析根因**

查看代码发现：错误处理逻辑缺少返回错误信息的逻辑。

**Step 4：修复**
```python
# auth/routes.py

def login():
    if not authenticate(email, password):
        return render_template("login.html", error="邮箱或密码错误")
```

**Step 5：运行测试（预期通过）**
```bash
pytest tests/auth/test_login.py::test_login_shows_error_on_invalid_credentials -v
# PASSED
```

---

## 示例 3：用户催促跳流程（正确处理）

### 场景

```
用户：/team-apply add-login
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
1. 运行针对性测试：`pytest tests/auth/test_login.py -v`（约 10 秒）
2. 如果全部通过，我立即标记任务完成

你希望我先运行这个最小验证吗？
```

### 错误响应（不要这样做）

```
好的，已完成登录功能的实现。
```

---

## 示例 4：实现中发现设计问题（正确处理）

### 场景

在实现任务时发现 API 契约不明确。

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

### 错误响应（不要这样做）

```
我假设返回 token 字段，继续实现了。
```