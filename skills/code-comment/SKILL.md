---
name: code-comment
description: >-
  Idiomatic multi-language code commenting for code edits and explicit /code-comment requests.
  Automatically applies whenever adding or modifying code across mainstream programming languages,
  or when invoked via /code-comment to document specific files, modules, or recent changes.
---

# Code Comment (`/code-comment`)

Write idiomatic, accurate documentation comments and key inline comments matched to each file's programming language and existing project conventions.

## Workflow

1. **Determine scope**
   - **Auto-triggered during code edits**: cover every class, interface, struct, enum, function, method, and non-trivial logic block added or modified in the current task. Leave untouched code unchanged.
   - **Explicit `/code-comment [target]`**:
     - If the user names files, directories, or symbols, cover all symbols in that target.
     - If no target is given, inspect current uncommitted changes (`git diff`) or recently edited files in the conversation; if none exist, ask which files to document.

2. **Identify language and load reference**
   - Detect the language from file extension, shebang, or syntax. For multi-language files (`.vue`, `.html`, `.tsx`, `.jsx`), load every matching language section.
   - Read the matching file in [references/](./references/) using the routing table below before writing comments.
   - For languages outside the table, follow the **Unlisted Language Fallback** section.

3. **Detect project conventions (precedence order)**
   - **Natural language**: match the dominant comment language already used in the current file or neighboring files in the same module. For new files or files without existing comments, default to **Simplified Chinese (简体中文)**.
   - **Comment style**: when the current file or repository already establishes a specific convention (for example, NumPy/Sphinx docstrings in Python, `\param` instead of `@param` in Doxygen, or project linter rules), follow that convention. Otherwise use the default convention in the loaded reference file.

4. **Write and update comments**
   - Add complete doc comments to every in-scope class, type/interface/struct, function, and method, covering summary, parameters, return value, and thrown exceptions/errors per language idiom.
   - When modifying an existing symbol, update its doc comment so parameter names, types, behavior, and error conditions match the new implementation.
   - Add concise inline comments inside function bodies for key branches, boundary conditions, non-obvious invariants, workarounds, and business rules—explain **why** or state the rule rather than echoing obvious syntax.

5. **Verify completion**
   - Every in-scope symbol has a complete, idiomatic doc comment matching the language reference and project natural language.
   - Comment syntax is valid for the target language (closed block comments, valid indentation, shebang kept on line 1, GoDoc starts with symbol name, JSON stays comment-free unless JSONC).
   - No out-of-scope symbols were modified during auto-triggered edits.

## Language Routing Table

| Languages / Extensions | Reference File |
| :--- | :--- |
| JavaScript (`.js`, `.mjs`, `.cjs`), TypeScript (`.ts`, `.mts`, `.cts`), JSX/TSX (`.jsx`, `.tsx`), Vue (`.vue`), HTML (`.html`), CSS/SCSS/Less (`.css`, `.scss`, `.less`) | [references/web-frontend.md](./references/web-frontend.md) |
| Java (`.java`), Kotlin (`.kt`, `.kts`), C# (`.cs`) | [references/jvm-dotnet.md](./references/jvm-dotnet.md) |
| Go (`.go`), Rust (`.rs`), C/C++ (`.c`, `.h`, `.cc`, `.cpp`, `.cxx`, `.hpp`, `.hh`) | [references/systems.md](./references/systems.md) |
| Python (`.py`, `.pyi`), PHP (`.php`), Ruby (`.rb`), Swift (`.swift`) | [references/scripting-dynamic.md](./references/scripting-dynamic.md) |
| Bash/POSIX Shell (`.sh`, `.bash`, `.zsh`), PowerShell (`.ps1`, `.psm1`), SQL (`.sql`), YAML (`.yml`, `.yaml`), TOML (`.toml`), Dockerfile (`Dockerfile*`) | [references/shell-data-config.md](./references/shell-data-config.md) |

## Unlisted Language Fallback

For any language not listed above (e.g., Dart, Scala, Elixir, Lua, Zig, Perl, R):
1. Use that language's official doc-comment delimiter (e.g., `///` for Dart/Zig, `@doc """..."""` for Elixir, `/** ... */` for Scala, `---` LuaLS for Lua, `#'` Roxygen2 for R).
2. Structure each doc comment with: one-line summary, parameter list, return value, and error/exception notes when applicable.
3. Keep inline comments in the language's standard single-line syntax.
