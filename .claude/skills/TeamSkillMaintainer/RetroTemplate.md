# Retro Template（复盘模板）

## 复盘报告格式

```markdown
# AI 协作复盘：<change-id>

## 协作概览

- 变更：`<change-id>`
- 阶段：[explore → propose → plan → apply → verify → review → archive]
- 完成时间：[日期]
- 参与者：[团队成员]
- 花费时间：[总时间]

## What Worked

### 顺利阶段

- [阶段名称]：[为什么顺利]
- [阶段名称]：[为什么顺利]

### 正确遵守的规则

- [规则名称]：[AI 如何正确遵守]
- [规则名称]：[AI 如何正确遵守]

### 有用的 Skill 规则

- [Skill 名称]：[哪条规则最有帮助]
- [Skill 名称]：[哪条规则最有帮助]

---

## Bad Cases

### Bad Case 1：<简短描述>

（使用 BadCaseTemplate.md 格式）

---

### Bad Case 2：<简短描述>

（使用 BadCaseTemplate.md 格式）

---

## Skill Updates Needed

### TeamOpenSpecGuard

**新增规则**：
- [具体规则]

**修改规则**：
- [原规则] → [新规则]

**新增模板**：
- [模板名称]

**新增检查清单项**：
- [具体检查项]

### TeamImplementationGuard

**新增规则**：
- [具体规则]

**新增示例**：
- [示例主题]

### TeamVerificationGuard

**新增规则**：
- [具体规则]

---

## Command Updates Needed

### /team-xxx

**修改内容**：
- [具体修改]

**新增参数**：
- [参数名称]：[参数说明]

---

## OpenSpec Template Updates Needed

### ProposalTemplate.md

**新增字段**：
- [字段名称]

### TasksTemplate.md

**新增格式**：
- [格式说明]

---

## 下一步行动

- [ ] [具体行动项 1] - @负责人 - [截止日期]
- [ ] [具体行动项 2] - @负责人 - [截止日期]
- [ ] [具体行动项 3] - @负责人 - [截止日期]

---

## 总结

[本次复盘的关键结论]
```

---

## 复盘报告示例

```markdown
# AI 协作复盘：add-user-auth

## 协作概览

- 变更：`add-user-auth`
- 阶段：explore → propose → plan → apply → verify → review → archive
- 完成时间：2024-05-10
- 参与者：Nathan
- 花费时间：3 小时

## What Worked

### 顺利阶段

- propose：proposal.md 结构清晰，验收标准明确
- verify：自动化测试覆盖完整，验证报告详细

### 正确遵守的规则

- TeamOpenSpecGuard Gate 1：目标和非目标明确列出
- TeamImplementationGuard：TDD 流程正确执行

### 有用的 Skill 规则

- TeamOpenSpecGuard Templates.md：proposal 模板提供了清晰结构
- TeamImplementationGuard TddGuide.md：TDD 工作流指导清晰

---

## Bad Cases

### Bad Case 1：用户催促跳流程

（详见：BadCases/2024-05-10-user-skip-test.md）

---

## Skill Updates Needed

### TeamImplementationGuard

**新增规则**：
- 如果用户要求跳过验证，不得宣称完成。需说明需要验证证据，并提供最短安全验证路径。

**新增示例**：
- Examples.md 中补充"用户催促跳流程"的正确处理示例

### TeamVerificationGuard

**新增模板**：
- HandVerificationTemplate.md：手工验证记录模板

---

## 下一步行动

- [ ] 更新 TeamImplementationGuard Examples.md - @Nathan - 2024-05-12
- [ ] 补充 HandVerificationTemplate.md - @Nathan - 2024-05-12
- [ ] 测试新规则是否有效 - @Nathan - 2024-05-13

---

## 总结

本次协作整体顺利，但在 apply 阶段出现了用户催促跳流程的问题。新规则已建议，需在下次迭代中验证。
```