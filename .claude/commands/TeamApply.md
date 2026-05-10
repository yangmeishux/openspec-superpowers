---
name: /team-apply
description: 增量实现一个已批准的 OpenSpec 变更。
argument-hint: <change-id>
allowed-tools: Bash(openspec:*) Bash(npm:*) Bash(pnpm:*) Bash(bun:*) Bash(git:*) Bash(make:*) Bashpytest:*) Bash(go:*) Read Write Edit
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

## 必选 Skills

- 使用 `TeamImplementationGuard` skill
- 对功能/修复类工作遵守 TDD 纪律
- 如出现错误，使用系统化调试
- 在宣称完成前执行"完成前验证"

## 工作流

1. **读取 OpenSpec 上下文**
   - `openspec/changes/<change-id>/proposal.md`
   - `openspec/changes/<change-id>/design.md`（如存在）
   - `openspec/changes/<change-id>/tasks.md`
   - 所有相关 spec delta 文件

2. **构建任务列表**
   - 找出仍为 `- [ ]` 的未完成任务
   - 保持任务顺序（除非依赖要求调整）
   - **一次只做一个任务**

3. **对每个任务**
   - 重述任务及其验证方法
   - 只读取相关代码
   - **当行为变化时优先补测试**
   - 实现"最小可通过变更"
   - 运行针对性验证
   - **只有在验证通过后才更新 `tasks.md`**

4. **遇到问题时**
   - 如果测试失败，先定位根因再改代码
   - 如果需求不清晰，停止并建议更新 OpenSpec
   - 如果实现与设计相矛盾，停止并更新 design.md

5. **完成任务后**
   - 报告完成的任务
   - 报告运行的验证命令
   - 报告剩余任务
   - 报告阻塞项（如有）

## 强制停止条件

- **如果任务依赖尚未解决的 Open Question**，停止
- **如果实现暴露出设计问题**，停止并建议先更新 OpenSpec 产物
- **如果测试失败**，先定位根因再改代码
- **没有证据不得标记任务完成**
- **不要实现 `tasks.md` 中未体现的工作**
- **不要因为"顺手"就扩大范围**

## 输出格式

```markdown
# 实现进度：<change-id>

## 已完成任务

- [x] 任务 1
  - 验证：`pytest tests/auth/test_login.py -v`
  - 结果：5 passed

- [x] 任务 2
  - 验证：`npm run build`
  - 结果：success

## 当前任务（如有）

正在处理：任务 3
- 描述：
- 验证方法：
- 状态：[进行中/阻塞/完成]

## 剩余任务

- [ ] 任务 4
- [ ] 任务 5

## 阻塞项（如有）

- [阻塞原因]

## 下一步

[继续任务/解决阻塞/进入验证]
```

## TDD 指引

以下场景尽量 test-first：
- 新增行为
- 修复 bug
- 修改校验逻辑
- 修改数据转换
- 修改权限或安全行为

如果 test-first 不现实，说明原因，并在编辑前给出等价验证路径。

## 示例

**示例：增量实现**
```
用户：/team-apply add-user-auth

AI：
1. 读取 tasks.md，发现 5 个未完成任务
2. 选择第一个任务：增加用户模型
3. 先写测试：tests/models/test_user.py
4. 实现 models/user.py
5. 运行 pytest，通过
6. 更新 tasks.md：标记任务 1 完成
7. 继续任务 2...
```