<div align="center">

# 🍺 Homebrew Tools

### _A curated collection of developer-focused Homebrew formulae_

[![Homebrew](https://img.shields.io/badge/Homebrew-Tap-FBB040?style=for-the-badge&logo=homebrew&logoColor=white)](https://brew.sh)
[![macOS](https://img.shields.io/badge/macOS-Compatible-000000?style=for-the-badge&logo=apple&logoColor=white)](https://www.apple.com/macos/)
[![License: MIT](https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge)](LICENSE)

<br>

> **Power up your Mac developer workflow** with tools that automate the tedious stuff ⚡

---

</div>

## 📦 Available Formulae

| Formula | Description | Version |
|:--------|:------------|:-------:|
| 🛡️ [**tm-exclusions**](https://github.com/qveys/tm-exclusions) | macOS Time Machine exclusion manager for developer machines | [latest](https://github.com/qveys/tm-exclusions/releases/latest) |

<br>

## 🚀 Quick Start

### 1️⃣ &nbsp; Tap the repository

```bash
brew tap qveys/tools
```

### 2️⃣ &nbsp; Install a formula

```bash
brew install tm-exclusions
```

### 3️⃣ &nbsp; You're all set! 🎉

```bash
tm-exclusions --help
```

<br>

## 🔄 How It Works

```mermaid
graph LR
    A["🍺 <b>brew tap</b><br/>qveys/tools"] --> B["📥 <b>brew install</b><br/>tm-exclusions"]
    B --> C["⚙️ <b>Formula</b><br/>downloads & builds"]
    C --> D["✅ <b>Ready!</b><br/>tool on your PATH"]

    style A fill:#FBB040,stroke:#F59E0B,color:#000,stroke-width:2px
    style B fill:#3B82F6,stroke:#2563EB,color:#fff,stroke-width:2px
    style C fill:#8B5CF6,stroke:#7C3AED,color:#fff,stroke-width:2px
    style D fill:#22C55E,stroke:#16A34A,color:#fff,stroke-width:2px
```

<br>

## 🛡️ tm-exclusions — Spotlight

> _Automatically excludes regenerable content from Time Machine backups so you reclaim backup space safely._

### 🎯 What It Does

```mermaid
graph TD
    TM["🖥️ <b>Your Mac</b>"]
    TM --> S["🔍 <b>Scan</b><br/>Finds caches, build artifacts,<br/>node_modules, .venv, etc."]
    S --> E["🚫 <b>Exclude</b><br/>Marks them via tmutil"]
    E --> R["💾 <b>Result</b><br/>Smaller, faster backups!"]

    style TM fill:#1E293B,stroke:#334155,color:#fff,stroke-width:2px
    style S fill:#3B82F6,stroke:#2563EB,color:#fff,stroke-width:2px
    style E fill:#EF4444,stroke:#DC2626,color:#fff,stroke-width:2px
    style R fill:#22C55E,stroke:#16A34A,color:#fff,stroke-width:2px
```

### 🌐 Supported Ecosystems

<table>
<tr>
<td>

| Ecosystem | Coverage |
|:----------|:---------|
| 🟢 **Node.js** | npm, yarn, pnpm caches, `node_modules` |
| 🐍 **Python** | pip cache, virtualenvs, `__pycache__` |
| 🦀 **Rust** | Cargo registry/git, `target` |
| 🐹 **Go** | Module cache, build cache |
| ☕ **Java/JVM** | Gradle, Maven caches |

</td>
<td>

| Ecosystem | Coverage |
|:----------|:---------|
| 🐳 **Docker** | Docker Desktop local data |
| 🔨 **Xcode** | DerivedData, Archives, Simulator |
| 🍺 **Homebrew** | Download cache |
| 🤖 **AI/LLM** | HuggingFace, Ollama, LM Studio |
| 🏗️ **Build artifacts** | `dist`, `.next`, `.turbo`, `Pods` |

</td>
</tr>
</table>

### ⚡ Common Commands

```bash
tm-exclusions              # 🔄 Apply all exclusions
tm-exclusions --dry-run    # 👀 Preview without changes
tm-exclusions --report-only # 📊 Audit current status
tm-exclusions --uninstall  # 🗑️ Remove exclusions
tm-exclusions --quiet      # 🤫 Silent mode (great for cron)
```

<br>

## 🔧 Updating Formulae

```bash
# Update the tap
brew update

# Upgrade installed formulae
brew upgrade tm-exclusions
```

<br>

## 🗺️ Repository Structure

```
homebrew-tools/
├── 📄 README.md            ← You are here!
├── ⚖️ LICENSE
└── 🧪 Formula/
    └── tm-exclusions.rb    ← Homebrew formula definition
```

<br>

## 📊 Tap Overview

```mermaid
pie title Formulae by Category
    "🛡️ Backup & Recovery" : 1
```

<br>

## 🤝 Contributing

Have a tool that would fit this tap? Contributions are welcome!

1. 🍴 **Fork** this repository
2. 🌿 **Create** a branch (`git checkout -b add-my-tool`)
3. 🧪 **Add** your formula to `Formula/`
4. ✅ **Test** with `brew install --build-from-source Formula/my-tool.rb`
5. 📬 **Open** a Pull Request

<br>

## 📝 License

This project is licensed under the **MIT License** — see individual formula repositories for their respective licenses.

<div align="center">

---

**Made with ❤️ by [Quentin Veys](https://github.com/qveys)**

_If this tap helps your workflow, consider giving it a_ ⭐

</div>
