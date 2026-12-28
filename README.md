# Homebrew Tap

Homebrew formulae for tools by [Helge Sverre](https://github.com/HelgeSverre).

## Install

```shell
brew tap helgesverre/tap
```

## Available Formulae

| Formula | Description | Install |
|---------|-------------|---------|
| [ardvark](https://ardvark.no) | Crawler and indexer for ARD (Agentic Resource Discovery) ai-catalog.json documents | `brew install helgesverre/tap/ardvark` |
| [dbdump](https://github.com/helgesverre/dbdump) | Intelligent MySQL database dumping tool | `brew install helgesverre/tap/dbdump` |
| [dev](https://github.com/HelgeSverre/dev) | Zero-setup command discovery and launcher for software projects | `brew install helgesverre/tap/dev` |
| [diskfull](https://github.com/HelgeSverre/diskfull) | Shows where your disk space went and what is safe to delete | `brew install helgesverre/tap/diskfull` |
| [fedit](https://github.com/HelgeSverre/fedit) | A small terminal text editor written in F# | `brew install helgesverre/tap/fedit` |
| [files](https://github.com/HelgeSverre/files) | Fast, git-aware directory tree for your terminal | `brew install helgesverre/tap/files` |
| [glue](https://getglue.dev) | Terminal-native coding agent | `brew install helgesverre/tap/glue` |
| [jake](https://www.jakefile.dev/) | Modern command runner with dependency tracking, built with Zig | `brew install helgesverre/tap/jake` |
| [nvmr](https://github.com/HelgeSverre/nvmr) | Native drop-in replacement for nvm | `brew install helgesverre/tap/nvmr` |
| [sema-lang](https://sema-lang.com) | Sema — a Lisp dialect with first-class LLM primitives | `brew install helgesverre/tap/sema-lang` |
| [sourcefour](https://github.com/HelgeSverre/sourcefour) | A fast, native Git history browser you launch from your terminal | `brew install helgesverre/tap/sourcefour` |
| [speak](https://github.com/HelgeSverre/speak) | Offline text-to-speech with the command-line surface of macOS say | `brew install helgesverre/tap/speak` |
| [sql-splitter](https://github.com/helgesverre/sql-splitter) | High-performance CLI tool for splitting large SQL dump files into individual table files | `brew install helgesverre/tap/sql-splitter` |
| [strek](https://github.com/HelgeSverre/strek) | Native vector editor for logos and icons | `brew install helgesverre/tap/strek` |
| [token](https://token-editor.com) | A fast, minimal multi-cursor text editor with syntax highlighting | `brew install helgesverre/tap/token` |

## Available Casks

| Cask | Description | Install |
|------|-------------|---------|
| [borderline](https://github.com/HelgeSverre/borderline) | Lightweight macOS menu bar utility for adding colored borders around windows | `brew install --cask helgesverre/tap/borderline` |
| [clickmore](https://github.com/HelgeSverre/clickmore) | Floating trigger that clicks multiple screen positions in sequence | `brew install --cask helgesverre/tap/clickmore` |
| [fence](https://github.com/HelgeSverre/fence) | Desktop Markdown editor with live preview, built with Elm and Electron | `brew install --cask helgesverre/tap/fence` |
| [helge-launcher](https://github.com/HelgeSverre/helge-launcher) | Keyboard launcher for apps, CleanShot, clipboard, snippets, 1Password and AI | `brew install --cask helgesverre/tap/helge-launcher` |
| [helge-terminal](https://github.com/HelgeSverre/terminal) | Native terminal with split panes, Obel Mono, and Metal rendering | `brew install --cask helgesverre/tap/helge-terminal` |
| [malm](https://github.com/HelgeSverre/malm) | Apple Silicon Metal 3 inference engine and menubar chat app for Qwen4-35B-A3B | `brew install --cask helgesverre/tap/malm` |
| [sourcefour](https://github.com/HelgeSverre/sourcefour) | Fast, native Git history browser you launch from your terminal | `brew install --cask helgesverre/tap/sourcefour` |
| [zest](https://github.com/HelgeSverre/zest) | Fast native file browser with background indexing | `brew install --cask helgesverre/tap/zest` |

## Usage

```shell
# Install a formula
brew install helgesverre/tap/<formula-name>

# Install an app (cask)
brew install --cask helgesverre/tap/<cask-name>

# Update to latest version
brew update && brew upgrade helgesverre/tap/<formula-name>
```

## How It Works

Most formulae and casks are updated by their project's release workflow when a version is tagged. Signed app downloads for private projects can be published as versioned releases in this tap.
