[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | **Русский** | [Português](./README.pt.md)

# Skill `code-comment`

Мультиязычный навык (Skill) для ИИ-ассистентов программирования, который пишет и обновляет идиоматичные документационные и строчные комментарии в соответствии со стандартами каждого языка. Поддерживает автоматическое срабатывание при правке кода и явный вызов через `/code-comment`, а также поставляется с установщиками без внешних зависимостей для Windows, macOS и Linux.

## Возможности

- **Поддержка основных языков (поэтапная загрузка по требованию)**:
  - **Web / Frontend**: JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **Системные языки**: Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **Скриптовые и динамические языки**: Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **Shell / Данные и конфиги**: Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - Включает универсальное резервное правило для остальных языков
- **Полные комментарии с учётом соглашений проекта**:
  - **Автоматическое срабатывание**: при добавлении или изменении кода автоматически добавляет и обновляет документационные и ключевые строчные комментарии для затронутых классов, интерфейсов, структур, функций и методов, не затрагивая посторонний код.
  - **Явный вызов `/code-comment`**: выполните `/code-comment` (опционально указав файл, каталог или символ), чтобы задокументировать выбранную область или незакоммиченные изменения.
  - **Приоритет стиля и языка**: в первую очередь соблюдает стиль и естественный язык существующих комментариев в файле или проекте; для новых файлов без комментариев по умолчанию используется упрощённый китайский.
- **Поддержка разных агентов**: работает с Antigravity, стандартным каталогом Agent Skills (`~/.agents/skills`), Claude Code, Codex и Cursor — как глобально, так и на уровне проекта.

## Структура репозитория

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

## Установка

Сначала клонируйте репозиторий:

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# Автопоиск установленных инструментов и интерактивное подтверждение (по умолчанию копирование)
.\install.ps1

# Неинтерактивная установка для всех обнаруженных инструментов
.\install.ps1 -Yes

# Установка для выбранных целей (antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# Установка на уровне проекта
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# Установка через символическую ссылку / NTFS junction (изменения после git pull применяются сразу)
.\install.ps1 -Target antigravity -Link -Yes

# Удаление
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# При необходимости выдайте права на выполнение
chmod +x ./install.sh

# Автопоиск установленных инструментов и интерактивное подтверждение (по умолчанию копирование)
./install.sh

# Неинтерактивная установка для всех обнаруженных инструментов
./install.sh -y

# Установка для выбранных целей (через запятую или повторным --target)
./install.sh --target antigravity,claude -y

# Установка на уровне проекта
./install.sh --scope project --project /path/to/repo --target antigravity -y

# Установка через символическую ссылку
./install.sh --target antigravity --link -y

# Удаление
./install.sh --target antigravity --uninstall -y
```

## Поддерживаемые цели

| Target | Глобальный путь (`global`) | Путь в проекте (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> Цели, указывающие на один и тот же каталог в рамках одного запуска, автоматически дедуплицируются.

## Использование

- **Автоматически**: пишите или редактируйте код как обычно — навык сам дополнит и обновит идиоматичные комментарии для изменённых символов и ключевых веток.
- **Явная slash-команда**:
  - `/code-comment` — прокомментировать текущие незакоммиченные изменения (`git diff`) или недавно отредактированные файлы
  - `/code-comment src/utils/parser.ts` — прокомментировать все символы и ключевые ветки в указанном файле
  - `/code-comment src/services/` — прокомментировать все файлы в указанном каталоге
