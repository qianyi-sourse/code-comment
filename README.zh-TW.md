[English](./README.md) | [简体中文](./README.zh-CN.md) | **繁體中文** | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# `code-comment` Skill

跨語言、符合主流程式語言慣例的 AI 程式設計註解 Skill，支援修改程式碼時自動觸發與 `/code-comment` 顯式呼叫，內建 Windows / macOS / Linux 零相依安裝腳本。

## 特性

- **主流語言全覆蓋（按需載入）**：
  - **Web / 前端**：JavaScript (JSDoc)、TypeScript (TSDoc)、JSX/TSX、Vue、HTML、CSS/SCSS/Less
  - **JVM / .NET**：Java (Javadoc)、Kotlin (KDoc)、C# (XML Doc)
  - **系統語言**：Go (GoDoc)、Rust (Rustdoc)、C / C++ (Doxygen)
  - **腳本與動態語言**：Python (Google / NumPy / Sphinx)、PHP (PHPDoc)、Ruby (YARD)、Swift (DocC)
  - **Shell / 資料與設定**：Bash/POSIX Shell、PowerShell (Comment-Based Help)、SQL、YAML / TOML / Dockerfile
  - 未列出語言提供通用兜底規則
- **全量註解 + 尊重專案慣例**：
  - **自動觸發**：新增或修改程式碼時，自動為觸及的類別、介面、結構體、函式、方法補齊文件註解與關鍵行內註解，不更動無關舊程式碼。
  - **顯式呼叫**：輸入 `/code-comment`（可附檔案路徑、目錄或符號名稱）對指定範圍或目前未提交變更集中補全註解。
  - **風格與自然語言優先**：優先遵循目前檔案／專案既有註解風格與自然語言；全新檔案或無既有註解時預設使用簡體中文。
- **多 Agent 適配**：支援 Antigravity、Agent Skills 通用目錄（`~/.agents/skills`）、Claude Code、Codex、Cursor，支援全域與專案層級安裝。

## 目錄結構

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

## 安裝方法

先複製本儲存庫：

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# 自動偵測本機已安裝工具並互動確認（預設複製安裝）
.\install.ps1

# 非互動一鍵安裝到自動偵測的全部工具
.\install.ps1 -Yes

# 指定目標工具（可選：antigravity, agents, claude, codex, cursor, all）
.\install.ps1 -Target antigravity,claude -Yes

# 專案層級安裝（安裝到指定專案的 .agents/skills/ 等目錄）
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# 符號連結／目錄聯接安裝（便於 git pull 後即時生效）
.\install.ps1 -Target antigravity -Link -Yes

# 移除安裝
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# 首次執行若無執行權限
chmod +x ./install.sh

# 自動偵測本機已安裝工具並互動確認（預設複製安裝）
./install.sh

# 非互動一鍵安裝到自動偵測的全部工具
./install.sh -y

# 指定目標工具（支援逗號分隔或重複 --target）
./install.sh --target antigravity,claude -y

# 專案層級安裝
./install.sh --scope project --project /path/to/repo --target antigravity -y

# 符號連結安裝
./install.sh --target antigravity --link -y

# 移除安裝
./install.sh --target antigravity --uninstall -y
```

## 支援的目標路徑

| Target | 全域路徑 (`global`) | 專案層級路徑 (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> 同一次安裝中對應到相同目錄的目標會自動去重。

## 使用方式

- **自動生效**：正常請 AI 撰寫或修改程式碼時，Skill 會依語言習慣自動補充與更新註解。
- **顯式呼叫**：
  - `/code-comment` — 為目前未提交更動（`git diff`）或剛修改的檔案補全註解
  - `/code-comment src/utils/parser.ts` — 為指定檔案補全全部符號的文件與關鍵行內註解
  - `/code-comment src/services/` — 為指定目錄補全註解
