[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | **Français** | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# Skill `code-comment`

Une skill multilingue pour assistants de codage IA permettant de rédiger et mettre à jour des commentaires de documentation et des commentaires internes idiomatiques selon chaque langage. Elle prend en charge l'activation automatique lors de l'édition de code et l'appel explicite via `/code-comment`, avec des scripts d'installation sans dépendance pour Windows, macOS et Linux.

## Fonctionnalités

- **Couverture des langages majeurs (chargement progressif à la demande)** :
  - **Web / Frontend** : JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET** : Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **Systèmes** : Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **Scripts et langages dynamiques** : Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **Shell / Données et configuration** : Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - Inclut une règle générique de repli pour les langages non listés
- **Commentaires complets respectant les conventions existantes** :
  - **Déclenchement automatique** : ajoute et met à jour les commentaires de documentation et les commentaires internes clés pour chaque classe, interface, structure, fonction et méthode ajoutée ou modifiée, sans toucher au code hors périmètre.
  - **Appel explicite `/code-comment`** : exécutez `/code-comment` (avec un fichier, un dossier ou un symbole en option) pour documenter une cible précise ou les modifications non validées.
  - **Priorité de style et de langue** : respecte d'abord le style et la langue naturelle déjà présents dans le fichier ou le projet ; utilise le chinois simplifié par défaut pour les nouveaux fichiers sans commentaires existants.
- **Compatibilité multi-agents** : compatible avec Antigravity, le répertoire standard Agent Skills (`~/.agents/skills`), Claude Code, Codex et Cursor, en portée globale ou projet.

## Structure du dépôt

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

Clonez d'abord le dépôt :

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# Détecte automatiquement les outils installés et demande confirmation (copie par défaut)
.\install.ps1

# Installation non interactive sur tous les outils détectés
.\install.ps1 -Yes

# Installer sur des cibles précises (antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# Installation au niveau du projet
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# Installation par lien symbolique / jonction NTFS (reflète git pull immédiatement)
.\install.ps1 -Target antigravity -Link -Yes

# Désinstallation
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# Ajoutez le droit d'exécution si nécessaire
chmod +x ./install.sh

# Détecte automatiquement les outils installés et demande confirmation (copie par défaut)
./install.sh

# Installation non interactive sur tous les outils détectés
./install.sh -y

# Installer sur des cibles précises (séparées par des virgules ou via plusieurs --target)
./install.sh --target antigravity,claude -y

# Installation au niveau du projet
./install.sh --scope project --project /path/to/repo --target antigravity -y

# Installation par lien symbolique
./install.sh --target antigravity --link -y

# Désinstallation
./install.sh --target antigravity --uninstall -y
```

## Cibles prises en charge

| Target | Chemin global (`global`) | Chemin projet (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> Les cibles pointant vers un même répertoire lors d'une exécution sont dédupliquées automatiquement.

## Utilisation

- **Automatique** : écrivez ou modifiez du code normalement ; la skill complète et met à jour automatiquement les commentaires idiomatiques des symboles et branches touchés.
- **Commande slash explicite** :
  - `/code-comment` — documente les modifications en cours (`git diff`) ou les fichiers récemment édités
  - `/code-comment src/utils/parser.ts` — documente tous les symboles et branches clés d'un fichier
  - `/code-comment src/services/` — documente tous les fichiers d'un répertoire
