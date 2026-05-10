---
name: /team-plan
id: team-plan
category: Team AI Workflow
description: 审查并强化任务拆解。
---

<!-- TEAM-AI:START -->
**目的**
在实现前审查任务拆分，确保任务足够小、按依赖排序、每步有验证方法。

**输入**
change id。若缺失或不明确，运行 `openspec list` 并请用户选择。

**必选 Skill**
使用 `team-planning-guard`。

**步骤**
1. 读取 proposal.md、design.md、tasks.md、spec deltas
2. 检查任务质量：
   - 每个任务是否足够小（<1 小时）
   - 每个任务是否关联需求
   - 每个任务是否有验证方法
   - 任务是否按依赖排序
3. 检查未决问题：所有阻塞项是否已关闭
4. 优化任务拆分：如过大建议拆分，如顺序问题建议调整
5. 更新 tasks.md

**强制停止条件**
- 如果存在未关闭的阻塞项，停止并提示用户先解决
- 如果任务拆分无法优化（需求不清），建议回到 `/team-propose`
- 如果依赖关系复杂无法梳理，建议补充 `design.md`

**检查清单**
- [ ] 每个任务可在一小时内完成
- [ ] 每个任务有明确的验证命令或场景
- [ ] 任务按依赖顺序排列
- [ ] 所有阻塞型未决问题已关闭
- [ ] 每个任务关联到具体需求
<!-- TEAM-AI:END -->