# 星河 OS (Xinghe OS)

> 属于你自己的系统。极简现代，兼容 Windows 应用。

星河 OS 是一个基于 Debian 的开源发行版项目，采用极简现代设计，通过 Wine 兼容层运行 Windows 应用。它不是从零重写内核，而是站在开源社区的肩膀上，把底座、外观、体验全部做成你自己的样子。

## 为什么这么做

从零写一个兼容 Windows 的系统内核，是 ReactOS 做了 30 年仍在 0.x 的工程。而"属于自己的系统"完全可以另一条路实现：**开源底座 + 自己的品牌层 + 自己的体验层**。这正是 Zorin、Linux Mint 的出身，也是个人能真正做出成品的现实路径。

## 系统构成

| 层 | 内容 | 来源 |
|----|------|------|
| 品牌层 | 系统名、Logo、壁纸、主题色 | 你自己定义 |
| 体验层 | XFCE 桌面 + 定制面板/登录界面 | 开源 + 你的配置 |
| 兼容层 | Wine 10，开箱运行 exe | 开源 |
| 底座 | Linux 内核 + Debian bookworm | 开源 |

## 目录结构

```
xinghe-os/
├── auto/config                    # live-build 主配置
├── config/
│   ├── package-lists/             # 预装软件清单
│   ├── hooks/normal/              # 构建时定制脚本
│   ├── includes.chroot/           # 写入系统内的文件
│   └── includes.binary/           # ISO 启动相关文件
├── brand/                         # 品牌资源与设计规范
│   ├── logo.svg
│   ├── wallpaper.png
│   ├── make_wallpaper.py
│   └── DESIGN.md
├── build.sh                       # 一键构建脚本
└── .github/workflows/build.yml    # 云端自动构建
```

## 怎么构建

### 方式一：GitHub 云端构建（推荐，不用装 Linux）

1. 把本项目 push 到你的 GitHub 仓库
2. 进入 Actions 标签，手动触发 "构建星河 OS ISO"
3. 构建完成后在 Artifacts 下载 ISO

### 方式二：本地构建

需要一台 Debian/Ubuntu 系统（物理机或虚拟机均可）：

```bash
sudo ./build.sh
```

构建完成后会生成 `xinghe-os-1.0-galaxy-amd64.iso`。

## 写入 U 盘

```bash
sudo dd if=xinghe-os-1.0-galaxy-amd64.iso of=/dev/sdX bs=4M status=progress
```

**注意**：`/dev/sdX` 务必换成你的 U 盘设备名，写错会覆盖硬盘数据。

## 定制成你自己的

- 改系统名：`config/includes.chroot/etc/os-release`
- 换主题色：`brand/DESIGN.md` 里的色板，改 `brand/make_wallpaper.py` 重新生成壁纸
- 加/减软件：`config/package-lists/xinghe.list.chroot`
- 改启动画面：`config/includes.binary/isolinux/splash.png`

详见 `brand/DESIGN.md`。

## 许可证

本项目构建配置与品牌资源采用 GPL-3.0 开源。底层 Debian、Wine 等遵循各自许可证。

---

星河 OS — 深空为底，星河为魂。
