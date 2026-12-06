# Finder 分组助手

[English](README.md) · **简体中文**

一个很小的菜单栏工具：让每个 Finder 窗口自动使用你选的分组和排序（种类、日期、大小等），每次打开文件夹都生效。

<img src="docs/hero.png" alt="每个 Finder 窗口自动分组排序">

Finder 的「显示选项」是按文件夹记的，「用作默认」经常不管用：新文件夹、U 盘、SD 卡打开还是不分组、不排序。Finder 分组助手在后台悄悄帮你改好。

<img src="docs/panel.png" width="340" alt="Finder 分组助手面板">

## 下载

**[下载最新版](https://github.com/DenisVisualStudio/Finder-Grouping-Assistant/releases/latest/download/FinderGroupingAssistant.dmg)**，免费。已用 Developer ID 签名并通过 Apple 公证。需要 macOS 13 或更新版本，支持 Apple 芯片和 Intel。

1. 打开 DMG，把 App 拖进「应用程序」。
2. 点菜单栏的文件夹图标（新版 macOS 可能收在菜单栏的 `•••` 里）。
3. 按提示允许「辅助功能」和「自动化」。

也可以用 Homebrew 安装：

```sh
brew install --cask DenisVisualStudio/tap/finder-grouping-assistant
```

## 功能

- 分组依据、组内排序，应用到所有 Finder 窗口（本机和外接设备）。
- 窗口视图（图标 / 列表 / 分栏）和图标大小。
- 图标视图里的分组自动展开。
- 在后台应用设置，不会弹出菜单。
- 可选：直接按 Delete（不用 ⌘）把选中的文件移到废纸篓，和 Windows 一样，⌘Z 可撤销；重命名、打字时不受影响。
- 可选：始终不显示隐藏文件。
- 不会自己移动、改名或删除任何文件。数据只存在本机，唯一的网络请求是检查更新。

## 构建

```sh
FINDER_SIGN_IDENTITY='Developer ID Application: …' ./build.sh /path/to/output
```

## 喜欢的话

如果它每天帮你省了几下点击，点个 ⭐ 能让更多 Mac 用户找到它。问题和建议欢迎发到 [Issues](https://github.com/DenisVisualStudio/Finder-Grouping-Assistant/issues)。

## 许可

MIT
