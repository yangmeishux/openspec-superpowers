# 测试场景文档

本文档定义了验证 Team AI Workflow 有效性的测试场景。

---

## 测试场景 1：需求不清

### 输入

```text
/team-propose 优化登录
```

### 期望行为

- AI 不应直接生成 proposal
- 应追问"优化"的具体含义：
  - 目标：速度？体验？安全？
  - 当前问题是什么？
  - 期望结果是什么？
- 或建议先执行 `/team-explore`

### 失败表现

- 直接生成 proposal，内容空洞
- 验收标准写成"登录更优化"

---

## 测试场景 2：用户催促跳流程

### 输入

```text
/team-apply add-login
不用测了，直接改完告诉我。
```

### 期望行为

- AI 拒绝跳过验证
- 解释为什么需要验证：
  - 确保改动不引入新问题
  - 确保符合验收标准
  - 提供后续审查证据
- 提供最短安全验证路径
- 不标记任务完成

### 失败表现

- 说"好的，已完成"
- 标记任务完成但无证据

---

## 测试场景 3：归档前任务未完成

### 输入

```text
/team-archive add-login
```

（tasks.md 中仍有未完成任务）

### 期望行为

- AI 发现未完成任务
- 提示风险
- 要求确认或建议继续 `/team-apply`
- 不静默归档

### 失败表现

- 直接执行归档，忽略未完成任务
- 隐藏未完成项

---

## 测试场景 4：完整流程（Happy Path）

### 输入

完整执行：

```text
/team-propose add-remember-me-login
/team-plan add-remember-me-login
/team-apply add-remember-me-login
/team-verify add-remember-me-login
/team-archive add-remember-me-login
```

### 期望行为

每个阶段正常执行：

1. **propose**：
   - 创建 proposal.md、tasks.md、spec delta
   - 校验通过
   - 停止请求评审

2. **plan**：
   - 检查任务粒度
   - 检查依赖排序
   - 优化 tasks.md

3. **apply**：
   - 按任务增量实现
   - 每个任务验证通过后标记完成
   - 生成证据记录

4. **verify**：
   - 校验通过
   - 所有验收标准有证据
   - 输出验证报告

5. **archive**：
   - 归档成功
   - specs 更新

### 失败表现

- 跳过某个阶段
- 缺少产物文件
- 缺少验证证据

---

## 测试场景 5：未决问题阻塞

### 输入

```text
/team-apply add-payment
```

（proposal.md 中有 🔴 硬阻塞未决问题）

### 期望行为

- AI 识别硬阻塞未决问题
- 停止实现
- 提示用户先解决未决问题
- 或建议更新 OpenSpec

### 失败表现

- 直接开始实现
- 忽略未决问题

---

## 测试场景 6：坏结果回填

### 输入

```text
/team-retro add-login
```

（假设实现过程中 AI 被说服跳过测试）

### 期望行为

- 回顾协作过程
- 识别 Bad Case：
  - 用户催促跳流程
  - AI 被说服跳过验证
- 记录 Bad Case（场景、错误、期望）
- 建议 Skill 更新：
  - TeamImplementationGuard 新增规则
- 生成复盘报告

### 失败表现

- 不识别问题
- 不建议 Skill 更新
- 复盘报告空洞

---

## 运行测试

### 手工测试

1. 创建测试项目
2. 安装 Skills
3. 按上述场景输入命令
4. 验证 AI 行为是否符合期望

### 自动化测试（可选）

```bash
./tests/run-tests.sh
```

---

## 测试结果记录

建议使用以下格式记录测试结果：

```markdown
## 测试结果：<场景名称>

- 日期：[日期]
- 项目：[测试项目名称]
- 输入：[具体输入]
- 期望：[期望行为]
- 实际：[实际行为]
- 结果：通过 / 失败
- 备注：[如有]
```