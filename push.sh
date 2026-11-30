#!/bin/bash
# 星河 OS - 推送到 GitHub 并触发云端构建
# 用法: GITHUB_TOKEN=你的token ./push.sh [仓库名]
set -e

TOKEN="${GITHUB_TOKEN}"
REPO="${1:-xinghe-os}"
USER="LAP3344"

if [ -z "$TOKEN" ]; then
    echo "错误：请先设置 GITHUB_TOKEN 环境变量"
    echo "用法: GITHUB_TOKEN=你的token ./push.sh"
    exit 1
fi

echo "[星河] 正在创建仓库 $USER/$REPO ..."
curl -s -X POST \
    -H "Authorization: Bearer $TOKEN" \
    -H "Accept: application/vnd.github+json" \
    https://api.github.com/user/repos \
    -d "{\"name\":\"$REPO\",\"description\":\"星河 OS - 属于你自己的系统\",\"private\":false,\"auto_init\":false}" \
    | grep -qE '"full_name"|already exists' && echo "[完成] 仓库就绪" || echo "[提示] 仓库可能已存在，继续推送"

echo "[星河] 正在推送代码..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://${TOKEN}@github.com/${USER}/${REPO}.git"
git push -u origin main

echo "[星河] 正在触发 Actions 构建..."
curl -s -X POST \
    -H "Authorization: Bearer $TOKEN" \
    -H "Accept: application/vnd.github+json" \
    "https://api.github.com/repos/${USER}/${REPO}/actions/workflows/build.yml/dispatches" \
    -d '{"ref":"main"}' && echo "[完成] 构建已触发"

# 清理 URL 中的 token
git remote set-url origin "https://github.com/${USER}/${REPO}.git"

echo ""
echo "构建地址: https://github.com/${USER}/${REPO}/actions"
