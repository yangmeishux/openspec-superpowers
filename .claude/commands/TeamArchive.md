---
name: /team-archive
description: 在验证通过后归档已完成的 OpenSpec 变更。
argument-hint: <change-id>
allowed-tools: Bash(openspec:*) Read Edit
---

# Team Archive（团队归档）

## 目标

归档一个已完成的 OpenSpec 变更，并更新长期 specs。

## 输入

变更 id：$ARGUMENTS

如果 `$ARGUMENTS` 为空：
1. 运行 `openspec list`
2. 请用户选择
3. 当存在多个活跃变更时不要猜

## 工作流

1. **确认变更状态**
   - 运行 `openspec list`
   - 确认 change-id 存在且处于 active 状态

2. **检查任务完成度**
   - 读取 `openspec/changes/<change-id>/tasks.md`
   - 统计未完成任务数量
   - 如果存在未完成任务，在继续之前请求确认

3. **运行校验**
   ```bash
   openspec validate <change-id> --strict
   ```
   - 如果校验失败，该变更不就绪

4. **归档变更**
   ```bash
   openspec archive <change-id> --yes
   ```
   - 将变更从 active 移到 archive
   - 同步 spec deltas 到主 specs

5. **全局校验**
   ```bash
   openspec validate --strict
   ```
   - 确保归档后全局 specs 有效

6. **报告结果**

## 输出格式

```markdown
# 归档完成

- 变更：`<change-id>`
- 归档路径：`openspec/archive/<change-id>/`
- Specs 更新：已同步 / 无更新
- 全局校验：通过 / 失败
- 警告：[如有]

## 归档内容

- proposal.md → archived
- design.md → archived
- tasks.md → archived
- specs/<capability>/spec.md → merged to openspec/specs/<capability>/spec.md

## 后续维护入口

长期规格文件：`openspec/specs/<capability>/spec.md`
变更历史：`openspec/archive/<change-id>/`
```

## 强制停止条件

- **除非 OpenSpec CLI 不可用且用户明确同意**，否则不要手动移动变更目录
- **如果任务未完成**，在归档前必须请求确认
- **如果归档后校验失败**，需要修复或明确报告
- **不要归档不明确的 change id**
- **不要隐藏未完成任务**

## 检查清单

- [ ] 变更存在且处于 active 状态
- [ ] tasks.md 中所有必需任务已完成
- [ ] openspec validate <change-id> --strict 通过
- [ ] openspec archive 命令执行成功
- [ ] openspec validate --strict 全局校验通过
- [ ] specs 已同步到主目录

## 示例

**示例：归档认证实现**
```
用户：/team-archive add-user-auth

AI：
1. openspec list：确认 add-user-auth 存在
2. tasks.md：5/5 完成，0 延期
3. openspec validate add-user-auth --strict：通过
4. openspec archive add-user-auth --yes：成功
5. openspec validate --strict：通过
6. 输出归档报告
```