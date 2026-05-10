---
name: /team-apply
id: team-apply
category: Team AI Workflow
description: 增量实现一个已批准的 OpenSpec 变更。
---

<!-- TEAM-AI:START -->
**目的**
以增量方式实现一个已批准的 OpenSpec 变更，按任务推进，提供测试与证据。

**输入**
change id。若缺失或不明确，运行 `openspec list` 并请用户选择。

**必选 Skills**
- 使用 `team-implementation-guard`
- 对功能/修复类工作遵守 TDD 纪律
- 如出现错误，使用系统化调试
- 在宣称完成前执行"完成前验证"

**步骤**
1. 确定 change id
2. 读取：
   - `proposal.md`
   - `design.md`（若存在）
   - `tasks.md`
   - related spec deltas
3. 从未完成任务生成 TODO 列表
4. 一次只做一个任务
5. 对行为变更，尽可能先写/更新测试再实现
6. 只做当前任务所需的最小代码改动
7. 运行任务对应的验证
8. 只有在验证通过后才把任务标记为完成
9. 继续直到所有任务完成，或出现阻塞项

**强制停止条件**
- 如果任务依赖尚未解决的 Open Question，停止
- 如果实现暴露出设计问题，停止并建议先更新 OpenSpec 产物
- 如果测试失败，先定位根因再改代码
- 没有证据不得标记任务完成
- 不做 tasks.md 中未体现的工作
- 不因为"顺手"就扩大范围
<!-- TEAM-AI:END -->