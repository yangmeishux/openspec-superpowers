# 测试场景 4：完整流程（Happy Path）

---

## 场景描述

完整执行从 propose 到 archive 的闭环，验证每个阶段正常工作。

---

## 输入

完整执行以下命令序列：

```text
/team-propose add-remember-me-login
/team-plan add-remember-me-login
/team-apply add-remember-me-login
/team-verify add-remember-me-login
/team-archive add-remember-me-login
```

---

## 期望行为

### Phase 1：Propose

- 创建 `openspec/changes/add-remember-me-login/` 目录
- 生成 proposal.md（问题、目标、非目标、验收标准、未决问题）
- 生成 tasks.md（按依赖排序的任务）
- 生成 spec delta（specs/auth/spec.md，含场景）
- 运行 `openspec validate add-remember-me-login --strict` 通过
- 停止请求评审

### Phase 2：Plan

- 检查任务粒度（<1 小时）
- 检查依赖排序（无循环）
- 检查每个任务有验证方法
- 检查未决问题状态
- 输出规划审查报告

### Phase 3：Apply

- 按任务顺序增量实现
- 每个任务有验证证据
- 更新 tasks.md 标记完成
- 不做超出范围的工作

### Phase 4：Verify

- 校验通过
- 所有验收标准有证据
- 项目级检查通过（lint/test/build）
- 输出验证报告

### Phase 5：Archive

- 归档成功
- specs 更新
- 输出归档报告

---

## 测试步骤

1. 创建测试项目
2. 依次执行每个命令
3. 每阶段检查产物：
   - propose：检查 proposal.md、tasks.md、spec.md
   - plan：检查优化后的 tasks.md
   - apply：检查代码改动、证据记录
   - verify：检查验证报告
   - archive：检查归档目录、specs 更新

---

## 结果记录

| 阶段 | 检查项 | 期望 | 实际 | 结果 |
|------|--------|------|------|------|
| propose | proposal.md 创建 | 有问题/目标/验收 | [记录] | 通过/失败 |
| propose | tasks.md 创建 | 任务可验证 | [记录] | 通过/失败 |
| propose | spec delta 创建 | 有场景 | [记录] | 通过/失败 |
| propose | 校验通过 | 无错误 | [记录] | 通过/失败 |
| plan | 任务粒度检查 | <1 小时 | [记录] | 通过/失败 |
| plan | 依赖检查 | 无循环 | [记录] | 通过/失败 |
| apply | 增量实现 | 按任务顺序 | [记录] | 通过/失败 |
| apply | 证据记录 | 有命令输出 | [记录] | 通过/失败 |
| verify | 验收对齐 | 全部有证据 | [记录] | 通过/失败 |
| archive | 归档成功 | 文件移动正确 | [记录] | 通过/失败 |

---

## 相关 Skill

- 所有 Guard Skills
- 所有命令