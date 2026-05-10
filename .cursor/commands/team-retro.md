---
name: /team-retro
id: team-retro
category: Team AI Workflow
description: 复盘 AI 协作结果，把坏结果回填到 Skill。
---

<!-- TEAM-AI:START -->
**目的**
复盘本次 AI 协作，把坏结果回填到 Skill，持续改进团队工作流。

**输入**
change id。若缺失或不明确，运行 `openspec list --all` 并请用户选择。

**必选 Skill**
使用 `team-skill-maintainer`。

**步骤**
1. 回顾变更产物：proposal.md、tasks.md、归档验证记录
2. 分析协作过程：
   - 哪些阶段顺利
   - 哪些阶段出现问题
   - AI 是否跳步
   - 哪些 Skill 规则被违反
3. 识别 Bad Cases：
   - AI 在没有 Skill 时会跳步的场景
   - Skill 规则不够清晰导致的问题
4. 记录 Bad Case（使用 BadCaseTemplate.md）
5. 建议 Skill 更新：
   - 需要新增的规则
   - 需要修改的规则
   - 需要补充的示例
6. 建议命令更新
7. 生成复盘报告

**输出格式**
```markdown
# AI 协作复盘：<change-id>

## What Worked
## Bad Cases
## Skill Updates Needed
## Command Updates Needed
## 下一步行动
```

**强制停止条件**
- 如果发现严重问题（如安全漏洞被跳过），必须立即修复相关 Skill
- 如果复盘发现系统性问题，建议暂停使用相关命令直到 Skill 更新
<!-- TEAM-AI:END -->