---
name: team-verification-guard
description: 当验证已完成工作、检查 OpenSpec 就绪度、运行测试、审阅证据或决定是否可归档时使用。
---

# Team Verification Guard

## 核心原则

完成必须以证据为准。没有命令输出或可复现的手工证据，不能算完成。

## 验证分层

### Layer 1：OpenSpec 有效性

```bash
openspec validate <change-id> --strict
```

如果校验失败，该变更不就绪。

### Layer 2：任务完成度

检查 `tasks.md`：
- 每个必需任务都已完成
- 延期任务有明确说明
- 已完成任务带有验证说明

### Layer 3：项目级检查

根据项目约定运行：
- lint
- tests
- build
- typecheck

### Layer 4：验收标准对齐

对每条验收标准：
- 映射到测试或手工证据
- 标记 通过/失败/缺失证据

## 硬规则

- ❌ 不要根据"对话里没报错"推断通过
- ❌ 不要隐藏跳过的检查
- ❌ 如果某项检查跑不了，说明原因和替代方案
- ❌ 若修改了共享基础设施，执行更广范围验证

## 归档条件

- OpenSpec 校验通过
- 所有必需任务完成
- 验收标准全部有证据
- 项目级检查通过
- 无硬阻塞未决问题