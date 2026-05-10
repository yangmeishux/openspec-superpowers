# 安装说明

---

## 方式 1：项目级安装

将文件复制到特定项目目录。

### Claude Code 用户

```bash
# 进入你的项目目录
cd <your-project>

# 复制命令和 Skills
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.claude .

# 复制 OpenSpec 模板
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/openspec .

# 初始化 OpenSpec（如需要）
openspec init
```

### Cursor 用户

```bash
# 进入你的项目目录
cd <your-project>

# 复制命令和 Skills
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.cursor .

# 复制 OpenSpec 模板
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/openspec .

# 初始化 OpenSpec（如需要）
openspec init
```

---

## 方式 2：全局安装

将 Skills 安装到用户级目录，所有项目共享。

### Claude Code 用户

```bash
# 复制 Skills 到全局目录
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.claude/skills/* ~/.claude/skills/

# 复制命令到全局目录（可选）
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.claude/commands ~/.claude/commands/
```

### Cursor 用户

```bash
# Cursor 不支持全局 Skills，需项目级安装
```

---

## 方式 3：选择性安装

只安装需要的组件。

### 只安装核心命令

```bash
# 4 个核心命令（最小闭环）
cp /Users/nathan/Documents/code-file/openspec-superpowers/.claude/commands/TeamPropose.md <your-project>/.claude/commands/
cp /Users/nathan/Documents/code-file/openspec-superpowers/.claude/commands/TeamApply.md <your-project>/.claude/commands/
cp /Users/nathan/Documents/code-file/openspec-superpowers/.claude/commands/TeamVerify.md <your-project>/.claude/commands/
cp /Users/nathan/Documents/code-file/openspec-superpowers/.claude/commands/TeamArchive.md <your-project>/.claude/commands/
```

### 只安装 Guard Skills

```bash
# 3 个核心 Guard Skills
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.claude/skills/TeamOpenSpecGuard <your-project>/.claude/skills/
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.claude/skills/TeamImplementationGuard <your-project>/.claude/skills/
cp -r /Users/nathan/Documents/code-file/openspec-superpowers/.claude/skills/TeamVerificationGuard <your-project>/.claude/skills/
```

---

## 验证安装

### Claude Code

```bash
# 检查文件是否存在
ls <your-project>/.claude/commands/
ls <your-project>/.claude/skills/
ls <your-project>/.claude/rules/

# 或全局
ls ~/.claude/skills/TeamOpenSpecGuard
ls ~/.claude/skills/TeamImplementationGuard
```

### Cursor

```bash
# 检查文件是否存在
ls <your-project>/.cursor/commands/
ls <your-project>/.cursor/skills/
ls <your-project>/.cursor/rules/
```

---

## OpenSpec 配置

### 初始化

```bash
openspec init
```

### 配置 profile（可选）

```bash
openspec config profile
openspec update
```

### 验证命令可用

```bash
openspec list
openspec list --specs
openspec validate --strict
```

---

## 自定义配置

### 修改规则

编辑 `.claude/rules/TeamAiDelivery.mdc` 或 `.cursor/rules/team-ai-delivery.mdc`。

### 修改命令

编辑 `.claude/commands/*.md` 或 `.cursor/commands/*.md`。

### 修改 Skills

编辑 `.claude/skills/*/SKILL.md` 或 `.cursor/skills/*/SKILL.md`。

---

## 依赖要求

- **Claude Code CLI** 或 **Cursor IDE**
- **OpenSpec CLI**（可选，如不使用可手动管理规格文件）

---

## 下一步

安装完成后，阅读 `README.md` 开始使用。