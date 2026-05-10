---
name: /team-verify
id: team-verify
category: Team AI Workflow
description: 按 OpenSpec 与团队质量闸门验证实现结果。
---

<!-- TEAM-AI:START -->
**目的**
验证一个 OpenSpec 变更是否已实现，并且是否可进入评审或归档阶段。

**输入**
change id。若缺失或不明确，运行 `openspec list` 并请用户选择。

**必选 Skill**
使用 `team-verification-guard`。

**步骤**
1. 读取 proposal.md、tasks.md、design.md 与 spec deltas
2. 确认 tasks.md 中每个任务都已完成，或已被显式延期
3. 运行 `openspec validate <id> --strict`
4. 运行项目验证命令：
   - lint
   - tests
   - build
   - 任意领域相关检查
5. 将验收标准与证据逐条对齐
6. 报告：
   - 通过的检查
   - 失败的检查
   - 缺失的证据
   - 是否可归档

**强制停止条件**
- 任何必需任务未完成，不得宣称就绪
- OpenSpec 校验失败，不得宣称就绪
- 未运行测试且未给出理由，不得宣称就绪
- 不要根据"对话里没报错"推断通过
- 不要隐藏跳过的检查
<!-- TEAM-AI:END -->