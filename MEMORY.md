# MEMORY.md - 长期记忆

## 技术环境
- **模型**: 小米 MiMo (xiaomi/mimo-v2-pro)
- **KV Cache TTL**: 默认1小时，最长可申请4小时（小米推理平台限制，无法修改）
- **会话超时后**: 上下文窗口清空，需要重建对话
- **持久化方案**: 通过文件系统（memory/*.md, MEMORY.md）保持记忆连续性

## 用户信息
- 时区: GMT+8 (Asia/Shanghai)
- 语言: 中文
- 技术水平: 较高（了解 KV cache、上下文窗口等概念）
- 状态: 新用户，首次对话（2026-04-03）

## 重要决策
- 2026-04-03: 确认使用文件持久化方案应对 KV Cache TTL 限制
- 每次重要对话后主动更新 memory/YYYY-MM-DD.md

## 部署环境
- 免费云 Playground，有时间限制，实例会被销毁后重新部署
- Git 备份已配置：https://github.com/wangshashagit/openclaw-memory.git
- crontab 每小时自动备份记忆文件

## 待办
- [ ] 确认用户偏好和工作场景
