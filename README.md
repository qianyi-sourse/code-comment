**English** | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# `code-comment` Skill

An idiomatic, multi-language AI coding skill for writing documentation and inline comments. Supports both automatic activation during code edits and explicit `/code-comment` invocation, with zero-dependency installers for Windows, macOS, and Linux.

## Features

- **Mainstream language coverage (progressive loading)**:
  - **Web / Frontend**: JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **Systems**: Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **Scripting & Dynamic**: Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **Shell / Data & Config**: Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - Includes a general fallback rubric for unlisted languages
- **Complete comments that respect existing conventions**:
  - **Auto-triggered**: automatically adds and updates doc comments and key inline comments for classes, interfaces, structs, functions, and methods added or modified in the current edit, without touching unrelated code.
  - **Explicit `/code-comment`**: run `/code-comment` (optionally with a file, directory, or symbol) to document specific targets or uncommitted changes.
  - **Style & language precedence**: follows existing project/file comment conventions and natural language first; defaults to Simplified Chinese for new files with no existing comments.
- **Multi-agent support**: works with Antigravity, the Agent Skills standard directory (`~/.agents/skills`), Claude Code, Codex, and Cursor in both global and project scopes.

## Repository Structure

```text
code-comment/
├── skills/
│   └── code-comment/
│       ├── SKILL.md
│       └── references/
│           ├── web-frontend.md
│           ├── jvm-dotnet.md
│           ├── systems.md
│           ├── scripting-dynamic.md
│           └── shell-data-config.md
├── install.ps1          # Windows (PowerShell 5.1 / 7+)
├── install.sh           # macOS / Linux (POSIX sh)
└── README*.md
```

## Installation

Clone the repository first:

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# Auto-detect installed tools and confirm interactively (copy mode by default)
.\install.ps1

# Non-interactive install to all detected tools
.\install.ps1 -Yes

# Install to specific targets (antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# Project-level install
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# Symlink / NTFS junction install (reflects git pull immediately)
.\install.ps1 -Target antigravity -Link -Yes

# Uninstall
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# Ensure execute permission if needed
chmod +x ./install.sh

# Auto-detect installed tools and confirm interactively (copy mode by default)
./install.sh

# Non-interactive install to all detected tools
./install.sh -y

# Install to specific targets (comma-separated or repeated --target)
./install.sh --target antigravity,claude -y

# Project-level install
./install.sh --scope project --project /path/to/repo --target antigravity -y

# Symlink install
./install.sh --target antigravity --link -y

# Uninstall
./install.sh --target antigravity --uninstall -y
```

## Supported Targets

| Target | Global Path (`global`) | Project Path (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> Targets resolving to the same directory in a single run are automatically deduplicated.

## Usage

- **Automatic**: edit or write code as usual; the skill automatically adds and updates idiomatic comments for touched symbols and key branches.
- **Explicit slash command**:
  - `/code-comment` — document current uncommitted changes (`git diff`) or recently edited files
  - `/code-comment src/utils/parser.ts` — document all symbols and key branches in a file
  - `/code-comment src/services/` — document all files under a directory
