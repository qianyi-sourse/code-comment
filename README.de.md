[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | **Deutsch** | [Русский](./README.ru.md) | [Português](./README.pt.md)

# `code-comment` Skill

Ein mehrsprachiger KI-Coding-Skill für idiomatische Dokumentations- und Inline-Kommentare passend zur jeweiligen Programmiersprache. Unterstützt sowohl die automatische Aktivierung bei Code-Änderungen als auch den expliziten Aufruf über `/code-comment` – inklusive abhängigkeitsfreier Installationsskripte für Windows, macOS und Linux.

## Funktionen

- **Abdeckung gängiger Programmiersprachen (bedarfsorientiertes Nachladen)**:
  - **Web / Frontend**: JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **Systemsprachen**: Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **Skript- & dynamische Sprachen**: Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **Shell / Daten & Konfiguration**: Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - Enthält eine allgemeine Fallback-Regel für nicht aufgeführte Sprachen
- **Vollständige Kommentare unter Wahrung bestehender Konventionen**:
  - **Automatische Auslösung**: ergänzt und aktualisiert Dokumentations- sowie wichtige Inline-Kommentare für alle neu hinzugefügten oder geänderten Klassen, Schnittstellen, Strukturen, Funktionen und Methoden, ohne unbeteiligten Code zu verändern.
  - **Expliziter Aufruf `/code-comment`**: mit `/code-comment` (optional mit Datei, Verzeichnis oder Symbol) gezielt ausgewählte Bereiche oder noch nicht committete Änderungen kommentieren.
  - **Priorität für Stil und Sprache**: folgt zuerst den bestehenden Kommentar-Konventionen und der natürlichen Sprache der Datei bzw. des Projekts; bei neuen Dateien ohne bestehende Kommentare wird standardmäßig vereinfachtes Chinesisch verwendet.
- **Multi-Agent-Unterstützung**: kompatibel mit Antigravity, dem Agent-Skills-Standardverzeichnis (`~/.agents/skills`), Claude Code, Codex und Cursor – sowohl global als auch projektbezogen.

## Verzeichnisstruktur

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

Repository zunächst klonen:

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# Installierte Tools automatisch erkennen und interaktiv bestätigen (Standard: Kopie)
.\install.ps1

# Nicht-interaktive Installation für alle erkannten Tools
.\install.ps1 -Yes

# Bestimmte Ziele auswählen (antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# Projektbezogene Installation
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# Symlink- / NTFS-Junction-Installation (übernimmt git pull sofort)
.\install.ps1 -Target antigravity -Link -Yes

# Deinstallation
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# Bei Bedarf Ausführungsrechte setzen
chmod +x ./install.sh

# Installierte Tools automatisch erkennen und interaktiv bestätigen (Standard: Kopie)
./install.sh

# Nicht-interaktive Installation für alle erkannten Tools
./install.sh -y

# Bestimmte Ziele auswählen (kommagetrennt oder mehrfach mit --target)
./install.sh --target antigravity,claude -y

# Projektbezogene Installation
./install.sh --scope project --project /path/to/repo --target antigravity -y

# Symlink-Installation
./install.sh --target antigravity --link -y

# Deinstallation
./install.sh --target antigravity --uninstall -y
```

## Unterstützte Ziele

| Target | Globaler Pfad (`global`) | Projektpfad (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> Ziele, die innerhalb eines Laufs auf denselben Pfad zeigen, werden automatisch dedupliziert.

## Verwendung

- **Automatisch**: Code wie gewohnt schreiben oder ändern; der Skill ergänzt und aktualisiert idiomatische Kommentare für geänderte Symbole und wichtige Verzweigungen automatisch.
- **Expliziter Slash-Befehl**:
  - `/code-comment` — kommentiert aktuelle uncommittete Änderungen (`git diff`) oder zuletzt bearbeitete Dateien
  - `/code-comment src/utils/parser.ts` — kommentiert alle Symbole und wichtigen Verzweigungen einer Datei
  - `/code-comment src/services/` — kommentiert alle Dateien in einem Verzeichnis
