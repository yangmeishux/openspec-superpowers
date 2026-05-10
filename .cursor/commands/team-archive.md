---
name: /team-archive
id: team-archive
category: Team AI Workflow
description: 在验证通过后归档已完成的 OpenSpec 变更。
---

<!-- TEAM-AI:START -->
**目的**
归档一个已完成的 OpenSpec 变更，并更新长期 specs。

**输入**
change id。若缺失或不明确，运行 `openspec list` 并请用户选择。

**步骤**
1. 确定 change id
2. 读取 `tasks.md`，确保所有必需任务都已完成
3. 如果缺少近期验证证据，则先执行 `/team-verify <change-id>` 的验证逻辑
4. 运行：
   ```bash
   openspec validate <change-id> --strict
   ```
5. 运行：
   ```bash
   openspec archive <change-id> --yes
   ```
6. 运行：
   ```bash
   openspec validate --strict
   ```
7. 报告：
   - 归档后的路径
   - specs 是否已更新
   - 校验结果
   - 警告信息

**强制停止条件**
- 若任务未完成，在归档前必须请求确认
- 若归档后校验失败，需要修复或明确报告
- 不要手动删除 OpenSpec 历史
- 不要归档不明确的 change id

**检查清单**
- [ ] 变更存在且处于 active 状态
- [ ] tasks.md 中所有必需任务已完成
- [ ] openspec validate <change-id> --strict 通过
- [ ] openspec archive 命令执行成功
- [ ] openspec validate --strict 全局校验通过
<!-- TEAM-AI:END -->