[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | **Español** | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# Skill `code-comment`

Una skill multilingüe para agentes de programación con IA que genera y actualiza comentarios de documentación e internos siguiendo las convenciones idiomáticas de cada lenguaje. Admite activación automática al editar código e invocación explícita con `/code-comment`, junto con instaladores sin dependencias para Windows, macOS y Linux.

## Características

- **Cobertura de lenguajes principales (carga progresiva bajo demanda)**:
  - **Web / Frontend**: JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **Sistemas**: Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **Scripting y dinámicos**: Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **Shell / Datos y configuración**: Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - Incluye una regla de respaldo general para lenguajes no listados
- **Comentarios completos respetando las convenciones del proyecto**:
  - **Activación automática**: añade y actualiza automáticamente comentarios de documentación y comentarios internos clave para clases, interfaces, estructuras, funciones y métodos añadidos o modificados, sin tocar el código no relacionado.
  - **Invocación explícita `/code-comment`**: ejecuta `/code-comment` (opcionalmente con un archivo, directorio o símbolo) para documentar objetivos concretos o cambios sin confirmar.
  - **Prioridad de estilo e idioma**: respeta primero el estilo y el idioma natural de los comentarios existentes en el archivo o proyecto; en archivos nuevos sin comentarios previos usa chino simplificado por defecto.
- **Compatibilidad multiagente**: funciona con Antigravity, el directorio estándar de Agent Skills (`~/.agents/skills`), Claude Code, Codex y Cursor, tanto a nivel global como de proyecto.

## Estructura del repositorio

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

## Instalación

Clona primero el repositorio:

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# Detecta automáticamente las herramientas instaladas y pide confirmación (copia por defecto)
.\install.ps1

# Instalación no interactiva en todas las herramientas detectadas
.\install.ps1 -Yes

# Instalar en destinos concretos (antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# Instalación a nivel de proyecto
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# Instalación mediante enlace simbólico / NTFS junction (refleja git pull al instante)
.\install.ps1 -Target antigravity -Link -Yes

# Desinstalar
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# Asegúrate de tener permiso de ejecución si hace falta
chmod +x ./install.sh

# Detecta automáticamente las herramientas instaladas y pide confirmación (copia por defecto)
./install.sh

# Instalación no interactiva en todas las herramientas detectadas
./install.sh -y

# Instalar en destinos concretos (separados por comas o repitiendo --target)
./install.sh --target antigravity,claude -y

# Instalación a nivel de proyecto
./install.sh --scope project --project /path/to/repo --target antigravity -y

# Instalación mediante enlace simbólico
./install.sh --target antigravity --link -y

# Desinstalar
./install.sh --target antigravity --uninstall -y
```

## Destinos compatibles

| Target | Ruta global (`global`) | Ruta de proyecto (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> Los destinos que apuntan al mismo directorio en una sola ejecución se deduplican automáticamente.

## Uso

- **Automático**: edita o escribe código con normalidad; la skill añade y actualiza automáticamente los comentarios idiomáticos de los símbolos y ramas modificados.
- **Comando explícito**:
  - `/code-comment` — documenta los cambios sin confirmar (`git diff`) o los archivos editados recientemente
  - `/code-comment src/utils/parser.ts` — documenta todos los símbolos y ramas clave de un archivo
  - `/code-comment src/services/` — documenta todos los archivos dentro de un directorio
