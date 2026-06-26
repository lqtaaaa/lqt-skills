#!/bin/bash
# sync.sh - 同步上游仓库更新
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🔄 同步上游仓库..."

# 更新 submodule
git submodule update --remote

# 复制 architecture-copilot SKILL.md
echo "📦 更新 architecture-copilot..."
cp vendors/architecture-copilot/skills/architecture-copilot/SKILL.md skills/arch/

# 复制 awesome-architecture 模板
echo "📦 更新架构模板..."
rm -rf skills/arch/templates
cp -r vendors/awesome-architecture/templates skills/arch/templates

echo "✅ 同步完成！"
echo ""
echo "📝 更新内容："
git diff --stat
echo ""
echo "💡 提交更改："
echo "   git add . && git commit -m 'sync: 更新上游架构资源'"
