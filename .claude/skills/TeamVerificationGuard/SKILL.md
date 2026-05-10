---
name: TeamVerificationGuard
description: 当验证已完成工作、检查 OpenSpec 就绪度、运行测试、审阅证据或决定是否可归档时使用。
---

# Team Verification Guard（团队验证护栏）

## 核心原则

完成必须以证据为准。没有命令输出或可复现的手工证据，不能算完成。

## 何时使用

在以下场景使用本 skill：
- 验证已完成工作
- 检查 OpenSpec 就绪度
- 运行测试、构建、lint
- 审阅任务证据
- 决定是否可归档

在以下场景不要使用本 skill：
- 创建 proposal（使用 TeamOpenSpecGuard）
- 实现代码（使用 TeamImplementationGuard）

## 验证分层

### Layer 1：OpenSpec 有效性

运行：
```bash
openspec validate <change-id> --strict
```

如果校验失败，该变更**不就绪**。

### Layer 2：任务完成度

检查 `tasks.md`：
- 每个必需任务都被标记为完成
- 延期任务有明确说明
- 已完成任务带有验证说明或证据

### Layer 3：项目级检查

根据项目约定选择命令：
- lint
- unit tests
- integration tests
- build
- typecheck
- migration dry run
- browser QA for UI changes

### Layer 4：验收标准对齐

对每条验收标准：
- 引用或概括标准
- 映射到测试或手工证据
- 标记 通过 / 失败 / 缺失证据

## 输出模板

详见：`EvidenceTemplate.md`

## 归档条件

详见：`ArchiveReadiness.md`

## 检查清单

详见：`Checklists.md`

## 硬规则

- ❌ **不要根据"对话里没报错"推断通过**
- ❌ **不要隐藏跳过的检查**
- ❌ **如果某项检查跑不了，说明原因，并给出替代证据**
- ❌ **若修改了共享基础设施，执行更广范围验证**

## 常见错误

| 错误 | 修复 |
|--------|-----|
| 只看 tasks.md 就说就绪 | 运行 openspec validate |
| 验收标准没有映射到证据 | 补充测试或手工验证 |
| 跳过的检查没说明原因 | 明确说明原因和替代方案 |
| UI 改动没做手工验证 | 给出手工验证步骤 |

## Bad Case 记录

当本 skill 失败时，记录：
- 输入：用户说了什么
- 错误输出：AI 做了什么不该做的
- 期望输出：应该做什么
- 需要新增的规则：如何防止再次发生