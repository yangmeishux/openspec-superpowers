---
name: TeamSkillMaintainer
description: 当复盘 AI 协作、记录 Bad Case、更新 Skill 规则或管理 Skill 版本时使用。
---

# Team Skill Maintainer（团队 Skill 维护）

## 核心原则

Skill 不是静态文档，需要持续迭代。Bad Case 是 Skill 进化的动力。

## 何时使用

在以下场景使用本 skill：
- 复盘 AI 协作结果
- 记录 Bad Case
- 更新 Skill 规则
- 管理 Skill 版本

在以下场景不要使用本 skill：
- 实现代码（使用 TeamImplementationGuard）
- 验证实现结果（使用 TeamVerificationGuard）

## 复盘工作流

1. **回顾变更产物**
   - proposal.md
   - tasks.md
   - 验证记录
   - 归档结果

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
   使用：`BadCaseTemplate.md`

5. **建议 Skill 更新**

6. **生成复盘报告**
   使用：`RetroTemplate.md`

## Bad Case 处理

### 识别 Bad Case

Bad Case 的特征：
- AI 被用户说服跳过必要步骤
- AI 做了不该做的事
- AI 没做应该做的事
- Skill 规则存在但 AI 未遵守

### 记录格式

详见：`BadCaseTemplate.md`

### 回填流程

1. 记录 Bad Case
2. 分析根因（规则不够清晰？缺少规则？）
3. 提出规则调整建议
4. 更新相关 Skill
5. 测试新规则是否阻止类似问题

## 模板

- `BadCaseTemplate.md`：Bad Case 记录模板
- `RetroTemplate.md`：复盘报告模板

## Skill 更新建议格式

```markdown
## Skill Updates Needed

### TeamImplementationGuard

**新增规则**：
- 如果用户要求跳过验证，不得宣称完成，需说明需要验证证据

**修改规则**：
- 将"不要靠猜修 bug"改为"不要靠猜修 bug，先查根因并记录排查过程"

**新增检查清单项**：
- [ ] 用户催促跳流程场景已正确处理

### TeamVerificationGuard

**新增规则**：
- UI 改动必须有手工验证步骤

**新增模板**：
- HandVerificationTemplate.md：手工验证记录模板
```

## 强制停止条件

- **如果发现严重问题**（如安全漏洞被跳过），必须立即修复相关 Skill
- **如果复盘发现系统性问题**，建议暂停使用相关命令直到 Skill 更新

## 常见问题

| 问题 | 修复建议 |
|------|----------|
| Bad Case 没记录 | 建立复盘机制，每个变更结束后做 retro |
| Skill 规则太泛 | 具体化规则，补充示例 |
| Skill 规则太长 | 拆分到多个 context 文件 |
| 模板缺失 | 补充模板文件 |