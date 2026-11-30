#!/bin/bash
# 星河 OS 一键构建脚本
# 在 Debian/Ubuntu 系统上以 root 运行：sudo ./build.sh
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m'

info() { echo -e "${CYAN}[星河]${NC} $1"; }
ok()   { echo -e "${GREEN}[完成]${NC} $1"; }
err()  { echo -e "${RED}[错误]${NC} $1"; exit 1; }

# 检查 root
if [ "$(id -u)" -ne 0 ]; then
    err "请用 sudo 运行：sudo ./build.sh"
fi

# 检查系统
if [ ! -f /etc/debian_version ]; then
    err "此脚本仅支持 Debian/Ubuntu 系统"
fi

# 检查 live-build
if ! command -v lb >/dev/null 2>&1; then
    info "正在安装 live-build..."
    apt-get update
    apt-get install -y live-build
    ok "live-build 安装完成"
fi

info "开始配置构建环境..."
cd "$(dirname "$0")"
lb clean --purge 2>/dev/null || true
lb config

info "正在构建星河 OS ISO（这一步较久，请耐心）..."
lb build

# 查找产物
ISO=$(ls -1 xinghe-os*.iso 2>/dev/null | head -1)
if [ -n "$ISO" ]; then
    SIZE=$(du -h "$ISO" | cut -f1)
    ok "构建成功！"
    echo ""
    echo "  镜像: $ISO"
    echo "  大小: $SIZE"
    echo ""
    echo "  写入 U 盘: sudo dd if=$ISO of=/dev/sdX bs=4M status=progress"
    echo "  （把 /dev/sdX 换成你的 U 盘，务必确认，别写错盘！）"
else
    err "构建结束但未找到 ISO，请检查 config/ 下的配置"
fi
