# 星河 OS 品牌设计规范

## 理念
极简现代。深空为底，星河为魂。克制的光，清晰的秩序。

## 主色板

| 用途 | 名称 | 色值 |
|------|------|------|
| 主背景 | 深空黑 | `#0B1020` |
| 次背景 | 深蓝 | `#131A2E` |
| 主强调色 | 星云青 | `#4FD1C5` |
| 辅强调色 | 星云紫 | `#7C6FF0` |
| 高光 | 星光白 | `#F7FAFC` |
| 正文 | 雾灰 | `#E2E8F0` |

## Logo
- 文件：`brand/logo.svg`
- 构成：一道青色主星轨 + 一道紫色副星轨 + 四颗星
- 留白：四边至少保留 logo 高度的 25%

## 壁纸
- 系统壁纸：`config/includes.chroot/usr/share/xinghe/branding/wallpaper.png`（1920×1080）
- 启动画面：`config/includes.binary/isolinux/splash.png`（800×600）
- 预览图：`brand/preview.png`（1280×720）
- 重新生成：`python3 brand/make_wallpaper.py 输出路径 宽 高`，不传参则输出 `wallpaper.png`
- 随机种子固定为 `20261130`，每次生成结果一致

## 排版
- 界面字体：Noto Sans CJK SC
- 标题：Sans Bold 10pt（XFWM4 窗口标题）
- 正文：Sans 10pt
