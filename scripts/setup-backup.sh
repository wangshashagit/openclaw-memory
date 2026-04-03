#!/usr/bin/env bash
# setup-backup.sh — 初始化 Git 备份（只需运行一次）
# 用法: bash setup-backup.sh <git-repo-url>
# 示例: bash setup-backup.sh https://github.com/你的用户名/openclaw-memory.git

set -euo pipefail

WORKSPACE="$HOME/.openclaw/workspace"
REPO_URL="${1:-}"

if [[ -z "$REPO_URL" ]]; then
    echo "用法: bash setup-backup.sh <git-repo-url>"
    echo "示例: bash setup-backup.sh https://github.com/yourname/openclaw-memory.git"
    exit 1
fi

cd "$WORKSPACE"

# 初始化 git（如果还没有）
if ! git rev-parse --is-inside-work-tree &>/dev/null; then
    git init
    git branch -m main 2>/dev/null || true
fi

# 配置 .gitignore，只跟踪记忆文件
cat > .gitignore << 'EOF'
# 忽略所有
*
# 只跟踪记忆相关文件
!.gitignore
!MEMORY.md
!memory/
!memory/**/*.md
!USER.md
!IDENTITY.md
!TOOLS.md
!SOUL.md
!scripts/
!scripts/*.sh
EOF

# 添加远程仓库
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"

# 首次提交
git add -A
git commit -m "初始记忆备份 $(date '+%Y-%m-%d %H:%M')" || true

# 推送
echo "📤 推送到远程仓库..."
if git push -u origin main 2>/dev/null || git push -u origin master 2>/dev/null; then
    echo "✅ Git 备份配置完成！"
else
    echo "⚠️ 推送失败。可能需要先在 GitHub 创建仓库并配置认证。"
    echo "   仓库地址: $REPO_URL"
    echo "   配置好后手动运行: cd $WORKSPACE && git push -u origin main"
fi

# 设置自动备份（每小时）
CRON_CMD="0 * * * * cd $WORKSPACE && bash scripts/backup-memory.sh >> /tmp/openclaw-backup.log 2>&1"
(crontab -l 2>/dev/null | grep -v "backup-memory"; echo "$CRON_CMD") | crontab -
echo "⏰ 已设置每小时自动备份 (crontab)"

echo ""
echo "🎉 全部搞定！以后每次重建 OpenClaw 后，运行:"
echo "   cd $WORKSPACE && git pull"
echo "   记忆就全部恢复了。"
