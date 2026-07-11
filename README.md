# Markdown Open Router

A macOS default Markdown-file router for Obsidian vaults and Visual Studio Code.

## 中文

### 为什么创建这个项目

我希望整台 Mac 上的 Markdown 文件都有一致的双击打开体验。

Obsidian 以 Vault（仓库）为核心组织文件：位于某个 Vault 内的 Markdown 文件适合在 Obsidian 中打开；而 Vault 外的 Markdown 文件通常是独立项目、临时笔记或其他代码仓库中的文档，更适合在 Visual Studio Code 中打开。

Obsidian 本身可以打开 Markdown 文件，但它不提供一个系统级的默认双击工作流，自动判断任意 Markdown 文件是否属于 Obsidian Vault，并据此选择不同应用。因此，当 Markdown 文件分布在整台 Mac 的不同位置时，Finder 的双击体验并不统一。

Markdown Open Router 为此而创建：它作为 macOS 的 Markdown 默认打开应用，按文件位置自动分流，让双击 Markdown 文件成为可靠、统一的系统级操作。

### 路由规则

- 如果 Markdown 文件的任意上级目录包含 `.obsidian` 文件夹，使用 Obsidian 打开。
- 如果文件不属于任何 Obsidian Vault，使用 Visual Studio Code 打开。
- 程序不会移动、导入、上传或读取 Markdown 文件内容；它只根据文件路径的目录结构决定打开方式。

### 系统要求

- macOS 12 或更高版本
- 已安装 Obsidian
- 已安装稳定版 Visual Studio Code
- 可用的 Swift 编译器，例如 Xcode Command Line Tools

### 下载预编译版本

在 GitHub 的 Releases 页面下载
`Markdown_Open_Router_v1.0.0_macOS_Apple_Silicon.zip`，解压后将
`Markdown Open Router.app` 拖入 `/Applications`。

该预编译版本仅支持 Apple Silicon（M 系列芯片）Mac。Intel Mac 用户可从源码构建。

该 App 尚未经过 Apple 公证。首次启动时不需要自行签名，也不要启用“允许任何来源”：
在 Finder 中按住 `Control` 点击或右键点击 App，选择“打开”，再在确认弹窗中选择“打开”。
若仍被拦截，请前往“系统设置”->“隐私与安全性”，仅对该 App 点击“仍要打开 / Open Anyway”。

### 从源码构建

```zsh
chmod +x build-app.sh
./build-app.sh
```

脚本会在 macOS 临时目录中构建并验证 `Markdown Open Router.app`，然后在终端显示其准确位置。

### 设为默认 Markdown 打开应用

1. 将 `Markdown Open Router.app` 拖入 `/Applications`。
2. 在 Finder 中选中任意 Markdown 文件。
3. 按 `Command-I`，打开“显示简介”。
4. 在“打开方式”中选择 `Markdown Open Router`。
5. 点击“全部更改…”，并在确认弹窗中选择“继续”。

此设置会将 Markdown Open Router 设为 Markdown 文件的默认打开应用。之后双击 Vault 内的文件会在 Obsidian 中打开；双击 Vault 外的文件会在 Visual Studio Code 中打开。

程序没有常规窗口；直接启动时会自动退出。这是预期行为。

## English

### Why This Exists

I wanted Markdown files to have one consistent double-click experience across an entire Mac.

Obsidian organizes files around vaults. Markdown files inside a vault belong naturally in Obsidian, while Markdown files outside a vault are often project documentation, temporary notes, or files from other code repositories that fit better in Visual Studio Code.

Obsidian can open Markdown files, but it does not provide a system-wide default double-click workflow that determines whether an arbitrary Markdown file belongs to an Obsidian vault and routes it to a different application accordingly. When Markdown files live across multiple locations on a Mac, the Finder experience is therefore not unified.

Markdown Open Router exists to solve that problem. It becomes the macOS default Markdown handler, routes files according to their location, and makes double-clicking Markdown files a reliable system-wide action.

### Routing Rules

- If any parent directory of a Markdown file contains an `.obsidian` folder, the file opens in Obsidian.
- If the file does not belong to an Obsidian vault, it opens in Visual Studio Code.
- The app does not move, import, upload, or read Markdown file contents. It only uses the directory structure of the file path to choose an application.

### Requirements

- macOS 12 or later
- Obsidian installed
- Stable Visual Studio Code installed
- A Swift compiler, such as Xcode Command Line Tools

### Download a Prebuilt App

Download `Markdown_Open_Router_v1.0.0_macOS_Apple_Silicon.zip` from the
GitHub Releases page. Unzip it, then move `Markdown Open Router.app` to
`/Applications`.

This prebuilt release supports Apple Silicon (M-series) Macs only. Intel Mac
users can build the app from source.

The app is not notarized by Apple yet. You do not need to sign it yourself or
enable apps from anywhere. On first launch, Control-click or right-click the
app in Finder, choose “Open”, then choose “Open” again in the confirmation
dialog. If macOS still blocks it, open System Settings -> Privacy & Security
and select “Open Anyway” for this app only.

### Build from Source

```zsh
chmod +x build-app.sh
./build-app.sh
```

The script builds and verifies `Markdown Open Router.app` in a macOS temporary directory, then prints its exact location.

### Set as the Default Markdown App

1. Move `Markdown Open Router.app` to `/Applications`.
2. In Finder, select any Markdown file.
3. Press `Command-I` to open Get Info.
4. Under “Open with”, choose `Markdown Open Router`.
5. Select “Change All...”, then choose “Continue” in the confirmation dialog.

This makes Markdown Open Router the default app for Markdown files. Double-clicking vault files opens them in Obsidian; double-clicking files outside a vault opens them in Visual Studio Code.

The app has no normal window and exits when launched without a Markdown file. This is expected behavior.

## License

This project is released under the [MIT License](LICENSE).
