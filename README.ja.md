[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | **日本語** | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# `code-comment` Skill

主要プログラミング言語の慣例に沿ったドキュメントコメントおよびインラインコメントを生成・更新する AI コーディング用 Skill です。コード編集時の自動適用と `/code-comment` による明示的な呼び出しの両方に対応し、Windows / macOS / Linux 向けの依存関係ゼロのインストールスクリプトを備えています。

## 主な特徴

- **主要言語を網羅（オンデマンド読み込み）**:
  - **Web / フロントエンド**: JavaScript (JSDoc)、TypeScript (TSDoc)、JSX/TSX、Vue、HTML、CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc)、Kotlin (KDoc)、C# (XML Doc)
  - **システム言語**: Go (GoDoc)、Rust (Rustdoc)、C / C++ (Doxygen)
  - **スクリプト・動的言語**: Python (Google / NumPy / Sphinx)、PHP (PHPDoc)、Ruby (YARD)、Swift (DocC)
  - **シェル・データ・設定**: Bash/POSIX Shell、PowerShell (Comment-Based Help)、SQL、YAML / TOML / Dockerfile
  - 上記以外の言語にも対応する汎用フォールバック規約を内蔵
- **網羅的なコメント + 既存規約の尊重**:
  - **自動トリガー**: コードの追加・変更時に、対象となるクラス・インターフェース・構造体・関数・メソッドのドキュメントコメントと重要なインラインコメントを自動補完・更新し、無関係な既存コードには触れません。
  - **明示的呼び出し**: `/code-comment`（ファイル・ディレクトリ・シンボル指定可）で指定範囲や未コミットの変更にまとめてコメントを追加できます。
  - **スタイルと言語の優先順位**: 現在のファイルやプロジェクト既存のコメント形式・自然言語を優先し、新規ファイルで既存コメントがない場合はデフォルトで簡体字中国語を使用します。
- **マルチエージェント対応**: Antigravity、Agent Skills 標準ディレクトリ（`~/.agents/skills`）、Claude Code、Codex、Cursor のグローバル／プロジェクト単位のインストールに対応しています。

## ディレクトリ構成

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

## インストール方法

まずリポジトリをクローンします：

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# インストール済みツールを自動検出し、対話形式で確認（デフォルトはコピー）
.\install.ps1

# 検出されたすべてのツールへ非対話で一括インストール
.\install.ps1 -Yes

# 対象ツールを指定（antigravity, agents, claude, codex, cursor, all）
.\install.ps1 -Target antigravity,claude -Yes

# プロジェクト単位でインストール
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# シンボリックリンク / NTFS ジャンクションでインストール（git pull が即時反映）
.\install.ps1 -Target antigravity -Link -Yes

# アンインストール
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# 必要に応じて実行権限を付与
chmod +x ./install.sh

# インストール済みツールを自動検出し、対話形式で確認（デフォルトはコピー）
./install.sh

# 検出されたすべてのツールへ非対話で一括インストール
./install.sh -y

# 対象ツールを指定（カンマ区切り、または --target を複数指定）
./install.sh --target antigravity,claude -y

# プロジェクト単位でインストール
./install.sh --scope project --project /path/to/repo --target antigravity -y

# シンボリックリンクでインストール
./install.sh --target antigravity --link -y

# アンインストール
./install.sh --target antigravity --uninstall -y
```

## 対応ターゲットと配置パス

| Target | グローバルパス (`global`) | プロジェクトパス (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> 1 回の実行で同じパスに解決されるターゲットは自動的に重複排除されます。

## 使い方

- **自動適用**: 通常どおり AI にコード作成・修正を依頼すると、変更箇所に対して各言語の慣例に沿ったコメントを自動で追加・更新します。
- **スラッシュコマンドによる明示的呼び出し**:
  - `/code-comment` — 未コミットの変更（`git diff`）または直前に編集したファイルにコメントを補完
  - `/code-comment src/utils/parser.ts` — 指定ファイル内の全シンボルと重要分岐にコメントを補完
  - `/code-comment src/services/` — 指定ディレクトリ配下のファイルにコメントを補完
