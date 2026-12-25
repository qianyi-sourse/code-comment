[English](./README.md) | **简体中文** | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# `code-comment` Skill

跨语言、符合主流语言惯例的 AI 编程注释 Skill，支持改代码时自动触发与 `/code-comment` 显式调用，内置 Windows / macOS / Linux 零依赖安装脚本。

## 特性

- **主流语言全覆盖（按需加载）**：
  - **Web / 前端**：JavaScript (JSDoc)、TypeScript (TSDoc)、JSX/TSX、Vue、HTML、CSS/SCSS/Less
  - **JVM / .NET**：Java (Javadoc)、Kotlin (KDoc)、C# (XML Doc)
  - **系统语言**：Go (GoDoc)、Rust (Rustdoc)、C / C++ (Doxygen)
  - **脚本与动态语言**：Python (Google / NumPy / Sphinx)、PHP (PHPDoc)、Ruby (YARD)、Swift (DocC)
  - **Shell / 数据与配置**：Bash/POSIX Shell、PowerShell (Comment-Based Help)、SQL、YAML / TOML / Dockerfile
  - 未列出语言提供通用兜底规则
- **全量注释 + 尊重项目惯例**：
  - **自动触发**：新增或修改代码时，自动为触碰到的类、接口、结构体、函数、方法补齐文档注释与关键行内注释，不改动无关旧代码。
  - **显式调用**：输入 `/code-comment`（可附文件路径、目录或符号名）对指定范围或当前未提交变更集中补全注释。
  - **风格与自然语言优先**：优先遵循当前文件/项目既有注释风格与自然语言；新文件或无既有注释时默认使用简体中文。
- **多 Agent 适配**：支持 Antigravity、Agent Skills 通用目录（`~/.agents/skills`）、Claude Code、Codex、Cursor，支持全局与项目级安装。

## 目录结构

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

## 安装方法

先克隆本仓库：

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# 自动探测本机已安装工具并交互确认（默认复制安装）
.\install.ps1

# 非交互一键安装到自动探测的全部工具
.\install.ps1 -Yes

# 指定目标工具（可选：antigravity, agents, claude, codex, cursor, all）
.\install.ps1 -Target antigravity,claude -Yes

# 项目级安装（安装到指定项目的 .agents/skills/ 等目录）
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# 软链接/目录联接安装（便于 git pull 后实时生效）
.\install.ps1 -Target antigravity -Link -Yes

# 卸载
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# 首次运行如无执行权限
chmod +x ./install.sh

# 自动探测本机已安装工具并交互确认（默认复制安装）
./install.sh

# 非交互一键安装到自动探测的全部工具
./install.sh -y

# 指定目标工具（支持逗号分隔或重复 --target）
./install.sh --target antigravity,claude -y

# 项目级安装
./install.sh --scope project --project /path/to/repo --target antigravity -y

# 软链接安装
./install.sh --target antigravity --link -y

# 卸载
./install.sh --target antigravity --uninstall -y
```

## 支持的目标路径

| Target | 全局路径 (`global`) | 项目级路径 (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> 同一次安装中映射到相同目录的目标会自动去重。

## 使用方式

- **自动生效**：正常让 AI 编写或修改代码时，Skill 会按语言习惯自动补充与更新注释。
- **显式调用**：
  - `/code-comment` — 为当前未提交改动（`git diff`）或刚修改的文件补全注释
  - `/code-comment src/utils/parser.ts` — 为指定文件补全全部符号的文档与关键行内注释
  - `/code-comment src/services/` — 为指定目录补全注释
