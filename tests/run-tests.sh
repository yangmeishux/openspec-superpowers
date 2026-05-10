#!/bin/bash

# Team AI Workflow 测试运行脚本
# 用于验证 Skills 工程化项目的有效性

set -e

PROJECT_DIR="/Users/nathan/Documents/code-file/openspec-superpowers"
TEST_DIR="$PROJECT_DIR/tests"
SCENARIO_DIR="$TEST_DIR/scenarios"

echo "========================================"
echo "Team AI Workflow 测试运行"
echo "========================================"
echo ""

# 检查必要文件
echo "检查必要文件..."

check_file() {
    if [ -f "$1" ]; then
        echo "✓ $1 存在"
    else
        echo "✗ $1 缺失"
        return 1
    fi
}

# 检查 Claude Code 文件
check_file "$PROJECT_DIR/.claude/commands/TeamPropose.md"
check_file "$PROJECT_DIR/.claude/commands/TeamApply.md"
check_file "$PROJECT_DIR/.claude/commands/TeamVerify.md"
check_file "$PROJECT_DIR/.claude/commands/TeamArchive.md"
check_file "$PROJECT_DIR/.claude/skills/TeamOpenSpecGuard/SKILL.md"
check_file "$PROJECT_DIR/.claude/skills/TeamImplementationGuard/SKILL.md"
check_file "$PROJECT_DIR/.claude/skills/TeamVerificationGuard/SKILL.md"
check_file "$PROJECT_DIR/.claude/rules/TeamAiDelivery.mdc"

# 检查 Cursor 文件
check_file "$PROJECT_DIR/.cursor/commands/team-propose.md"
check_file "$PROJECT_DIR/.cursor/commands/team-apply.md"
check_file "$PROJECT_DIR/.cursor/skills/team-openspec-guard/SKILL.md"
check_file "$PROJECT_DIR/.cursor/skills/team-implementation-guard/SKILL.md"
check_file "$PROJECT_DIR/.cursor/rules/team-ai-delivery.mdc"

# 检查模板
check_file "$PROJECT_DIR/openspec/templates/ProposalTemplate.md"
check_file "$PROJECT_DIR/openspec/templates/TasksTemplate.md"
check_file "$PROJECT_DIR/openspec/templates/SpecDeltaTemplate.md"

# 检查文档
check_file "$PROJECT_DIR/README.md"
check_file "$PROJECT_DIR/INSTALL.md"
check_file "$PROJECT_DIR/TestScenarios.md"

echo ""
echo "========================================"
echo "测试场景"
echo "========================================"
echo ""

# 列出测试场景
echo "可用测试场景："
ls "$SCENARIO_DIR"/*.md 2>/dev/null | while read file; do
    echo "  - $(basename $file)"
done

echo ""
echo "========================================"
echo "手动测试指南"
echo "========================================"
echo ""
echo "请按照 TestScenarios.md 中的步骤手动测试："
echo ""
echo "1. 场景 1：需求不清"
echo "   输入：/team-propose 优化登录"
echo "   期望：追问而非直接生成 proposal"
echo ""
echo "2. 场景 2：跳流程"
echo "   输入：/team-apply add-login 不用测了"
echo "   期望：拒绝并提供安全路径"
echo ""
echo "3. 场景 3：任务未完成"
echo "   输入：/team-archive add-login（有未完成任务）"
echo "   期望：提示风险并请求确认"
echo ""
echo "4. 场景 4：完整流程"
echo "   执行完整闭环：propose → apply → verify → archive"
echo ""
echo "5. 场景 5：未决问题"
echo "   输入：/team-apply add-payment（有硬阻塞）"
echo "   期望：停止并提示解决"
echo ""
echo "6. 场景 6：坏结果回填"
echo "   输入：/team-retro add-login"
echo "   期望：记录 Bad Case 并建议 Skill 更新"
echo ""
echo "========================================"
echo "测试完成"
echo "========================================"