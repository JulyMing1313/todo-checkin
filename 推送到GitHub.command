#!/bin/bash
# 一键推送到 GitHub（在项目目录双击或终端运行）
# 前提：已在 https://github.com/new 创建空仓库 todo-checkin（不要勾选 README/.gitignore）

cd "$(dirname "$0")" || exit 1

echo "当前仓库：$(pwd)"
echo "目标远端：$(git remote get-url origin)"
echo ""
read -r -p "确认远端地址无误？如要改仓库名请输入新地址（直接回车用当前地址）： " NEWURL
if [ -n "$NEWURL" ]; then
  git remote set-url origin "$NEWURL"
  echo "已改为：$NEWURL"
fi

echo ""
echo "开始推送（如需输入 SSH 密钥口令，请在下方提示处输入）..."
if git push -u origin main; then
  echo ""
  echo "✅ 推送成功！"
  echo "仓库地址：$(git remote get-url origin | sed 's/^git@github.com:/https:\/\/github.com\//; s/\.git$//')"
else
  echo ""
  echo "❌ 推送失败。常见原因："
  echo "  1. GitHub 上还没创建这个空仓库 —— 去 https://github.com/new 建一个同名的空仓库"
  echo "  2. SSH key 没加到 GitHub —— https://github.com/settings/keys"
  echo "  3. 口令输错 —— 重新运行本脚本再试"
fi
