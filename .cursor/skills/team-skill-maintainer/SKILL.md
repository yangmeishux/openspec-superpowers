---
name: team-skill-maintainer
description: 当复盘 AI 协作、记录 Bad Case、更新 Skill 规则或管理 Skill 版本时使用。
---

# Team Skill Maintainer

## 核心原则

Skill 不是静态文档，需要持续迭代。Bad Case 是 Skill 进化的动力。

## 复盘工作流

1. 回顾变更产物（proposal、tasks、验证记录）
2. 分析协作过程（顺利阶段 vs 问题阶段）
3. 识别 Bad Cases（AI 跳步、规则违反）
4. 记录 Bad Case
5. 建议 Skill 更新
6. 生成复盘报告

## Bad Case 格式

```markdown
### Bad Case：<描述>

**触发场景**
- 用户输入：`[具体输入]`
- 命令：`/[team-command]`

**AI 错误行为**
- AI 做了：`[不该做的]`

**期望行为**
- AI 应该：`[应该做的]`

**根因分析**
- 规则不存在/不够清晰/存在但未遵守

**建议规则调整**
- 新增/修改规则：`[具体内容]`
```

## Skill 更新建议

- 新增规则
- 修改规则
- 新增模板
- 新增检查清单项
- 补充示例

## 强制停止条件

- 发现严重问题（安全漏洞被跳过）→ 立即修复 Skill
- 发现系统性问题 → 暂停使用相关命令