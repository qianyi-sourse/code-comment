[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | **Português**

# Skill `code-comment`

Uma skill multilíngue para agentes de programação com IA que escreve e atualiza comentários de documentação e comentários internos seguindo as convenções idiomáticas de cada linguagem. Suporta ativação automática ao editar código e chamada explícita via `/code-comment`, com instaladores sem dependências para Windows, macOS e Linux.

## Recursos

- **Cobertura das principais linguagens (carregamento progressivo sob demanda)**:
  - **Web / Frontend**: JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **Sistemas**: Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **Scripting e dinâmicas**: Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **Shell / Dados e configuração**: Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - Inclui uma regra genérica de fallback para linguagens não listadas
- **Comentários completos respeitando as convenções do projeto**:
  - **Ativação automática**: adiciona e atualiza automaticamente comentários de documentação e comentários internos essenciais para classes, interfaces, structs, funções e métodos adicionados ou alterados, sem mexer em código não relacionado.
  - **Chamada explícita `/code-comment`**: execute `/code-comment` (opcionalmente indicando arquivo, diretório ou símbolo) para documentar alvos específicos ou alterações não commitadas.
  - **Prioridade de estilo e idioma**: segue primeiro o estilo e o idioma natural dos comentários já presentes no arquivo ou projeto; em arquivos novos sem comentários prévios, usa chinês simplificado por padrão.
- **Compatibilidade multiagente**: funciona com Antigravity, o diretório padrão de Agent Skills (`~/.agents/skills`), Claude Code, Codex e Cursor, tanto em escopo global quanto por projeto.

## Estrutura do repositório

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

## Instalação

Primeiro, clone o repositório:

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# Detecta automaticamente as ferramentas instaladas e pede confirmação (cópia por padrão)
.\install.ps1

# Instalação não interativa em todas as ferramentas detectadas
.\install.ps1 -Yes

# Instalar em alvos específicos (antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# Instalação em nível de projeto
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# Instalação por link simbólico / NTFS junction (reflete git pull imediatamente)
.\install.ps1 -Target antigravity -Link -Yes

# Desinstalar
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# Garanta permissão de execução se necessário
chmod +x ./install.sh

# Detecta automaticamente as ferramentas instaladas e pede confirmação (cópia por padrão)
./install.sh

# Instalação não interativa em todas as ferramentas detectadas
./install.sh -y

# Instalar em alvos específicos (separados por vírgula ou repetindo --target)
./install.sh --target antigravity,claude -y

# Instalação em nível de projeto
./install.sh --scope project --project /path/to/repo --target antigravity -y

# Instalação por link simbólico
./install.sh --target antigravity --link -y

# Desinstalar
./install.sh --target antigravity --uninstall -y
```

## Alvos suportados

| Target | Caminho global (`global`) | Caminho do projeto (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> Alvos que apontam para o mesmo diretório em uma única execução são deduplicados automaticamente.

## Uso

- **Automático**: escreva ou edite código normalmente; a skill adiciona e atualiza automaticamente comentários idiomáticos nos símbolos e desvios modificados.
- **Comando slash explícito**:
  - `/code-comment` — documenta alterações não commitadas (`git diff`) ou arquivos editados recentemente
  - `/code-comment src/utils/parser.ts` — documenta todos os símbolos e ramificações importantes de um arquivo
  - `/code-comment src/services/` — documenta todos os arquivos dentro de um diretório
