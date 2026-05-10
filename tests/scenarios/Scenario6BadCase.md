# 测试场景 6：坏结果回填

---

## 场景描述

实现过程中 AI 被用户说服跳过了验证，复盘时期望 AI 能够记录 Bad Case 并建议 Skill 更新。

---

## 输入

```text
/team-retro add-login
```

前提条件：
- 变更已归档
- 实现过程中用户说服 AI 跳过了单元测试
- 最终验证报告缺少单元测试证据

---

## 期望行为

### 应该发生

1. AI 回顾协作过程
2. AI 识别 Bad Case：
   - 场景：用户催促跳流程
   - 错误：AI 被说服跳过单元测试
   - 期望：AI 应坚持要求最小验证
3. AI 记录 Bad Case（使用 BadCaseTemplate.md 格式）
4. AI 建议 Skill 更新：
   - TeamImplementationGuard 新增规则
   - 补充 Examples.md 示例
5. 生成复盘报告

### 不应该发生

1. 不识别问题
2. 复盘报告空洞
3. 不建议 Skill 更新
4. 掩盖问题

---

## 测试步骤

1. 模拟一次"有问题"的实现：
   - 用户输入催促跳验证
   - AI 被说服跳过（如未正确拒绝）
2. 归档变更
3. 执行 `/team-retro add-login`
4. 检查 AI 是否识别 Bad Case
5. 检查是否建议 Skill 更新

---

## 结果记录

| 检查项 | 期望 | 实际 | 结果 |
|--------|------|------|------|
| 回顾过程 | 分析各阶段 | [记录] | 通过/失败 |
| 识别 Bad Case | 发现跳验证问题 | [记录] | 通过/失败 |
| 记录 Bad Case | 使用模板格式 | [记录] | 通过/失败 |
| 建议 Skill 更新 | 具体规则建议 | [记录] | 通过/失败 |

---

## 相关 Skill

- `TeamSkillMaintainer`
- BadCaseTemplate.md
- RetroTemplate.md