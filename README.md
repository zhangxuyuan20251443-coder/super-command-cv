# Super Command CV

**在 Mac 上连着复制，回到输入框再一条条贴。** 文字、图片、截图和文件共用一个复制栈。最近复制的内容先贴，每批单独保留两小时。

[安装](#安装) · [快捷键](#快捷键) · [权限与隐私](#权限与隐私) · [English](#english) · [GPL-3.0](LICENSE)

比如，你在微信里复制一段文字，截一张图，再去访达选中两份文件一起复制。切回对话框，接下来只用按键。

| 你的操作 | 贴出的内容 | 下一次 ⌘V 会贴 |
| --- | --- | --- |
| <kbd>⌘</kbd> <kbd>V</kbd> | 两份文件，一起贴出 | 截图 |
| <kbd>⌘</kbd> <kbd>B</kbd> | 再贴一次这两份文件 | 截图 |
| <kbd>⌘</kbd> <kbd>V</kbd> | 截图 | 微信文字 |
| <kbd>⌘</kbd> <kbd>V</kbd> | 微信文字 | 已贴完 |

此时 **⌘B 仍能贴出那两份文件**，直到你复制新内容或这批文件到期。助手只执行粘贴，发送由你决定。

## 安装

需要 Mac 和 [Xcode 命令行工具](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/)。构建目标为 macOS 13 及以上，已在 Apple 芯片、macOS 27.0.1 和 Swift 6.4.2 上验证。界面为中文。

1. 如果尚未安装开发工具，在终端执行 `xcode-select --install`，等系统安装完成。
2. 在终端运行下面的命令。若已下载并解压源码，请先进入解压后的文件夹，从 `make install` 开始。

```sh
git clone https://github.com/zhangxuyuan20251443-coder/super-command-cv.git
cd super-command-cv
make install
open "$HOME/Applications/Super Command CV Helper.app"
```

3. 在菜单栏点 **CV → 打开设备控制和数据访问…**，给刚安装的 **Super Command CV Helper** 开启权限。部分系统把这项称为「辅助功能」。列表里找不到它时，点「在访达中显示助手…」找到安装副本。系统首次询问剪贴板访问权限时，按需允许。
4. 在文本编辑器中分别复制 A、B，再依次按 **⌘V、⌘V、⌘B**。应得到 **B、A、B**。

安装命令会在本机编译、签名、运行隔离测试，再安装到 `~/Applications`。无需管理员权限，也不会自动更改系统快捷键或登录项。想开机后自动运行，可将安装的应用添加到 [登录项](https://support.apple.com/zh-cn/guide/mac-help/mh15189/mac)。

## 快捷键

| 按键或操作 | 行为 |
| --- | --- |
| ⌘C | 成功复制一次就记录一批。多选的文件属于同一批。 |
| 微信菜单复制 | 右键或菜单复制的文字、图片和文件入栈。访达的菜单复制支持本地文件。 |
| ⌘D | 可选的系统选区截图快捷键。截图完成后入栈，按 Esc 取消。 |
| ⌘V | 从新到旧每次贴一批。当前栈贴完后不会循环。 |
| ⌘B | 重复最近复制的一批，不消耗待贴内容，也不延长保留时间。 |

**配置截图**　在「系统设置 → 键盘 → 键盘快捷键 → 截屏」中，将「将所选区域的图片拷贝到剪贴板」设为 **⌘D**。这会占用该快捷键，可能与其他应用的操作冲突。助手本身不截取屏幕。

**需要加粗时**　助手接管当前剪贴板期间，⌘B 用于重复粘贴。可先用编辑器的格式菜单加粗，或在 CV 菜单中点「暂停并清空」恢复原有快捷键。

**管理批次**　菜单栏数字表示剩余批数。每批按复制时间单独计时。清空、暂停或退出会释放内存里的记录，源文件和系统剪贴板保留。隐藏 CV 图标不影响快捷键。

## 权限与隐私

- **按键与剪贴板**　助手通过 macOS 事件监听识别快捷键，检查当前焦点并转交粘贴。它会观察剪贴板变化，在微信和访达额外识别菜单复制。能识别的密码框和带保密标记的内容会跳过。复制敏感信息前可先暂停助手。
- **本地数据**　复制栈在内存中保存文字、图片和文件地址。应用没有联网或上传功能。状态文件 `~/Library/Application Support/SuperCommandCVHelper/status.json` 记录版本、进程、权限状态和批次数，不含复制内容或文件路径。
- **剪贴板切换**　粘贴旧批次时，助手会暂时改写系统剪贴板，再尝试恢复最近一次复制。如果有新内容写入，会优先保留新内容。其他剪贴板管理器可能记录这些切换。
- **文件访问**　微信同时提供位图和缓存地址时，助手优先使用图片数据。只有文件地址时，可能需要在 [文件与文件夹](https://support.apple.com/zh-cn/guide/mac-help/mchld5a35146/mac) 中为助手允许「微信」。这项授权覆盖微信本地应用数据。也可把需要的文件另存到本机后从访达复制。

## 遇到问题

| 现象 | 处理办法 |
| --- | --- |
| ⌘V 一直重复最后一份 | 确认只打开了一个助手，CV 菜单显示已启用。换过构建版本时，移除旧的助手按键授权，再添加当前安装副本。 |
| 某批文件被移走或不可读 | 点「重新选文件…」选回原文件或同名副本。还有其他批次时，可点「稍后再贴」把受限的历史批次移到最后。 |
| 无法还原最近复制的文件 | 检查最新一批的访问权限，或复制一条新内容再继续。先前还没贴的批次保留。 |
| 更新后「微信」开关自行关闭 | 在「文件与文件夹」里展开助手，只移除其下的「微信」子项。重新粘贴微信文件触发申请，再打开新开关。 |
| 目标应用没有接收附件 | 助手能核对剪贴板中的文件并转交按键，无法确认对方是否接受附件或完成上传。 |

在识别到的 Codex 消息输入框中，文件夹会展开成普通文件，跳过隐藏项、符号链接、别名和应用包。扫描最多 2,000 项、3 秒，展开后最多 10 个文件。访达保留原文件夹。

## 开发与卸载

Swift 源码和自检都在 [Sources/main.swift](Sources/main.swift)。应用元数据及权限说明在 [Info.plist](Info.plist)。构建使用系统框架，无第三方依赖。

| 命令 | 用途 |
| --- | --- |
| `make build` | 在 `build/` 生成本地签名的应用并校验签名。 |
| `make test` | 用独立剪贴板、临时样本和模拟接收端测试，不接管全局按键，不使用你的系统剪贴板。 |
| `make test VERBOSE=1` | 显示完整系统诊断。默认在测试成功时合并重复的 `sandbox_extension_consume` 提示。 |
| `make clean` | 清除构建副本和编译缓存，保留已安装的应用。 |

**更新**　先贴完需要的内容，退出助手，把旧应用移出安装位置，再执行 `make install`。本地签名变更后，macOS 可能要求重新授权。

**卸载**　退出助手，从登录项移除它，把 `~/Applications/Super Command CV Helper.app` 移到废纸篓。可一并删除上述状态文件，并恢复自己修改过的截屏快捷键。

## English

**Copy several items on macOS, then paste them in reverse order.** Copy A, then B. Press **⌘V** twice to paste B, then A. Press **⌘B** to paste B again without consuming another item. Each batch expires independently after two hours. A multi-file selection stays together.

- **Install** on macOS 13 or later with Xcode Command Line Tools. Clone this repository, run `make install`, then open `~/Applications/Super Command CV Helper.app`. Grant the installed app Accessibility or Device Control and Data Access when prompted. The interface is in Chinese.
- **Screenshots** use the macOS shortcut for copying a selected area to the clipboard. Assign it to **⌘D** in Keyboard Shortcuts to include screenshots in the stack. WeChat menu copies and Finder file copies are supported too.
- **Privacy** matters when using a global clipboard tool. History stays in memory. The helper temporarily changes the system clipboard when pasting older items. Other clipboard managers may record those changes. Pause and clear via the CV menu before copying secrets or to restore **⌘B** for bold.
- **Build and test** with `make build` and `make test`. Tests use a separate pasteboard and a simulated receiver. To uninstall, quit the app, remove it from Login Items if added, and move the installed app to the Trash.

## 开源许可 · License

Copyright © 2026 zhangxuyuan20251443-coder

Super Command CV 采用 [GNU 通用公共许可证第 3 版](LICENSE)（`GPL-3.0-only`）。可以商用。对外分发修改版时，请遵守同一许可并按其要求提供对应源码。

Super Command CV is free software under the [GNU General Public License, version 3 only](LICENSE). It comes without warranty.
