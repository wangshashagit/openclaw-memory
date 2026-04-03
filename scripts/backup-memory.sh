#!/usr/bin/env bash
# backup-memory.sh — 备份记忆文件到 Git 仓库
# 用法: bash backup-memory.sh [commit message]
# 建议: 配合 crontab 每小时自动备份

set -euo pipefail

WORKSPACE="$HOME/.openclaw/workspace"
cd "$WORKSPACE"

# 确保 git 已初始化
if ! git rev-parse --is-inside-work-tree &>/dev/null; then
    echo "❌ workspace 不是 git 仓库，请先运行 setup-backup.sh"
    exit 1
fi

# 只跟踪记忆相关文件，不提交其他东西
git add MEMORY.md memory/ USER.md IDENTITY.md TOOLS.md SOUL.md

# 检查是否有变更
if git diff --cached --quiet; then
    echo "📦 没有变更，跳过备份"
    exit 0
fi

# 提交并推送
MSG="${1:-记忆备份 $(date '+%Y-%m-%d %H:%M')}"
git commit -m "$MSG"
git push origin main 2>/dev/null || git push origin master 2>/dev/null || echo "⚠️ 推送失败，请检查远程仓库配置"

echo "✅ 备份完成: $(date '+%Y-%m-%d %H:%M:%S')"
