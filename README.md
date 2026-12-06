# Finder Grouping Assistant

**English** · [简体中文](README.zh-CN.md)

A tiny menu bar app that makes every Finder window use the grouping and sorting you choose — by Kind, Date, Size and more — automatically, every time you open a folder.

<img src="docs/hero.png" alt="Every Finder window, sorted automatically">

Finder remembers View Options per folder, so "Use as Defaults" never quite sticks: new folders, USB drives and SD cards keep opening ungrouped and unsorted. Finder Grouping Assistant fixes that quietly in the background.

<img src="docs/panel.png" width="340" alt="Finder Grouping Assistant panel">

## Download

**[Download the latest version](https://github.com/DenisVisualStudio/Finder-Grouping-Assistant/releases/latest/download/FinderGroupingAssistant.dmg)** — free. Signed with Developer ID and notarized by Apple. macOS 13 or later, Apple silicon and Intel.

1. Open the DMG and drag the app to Applications.
2. Click the folder icon in the menu bar (on newer macOS it may be inside the `•••` menu bar overflow).
3. Allow Accessibility and Automation when asked.

Or with Homebrew:

```sh
brew install --cask DenisVisualStudio/tap/finder-grouping-assistant
```

## What it does

- Group by and sort within groups, applied to every Finder window, on internal and external drives.
- Window view (icon / list / columns) and icon size.
- Groups in icon view are expanded automatically.
- Works in the background: no menus flash open while it applies your settings.
- Optional: press Delete (no ⌘ needed) to move the selection to the Trash, like on Windows. Undo with ⌘Z. Off while renaming or typing.
- Optional: always keep hidden files hidden.
- Never moves, renames or deletes files on its own. Everything stays on your Mac; the only network request is the update check.

## Build

```sh
FINDER_SIGN_IDENTITY='Developer ID Application: …' ./build.sh /path/to/output
```

`build.sh` builds a universal binary and runs the built-in self-tests. Without `FINDER_SIGN_IDENTITY` it signs ad hoc.

## Like it?

If it saves you a few clicks every day, a ⭐ helps other Mac users find it. Bug reports and ideas are welcome in [Issues](https://github.com/DenisVisualStudio/Finder-Grouping-Assistant/issues).

## License

MIT
