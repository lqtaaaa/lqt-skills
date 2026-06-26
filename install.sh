#!/bin/bash
# install.sh - 一键安装 skill 到各 AI 工具
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 安装 lqt-skills..."

# ============ Claude Code ============
echo ""
echo "📦 配置 Claude Code..."

CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
mkdir -p "$CLAUDE_SKILLS_DIR"

# 创建符号链接（而不是复制，这样更新会自动同步）
for skill_dir in "$SCRIPT_DIR"/skills/*/; do
    skill_name=$(basename "$skill_dir")
    target="$CLAUDE_SKILLS_DIR/$skill_name"

    if [ -L "$target" ]; then
        echo "   ⏭️  $skill_name 已存在（符号链接）"
    elif [ -d "$target" ]; then
        echo "   ⚠️  $skill_name 已存在（目录），跳过"
        echo "      如需替换，请手动删除: $target"
    else
        ln -s "$skill_dir" "$target"
        echo "   ✅ $skill_name -> $target"
    fi
done

# ============ Claude Code Hooks ============
echo ""
echo "🪝 配置 Claude Code Hooks..."

CLAUDE_HOOKS_DIR="$HOME/.claude/hooks/lqt"
mkdir -p "$CLAUDE_HOOKS_DIR"

# 复制 Hook 脚本
for hook_file in "$SCRIPT_DIR"/hooks/lqt/*.js; do
    if [ -f "$hook_file" ]; then
        hook_name=$(basename "$hook_file")
        target="$CLAUDE_HOOKS_DIR/$hook_name"
        cp "$hook_file" "$target"
        echo "   ✅ $hook_name -> $target"
    fi
done

# 提示用户手动添加 Hook 配置
echo ""
echo "   ⚠️  请手动在 ~/.claude/settings.json 的 hooks.UserPromptSubmit 中添加："
echo '   {'
echo '     "type": "command",'
echo '     "command": "node $HOME/.claude/hooks/lqt/arch-router.js",'
echo '     "timeout": 5000'
echo '   }'

# ============ 提示其他平台 ============
echo ""
echo "📋 其他平台配置提示："
echo ""
echo "Cursor:"
echo "   将 skills/arch/rules/*.mdc 复制到项目 .cursor/rules/ 目录"
echo ""
echo "OpenAI Codex:"
echo "   将 skills/arch/AGENTS.md 内容追加到项目根目录 AGENTS.md"
echo ""

# ============ 完成 ============
echo "✨ 安装完成！"
echo ""
echo "已安装的 skill："
ls -la "$CLAUDE_SKILLS_DIR" | grep "^l" | awk '{print "   " $NF " -> " $(NF-2)}'
