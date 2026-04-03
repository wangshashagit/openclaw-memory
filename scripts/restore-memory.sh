#!/usr/bin/env bash
# restore-memory.sh — 新实例上恢复记忆（一键）
# 用法: bash restore-memory.sh <git-repo-url>
# 示例: bash restore-memory.sh https://github.com/你的用户名/openclaw-memory.git

set -euo pipefail

WORKSPACE="$HOME/.openclaw/workspace"
REPO_URL="${1:-}"

if [[ -z "$REPO_URL" ]]; then
    echo "用法: bash restore-memory.sh <git-repo-url>"
    echo "示例: bash restore-memory.sh https://github.com/yourname/openclaw-memory.git"
    exit 1
fi

echo "🔄 正在恢复记忆..."

# 备份当前 workspace（以防冲突）
if [[ -d "$WORKSPACE/memory" ]]; then
    BACKUP_DIR="/tmp/openclaw-workspace-backup-$(date +%s)"
    echo "📦 当前 workspace 已存在，备份到: $BACKUP_DIR"
    cp -r "$WORKSPACE" "$BACKUP_DIR"
fi

# 克隆或拉取
cd "$WORKSPACE"
if git rev-parse --is-inside-work-tree &>/dev/null; then
    git remote remove origin 2>/dev/null || true
    git remote add origin "$REPO_URL"
    git fetch origin
    git reset --hard origin/main 2>/dev/null || git reset --hard origin/master
else
    # 临时克隆到其他目录再移动文件
    TMP_CLONE="/tmp/openclaw-memory-restore"
    rm -rf "$TMP_CLONE"
    git clone "$REPO_URL" "$TMP_CLONE"
    cp -r "$TMP_CLONE"/* "$WORKSPACE/" 2>/dev/null || true
    cp -r "$TMP_CLONE"/.* "$WORKSPACE/" 2>/dev/null || true
    rm -rf "$TMP_CLONE"
fi

echo "✅ 记忆恢复完成！"
echo ""
echo "📋 已恢复的文件:"
ls -la "$WORKSPACE/MEMORY.md" 2>/dev/null && echo "  ✓ MEMORY.md (长期记忆)"
ls -d "$WORKSPACE/memory" 2>/dev/null && echo "  ✓ memory/ (每日日志)"
ls -la "$WORKSPACE/USER.md" 2>/dev/null && echo "  ✓ USER.md (用户信息)"
echo ""
echo "💡 重启 OpenClaw 后记忆就生效了。"
