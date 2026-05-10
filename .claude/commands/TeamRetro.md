---
name: /team-retro
description: 复盘 AI 协作结果，把坏结果回填到 Skill。
argument-hint: <change-id>
allowed-tools: Bash(openspec:*) Read Write Edit
---

# Team Retro（团队复盘）

## 目标

复盘本次 AI 协作，把坏结果回填到 Skill，持续改进团队工作流。

## 输入

变更 id：$ARGUMENTS

如果 `$ARGUMENTS` 为空：
1. 运行 `openspec list --all`（包括已归档）
2. 请用户选择最近完成的变更

## 必选 Skill

使用 `TeamSkillMaintainer` skill。

## 工作流

1. **回顾变更产物**
   - `openspec/archive/<change-id>/proposal.md`
   - `openspec/archive/<change-id>/tasks.md`
   - 归档验证记录

2. **分析协作过程**
   - 哪些阶段顺利
   - 哪些阶段出现问题
   - AI 是否跳步
   - 哪些 Skill 规则被违反

3. **识别 Bad Cases**
   - AI 在没有 Skill 时会跳步的场景
   - Skill 规则不够清晰导致的问题
   - 模板或检查清单缺失导致的问题

4. **记录 Bad Case**
   使用 `TeamSkillMaintainer` skill 的 BadCaseTemplate.md

5. **建议 Skill 更新**
   - 需要新增的规则
   - 需要修改的规则
   - 需要新增的检查清单项
   - 需要补充的示例

6. **建议命令更新**
   - 是否需要新增命令
   - 是否需要修改现有命令
   - 是否需要调整参数

7. **生成复盘报告**

## 输出格式

使用 `TeamSkillMaintainer` skill 的 RetroTemplate.md：

```markdown
# AI 协作复盘：<change-id>

## 协作概览

- 变更：`<change-id>`
- 阶段：[propose → plan → apply → verify → review → archive]
- 完成时间：[日期]
- 参与者：[团队成员]

## What Worked

- [顺利的阶段]
- [AI 正确遵守的规则]
- [有用的 Skill 规则]

## Bad Cases

### Bad Case 1：[简短描述]

- **触发场景**：用户说 [具体输入]
- **AI 错误行为**：[做了什么不该做的]
- **期望行为**：[应该做什么]
- **根因分析**：[为什么 Skill 没能阻止]
- **建议规则调整**：[具体调整建议]

### Bad Case 2：...

## Skill Updates Needed

### TeamOpenSpecGuard
- [需要新增的规则]
- [需要修改的规则]

### TeamImplementationGuard
- [需要新增的规则]
- [需要修改的规则]

### TeamVerificationGuard
- [需要新增的规则]
- [需要修改的规则]

## Command Updates Needed

- `/team-xxx`：[具体调整]
- 参数：[新增/修改参数]

## OpenSpec Template Updates Needed

- [模板文件]：[具体调整]

## 下一步行动

- [ ] [具体行动项 1]
- [ ] [具体行动项 2]
- [ ] [具体行动项 3]
```

## 强制停止条件

- **如果发现严重问题**（如安全漏洞被跳过），必须立即修复相关 Skill
- **如果复盘发现系统性问题**，建议暂停使用相关命令直到 Skill 更新

## 示例

**示例：复盘认证实现**
```
用户：/team-retro add-user-auth

AI 分析：
1. propose 阶段：顺利，未决问题正确识别
2. apply 阶段：
   - Bad Case：用户说"不用测了"，AI 被说服跳过测试
   - 原因：TeamImplementationGuard 缺少"用户催促跳流程"的明确规则
3. verify 阠段：顺利

建议：
- TeamImplementationGuard 新增规则：如果用户要求跳过验证，不得宣称完成
- 补充 Bad Case 示例到 Examples.md
```