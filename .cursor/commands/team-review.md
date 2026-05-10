---
name: /team-review
id: team-review
category: Team AI Workflow
description: 合并前代码审查。
---

<!-- TEAM-AI:START -->
**目的**
在合并前对代码变更进行审查，检查需求对齐、安全风险、测试覆盖、无关 diff、回归风险。

**输入**
change id。若缺失或不明确，运行 `openspec list` 并请用户选择。

**必选 Skill**
使用 `team-review-guard`。

**步骤**
1. 获取变更范围：`git diff origin/main...HEAD`
2. 读取 proposal.md、tasks.md、spec deltas
3. 需求对齐检查：
   - 每个改动是否关联到 OpenSpec 需求
   - 是否有超出范围的改动
   - 是否有遗漏的验收标准
4. 安全风险检查：
   - 认证/授权相关改动
   - 用户输入处理
   - 数据库查询
   - 外部 API 调用
5. 测试覆盖检查：
   - 新功能是否有测试
   - Bug 修复是否有回归测试
6. 代码质量检查：
   - 函数是否过大
   - 是否有深层嵌套
   - 是否有硬编码值
7. 回归风险检查：
   - 是否修改了共享代码
   - 是否有破坏性改动
8. 生成审查报告

**强制停止条件**
- 如果发现 CRITICAL 安全问题，停止并要求修复
- 如果改动超出 OpenSpec 范围，停止并询问
- 如果关键功能缺少测试，停止并要求补充

**结论标准**
- **批准**：无 CRITICAL 或 HIGH 问题
- **警告**：有 HIGH 问题（合并需谨慎）
- **阻止**：有 CRITICAL 问题
<!-- TEAM-AI:END -->