#!/bin/bash

# Team AI Workflow 自动化测试脚本
# 测试 Skills 的核心功能：文件结构、规则有效性、模板完整性

set -e

PROJECT_DIR="/Users/nathan/Documents/code-file/openspec-superpowers"
TEST_OUTPUT_DIR="$PROJECT_DIR/tests/results"
DATE=$(date +%Y%m%d_%H%M%S)

# 创建测试结果目录
mkdir -p "$TEST_OUTPUT_DIR"

echo "========================================"
echo "Team AI Workflow 自动化测试"
echo "测试时间: $DATE"
echo "========================================"
echo ""

# 测试计数器
PASS_COUNT=0
FAIL_COUNT=0

# 测试函数
test_case() {
    local name="$1"
    local expected="$2"
    local actual="$3"

    if [ "$expected" == "$actual" ]; then
        echo "✓ PASS: $name"
        PASS_COUNT=$((PASS_COUNT + 1))
        return 0
    else
        echo "✗ FAIL: $name"
        echo "  期望: $expected"
        echo "  实际: $actual"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi
}

test_file_exists() {
    local file="$1"
    local name="文件存在: $file"

    if [ -f "$PROJECT_DIR/$file" ]; then
        echo "✓ PASS: $name"
        PASS_COUNT=$((PASS_COUNT + 1))
        return 0
    else
        echo "✗ FAIL: $name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi
}

test_file_contains() {
    local file="$1"
    local pattern="$2"
    local name="$3"

    if grep -q "$pattern" "$PROJECT_DIR/$file" 2>/dev/null; then
        echo "✓ PASS: $name"
        PASS_COUNT=$((PASS_COUNT + 1))
        return 0
    else
        echo "✗ FAIL: $name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi
}

echo "========================================"
echo "测试套件 1：文件结构完整性"
echo "========================================"
echo ""

# Claude Code 命令测试
test_file_exists ".claude/commands/TeamExplore.md"
test_file_exists ".claude/commands/TeamPropose.md"
test_file_exists ".claude/commands/TeamPlan.md"
test_file_exists ".claude/commands/TeamApply.md"
test_file_exists ".claude/commands/TeamVerify.md"
test_file_exists ".claude/commands/TeamReview.md"
test_file_exists ".claude/commands/TeamArchive.md"
test_file_exists ".claude/commands/TeamRetro.md"

# Claude Code Skills 测试
test_file_exists ".claude/skills/TeamOpenSpecGuard/SKILL.md"
test_file_exists ".claude/skills/TeamImplementationGuard/SKILL.md"
test_file_exists ".claude/skills/TeamVerificationGuard/SKILL.md"
test_file_exists ".claude/skills/TeamPlanningGuard/SKILL.md"
test_file_exists ".claude/skills/TeamReviewGuard/SKILL.md"
test_file_exists ".claude/skills/TeamSkillMaintainer/SKILL.md"
test_file_exists ".claude/skills/TeamApply/SKILL.md"
test_file_exists ".claude/skills/TeamExplore/SKILL.md"

# Cursor 命令测试
test_file_exists ".cursor/commands/team-explore.md"
test_file_exists ".cursor/commands/team-propose.md"
test_file_exists ".cursor/commands/team-apply.md"
test_file_exists ".cursor/commands/team-verify.md"

# Cursor Skills 测试
test_file_exists ".cursor/skills/team-openspec-guard/SKILL.md"
test_file_exists ".cursor/skills/team-implementation-guard/SKILL.md"
test_file_exists ".cursor/skills/team-verification-guard/SKILL.md"

# 规则文件测试
test_file_exists ".claude/rules/TeamAiDelivery.mdc"
test_file_exists ".cursor/rules/team-ai-delivery.mdc"

# OpenSpec 模板测试
test_file_exists "openspec/templates/ProposalTemplate.md"
test_file_exists "openspec/templates/DesignTemplate.md"
test_file_exists "openspec/templates/TasksTemplate.md"
test_file_exists "openspec/templates/SpecDeltaTemplate.md"
test_file_exists "openspec/project.md"

# 文档测试
test_file_exists "README.md"
test_file_exists "INSTALL.md"
test_file_exists "TestScenarios.md"

echo ""
echo "========================================"
echo "测试套件 2：命令文件内容有效性"
echo "========================================"
echo ""

# 测试命令文件包含必要字段
test_file_contains ".claude/commands/TeamPropose.md" "name:" "TeamPropose 有 name 字段"
test_file_contains ".claude/commands/TeamPropose.md" "description:" "TeamPropose 有 description 字段"
test_file_contains ".claude/commands/TeamPropose.md" "argument-hint:" "TeamPropose 有 argument-hint 字段"
test_file_contains ".claude/commands/TeamPropose.md" "allowed-tools:" "TeamPropose 有 allowed-tools 字段"
test_file_contains ".claude/commands/TeamPropose.md" "TeamOpenSpecGuard" "TeamPropose 引用 TeamOpenSpecGuard"

test_file_contains ".claude/commands/TeamApply.md" "TeamImplementationGuard" "TeamApply 引用 TeamImplementationGuard"
test_file_contains ".claude/commands/TeamVerify.md" "TeamVerificationGuard" "TeamVerify 引用 TeamVerificationGuard"

echo ""
echo "========================================"
echo "测试套件 3：Skill 文件内容有效性"
echo "========================================"
echo ""

# 测试 Skill 文件包含必要字段
test_file_contains ".claude/skills/TeamOpenSpecGuard/SKILL.md" "name:" "TeamOpenSpecGuard 有 name 字段"
test_file_contains ".claude/skills/TeamOpenSpecGuard/SKILL.md" "description:" "TeamOpenSpecGuard 有 description 字段"
test_file_contains ".claude/skills/TeamOpenSpecGuard/SKILL.md" "Gate 1" "TeamOpenSpecGuard 有 Gate 1"
test_file_contains ".claude/skills/TeamOpenSpecGuard/SKILL.md" "Gate 2" "TeamOpenSpecGuard 有 Gate 2"
test_file_contains ".claude/skills/TeamOpenSpecGuard/SKILL.md" "Gate 3" "TeamOpenSpecGuard 有 Gate 3"
test_file_contains ".claude/skills/TeamOpenSpecGuard/SKILL.md" "Gate 4" "TeamOpenSpecGuard 有 Gate 4"

test_file_contains ".claude/skills/TeamImplementationGuard/SKILL.md" "不可协商条款" "TeamImplementationGuard 有不可协商条款"
test_file_contains ".claude/skills/TeamImplementationGuard/SKILL.md" "TDD" "TeamImplementationGuard 有 TDD 指引"

test_file_contains ".claude/skills/TeamVerificationGuard/SKILL.md" "Layer 1" "TeamVerificationGuard 有 Layer 1"
test_file_contains ".claude/skills/TeamVerificationGuard/SKILL.md" "Layer 2" "TeamVerificationGuard 有 Layer 2"
test_file_contains ".claude/skills/TeamVerificationGuard/SKILL.md" "Layer 3" "TeamVerificationGuard 有 Layer 3"
test_file_contains ".claude/skills/TeamVerificationGuard/SKILL.md" "Layer 4" "TeamVerificationGuard 有 Layer 4"

echo ""
echo "========================================"
echo "测试套件 4：模板文件内容有效性"
echo "========================================"
echo ""

# 测试模板文件包含必要字段
test_file_contains "openspec/templates/ProposalTemplate.md" "问题" "ProposalTemplate 有问题字段"
test_file_contains "openspec/templates/ProposalTemplate.md" "受益方" "ProposalTemplate 有受益方字段"
test_file_contains "openspec/templates/ProposalTemplate.md" "非目标" "ProposalTemplate 有非目标字段"
test_file_contains "openspec/templates/ProposalTemplate.md" "验收标准" "ProposalTemplate 有验收标准字段"
test_file_contains "openspec/templates/ProposalTemplate.md" "Open Questions" "ProposalTemplate 有未决问题字段"

test_file_contains "openspec/templates/TasksTemplate.md" "\- \[ \]" "TasksTemplate 有任务格式"
test_file_contains "openspec/templates/TasksTemplate.md" "验证" "TasksTemplate 有验证字段"
test_file_contains "openspec/templates/TasksTemplate.md" "依赖" "TasksTemplate 有依赖字段"

test_file_contains "openspec/templates/SpecDeltaTemplate.md" "场景" "SpecDeltaTemplate 有场景字段"
test_file_contains "openspec/templates/SpecDeltaTemplate.md" "假设" "SpecDeltaTemplate 有假设字段"
test_file_contains "openspec/templates/SpecDeltaTemplate.md" "当" "SpecDeltaTemplate 有当字段"
test_file_contains "openspec/templates/SpecDeltaTemplate.md" "那么" "SpecDeltaTemplate 有那么字段"

echo ""
echo "========================================"
echo "测试套件 5：规则文件内容有效性"
echo "========================================"
echo ""

test_file_contains ".claude/rules/TeamAiDelivery.mdc" "核心工作流" "规则有核心工作流"
test_file_contains ".claude/rules/TeamAiDelivery.mdc" "必须提供的证据" "规则有证据要求"
test_file_contains ".claude/rules/TeamAiDelivery.mdc" "范围控制" "规则有范围控制"
test_file_contains ".claude/rules/TeamAiDelivery.mdc" "不可跳过的步骤" "规则有不可跳过步骤"

echo ""
echo "========================================"
echo "测试结果汇总"
echo "========================================"
echo ""

echo "通过: $PASS_COUNT"
echo "失败: $FAIL_COUNT"
echo "总计: $((PASS_COUNT + FAIL_COUNT))"

# 写入测试报告
REPORT_FILE="$TEST_OUTPUT_DIR/test_report_$DATE.md"
cat > "$REPORT_FILE" << EOF
# Team AI Workflow 测试报告

测试时间: $DATE

## 结果汇总

- 通过: $PASS_COUNT
- 失败: $FAIL_COUNT
- 总计: $((PASS_COUNT + FAIL_COUNT))
- 通过率: $(echo "scale=2; $PASS_COUNT * 100 / ($PASS_COUNT + $FAIL_COUNT)" | bc)%

## 测试详情

详见上方输出。
EOF

echo ""
echo "测试报告已保存: $REPORT_FILE"

if [ $FAIL_COUNT -eq 0 ]; then
    echo ""
    echo "========================================"
    echo "✓ 所有测试通过"
    echo "========================================"
    exit 0
else
    echo ""
    echo "========================================"
    echo "✗ 存在测试失败"
    echo "========================================"
    exit 1
fi