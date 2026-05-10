---
name: TeamApply
description: 当实现已批准的 OpenSpec 变更、按 tasks 推进、更新任务状态或继续未完成实现时使用。
argument-hint: <change-id>
---

# Team Apply（团队实现）

## 目标

以增量方式实现一个已批准的 OpenSpec 变更，按任务推进，提供测试与证据。

## 输入

变更 id：$ARGUMENTS

如果 `$ARGUMENTS` 为空：
1. 运行 `openspec list`
2. 请用户选择
3. 当存在多个活跃变更时不要猜

## 必要背景

使用团队的 implementation guard。修改行为时遵循 TDD。失败时做根因调试。完成前必须验证。

## 工作流

1. **读取 OpenSpec 上下文**
   - `openspec/changes/<change-id>/proposal.md`
   - 若存在则读取 `openspec/changes/<change-id>/design.md`
   - `openspec/changes/<change-id>/tasks.md`
   - 所有相关 spec delta 文件

2. **构建任务列表**
   - 找出仍为 `- [ ]` 的未完成任务
   - 除非依赖要求调整，否则保持任务顺序
   - **一次只做一个任务**

3. **对每个任务**
   - 重述任务及其验证方法
   - 只读取相关代码
   - 当行为变化时优先补测试
   - 实现"最小可通过变更"
   - 运行针对性验证
   - 只有在验证通过后才更新 `tasks.md`

4. **在以下情况下停止**
   - 所有任务完成
   - 需求不清晰
   - 实现与设计相矛盾
   - 验证失败且根因尚不明确

## 不可协商条款

- ❌ 不要实现 `tasks.md` 中未体现的工作
- ❌ 不要因为"顺手"就扩大范围
- ❌ 验证未通过，不得标记任务完成
- ❌ 不要通过弱化断言来"修复测试"
- ❌ 不要修改无关文件
- ❌ 不要靠猜修 bug，先查根因

## 示例

详见：`Examples.md`

## 完成输出

返回：
- change id
- 本次会话完成的任务
- 运行过的验证命令
- 剩余任务
- 阻塞项（如有）

没有命令输出或可复现的手工证据，不得宣称完成。