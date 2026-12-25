#!/usr/bin/env sh
# Cross-platform POSIX installer for the code-comment skill (macOS & Linux).
set -eu

SKILL_NAME="code-comment"
ALL_TARGETS="antigravity agents claude codex cursor"

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SKILL_SOURCE="$SCRIPT_DIR/skills/$SKILL_NAME"

TARGETS=""
SCOPE="global"
PROJECT_DIR=""
USE_LINK=0
UNINSTALL=0
ASSUME_YES=0

show_usage() {
    cat <<'EOF'
Usage: ./install.sh [options]

Options:
  --target <list>     Targets: auto (default), antigravity, agents, claude, codex, cursor, all
                      Accepts comma-separated values or repeated --target flags
  --scope <scope>     global (default) | project
  --project <path>    Project root for --scope project (default: current directory)
  --link              Create a symlink instead of copying files
  --uninstall         Remove installed skill from selected targets
  -y, --yes           Non-interactive mode (accept detected/selected targets)
  -h, --help          Show this help message

Examples:
  ./install.sh
  ./install.sh --target antigravity -y
  ./install.sh --scope project --project /path/to/repo --target antigravity,claude -y
  ./install.sh --target antigravity --link -y
  ./install.sh --target antigravity --uninstall -y
EOF
}

die() {
    printf 'Error: %s\n' "$1" >&2
    exit 1
}

is_valid_target() {
    case "$1" in
        antigravity|agents|claude|codex|cursor) return 0 ;;
        *) return 1 ;;
    esac
}

list_contains() {
    case " $1 " in
        *" $2 "*) return 0 ;;
        *) return 1 ;;
    esac
}

append_unique() {
    list="$1"
    item="$2"
    if list_contains "$list" "$item"; then
        printf '%s' "$list"
    elif [ -z "$list" ]; then
        printf '%s' "$item"
    else
        printf '%s %s' "$list" "$item"
    fi
}

detect_targets() {
    detected=""
    if [ -d "$HOME/.gemini/config" ] || [ -d "$HOME/.gemini" ]; then
        detected=$(append_unique "$detected" "antigravity")
    fi
    if [ -d "$HOME/.agents" ]; then
        detected=$(append_unique "$detected" "agents")
    fi
    if [ -d "$HOME/.claude" ]; then
        detected=$(append_unique "$detected" "claude")
    fi
    if [ -d "$HOME/.codex" ]; then
        detected=$(append_unique "$detected" "codex")
    fi
    if [ -d "$HOME/.cursor" ]; then
        detected=$(append_unique "$detected" "cursor")
    fi
    if [ -z "$detected" ]; then
        detected="antigravity agents"
    fi
    printf '%s' "$detected"
}

target_by_index() {
    case "$1" in
        1) printf 'antigravity' ;;
        2) printf 'agents' ;;
        3) printf 'claude' ;;
        4) printf 'codex' ;;
        5) printf 'cursor' ;;
        *) return 1 ;;
    esac
}

resolve_targets() {
    raw="$1"
    if [ -z "$raw" ]; then
        raw="auto"
    fi

    # Split comma-separated tokens into space-separated list
    normalized=$(printf '%s' "$raw" | tr ',' ' ' | tr '[:upper:]' '[:lower:]')
    has_all=0
    has_non_auto=0
    has_auto=0

    for tok in $normalized; do
        case "$tok" in
            all) has_all=1 ;;
            auto) has_auto=1 ;;
            *)
                is_valid_target "$tok" || die "Unknown target '$tok'. Valid targets: auto, all, $ALL_TARGETS"
                has_non_auto=1
                ;;
        esac
    done

    if [ "$has_all" -eq 1 ]; then
        printf '%s' "$ALL_TARGETS"
        return 0
    fi

    if [ "$has_non_auto" -eq 1 ]; then
        resolved=""
        for tok in $normalized; do
            if [ "$tok" = "auto" ]; then
                for d in $(detect_targets); do
                    resolved=$(append_unique "$resolved" "$d")
                done
            else
                resolved=$(append_unique "$resolved" "$tok")
            fi
        done
        printf '%s' "$resolved"
        return 0
    fi

    detected=$(detect_targets)
    if [ "$ASSUME_YES" -eq 1 ] || [ ! -t 0 ]; then
        printf '%s' "$detected"
        return 0
    fi

    printf '\nAvailable targets (detected: %s):\n' "$detected" >&2
    idx=1
    for name in $ALL_TARGETS; do
        if list_contains "$detected" "$name"; then
            printf '  %d) %s [detected]\n' "$idx" "$name" >&2
        else
            printf '  %d) %s\n' "$idx" "$name" >&2
        fi
        idx=$((idx + 1))
    done
    printf '  a) all\n\n' >&2
    printf 'Select targets by number/name (comma-separated), "a" for all, or press Enter for detected: ' >&2

    if ! IFS= read -r reply; then
        printf '%s' "$detected"
        return 0
    fi

    if [ -z "$reply" ]; then
        printf '%s' "$detected"
        return 0
    fi

    chosen=""
    reply_tokens=$(printf '%s' "$reply" | tr ',' ' ' | tr '[:upper:]' '[:lower:]')
    for tok in $reply_tokens; do
        case "$tok" in
            a|all)
                printf '%s' "$ALL_TARGETS"
                return 0
                ;;
            1|2|3|4|5)
                name=$(target_by_index "$tok")
                chosen=$(append_unique "$chosen" "$name")
                ;;
            *)
                is_valid_target "$tok" || die "Invalid selection: '$tok'"
                chosen=$(append_unique "$chosen" "$tok")
                ;;
        esac
    done

    if [ -z "$chosen" ]; then
        printf '%s' "$detected"
    else
        printf '%s' "$chosen"
    fi
}

destination_path() {
    target="$1"
    if [ "$SCOPE" = "global" ]; then
        case "$target" in
            antigravity) printf '%s/.gemini/config/skills/%s' "$HOME" "$SKILL_NAME" ;;
            agents)      printf '%s/.agents/skills/%s' "$HOME" "$SKILL_NAME" ;;
            claude)      printf '%s/.claude/skills/%s' "$HOME" "$SKILL_NAME" ;;
            codex)       printf '%s/.codex/skills/%s' "$HOME" "$SKILL_NAME" ;;
            cursor)      printf '%s/.cursor/skills/%s' "$HOME" "$SKILL_NAME" ;;
            *) die "Unsupported target: $target" ;;
        esac
    else
        case "$target" in
            antigravity|agents) printf '%s/.agents/skills/%s' "$PROJECT_ROOT" "$SKILL_NAME" ;;
            claude)             printf '%s/.claude/skills/%s' "$PROJECT_ROOT" "$SKILL_NAME" ;;
            codex)              printf '%s/.codex/skills/%s' "$PROJECT_ROOT" "$SKILL_NAME" ;;
            cursor)             printf '%s/.cursor/skills/%s' "$PROJECT_ROOT" "$SKILL_NAME" ;;
            *) die "Unsupported target: $target" ;;
        esac
    fi
}

remove_existing() {
    dest="$1"
    if [ -L "$dest" ]; then
        rm -f "$dest"
        return 0
    elif [ -e "$dest" ]; then
        rm -rf "$dest"
        return 0
    fi
    return 1
}

install_to_path() {
    dest="$1"
    if [ "$dest" = "$SKILL_SOURCE" ]; then
        die "Destination equals source directory: $dest"
    fi

    parent=$(dirname -- "$dest")
    mkdir -p "$parent"
    remove_existing "$dest" || true

    if [ "$USE_LINK" -eq 1 ]; then
        ln -s "$SKILL_SOURCE" "$dest"
        printf 'symlink'
        return 0
    fi

    mkdir -p "$dest"
    cp "$SKILL_SOURCE/SKILL.md" "$dest/SKILL.md"
    if [ -d "$SKILL_SOURCE/references" ]; then
        cp -R "$SKILL_SOURCE/references" "$dest/references"
    fi
    printf 'copy'
}

while [ $# -gt 0 ]; do
    case "$1" in
        --target)
            [ $# -ge 2 ] || die "--target requires a value"
            if [ -z "$TARGETS" ]; then TARGETS="$2"; else TARGETS="$TARGETS,$2"; fi
            shift 2
            ;;
        --target=*)
            val=${1#--target=}
            if [ -z "$TARGETS" ]; then TARGETS="$val"; else TARGETS="$TARGETS,$val"; fi
            shift
            ;;
        --scope)
            [ $# -ge 2 ] || die "--scope requires a value"
            SCOPE="$2"
            shift 2
            ;;
        --scope=*)
            SCOPE=${1#--scope=}
            shift
            ;;
        --project)
            [ $# -ge 2 ] || die "--project requires a value"
            PROJECT_DIR="$2"
            shift 2
            ;;
        --project=*)
            PROJECT_DIR=${1#--project=}
            shift
            ;;
        --link)
            USE_LINK=1
            shift
            ;;
        --uninstall)
            UNINSTALL=1
            shift
            ;;
        -y|--yes)
            ASSUME_YES=1
            shift
            ;;
        -h|--help)
            show_usage
            exit 0
            ;;
        *)
            die "Unknown option: $1 (use --help for usage)"
            ;;
    esac
done

case "$SCOPE" in
    global|project) ;;
    *) die "Invalid --scope '$SCOPE'. Expected 'global' or 'project'." ;;
esac

if [ "$UNINSTALL" -eq 0 ] && [ ! -f "$SKILL_SOURCE/SKILL.md" ]; then
    die "Skill source not found at: $SKILL_SOURCE"
fi

PROJECT_ROOT=""
if [ "$SCOPE" = "project" ]; then
    if [ -z "$PROJECT_DIR" ]; then
        PROJECT_ROOT=$(pwd)
    else
        [ -d "$PROJECT_DIR" ] || die "Project directory does not exist: $PROJECT_DIR"
        PROJECT_ROOT=$(CDPATH= cd -- "$PROJECT_DIR" && pwd)
    fi
fi

SELECTED_TARGETS=$(resolve_targets "$TARGETS")
SEEN_PATHS=""

for target in $SELECTED_TARGETS; do
    dest=$(destination_path "$target")
    case "
$SEEN_PATHS
" in
        *"
$dest
"*)
            printf '[skip] %s -> %s (already handled via shared path)\n' "$target" "$dest"
            continue
            ;;
    esac
    SEEN_PATHS="$SEEN_PATHS
$dest"

    if [ "$UNINSTALL" -eq 1 ]; then
        if remove_existing "$dest"; then
            printf '[removed] %s -> %s\n' "$target" "$dest"
        else
            printf '[not found] %s -> %s\n' "$target" "$dest"
        fi
    else
        mode=$(install_to_path "$dest")
        printf '[installed:%s] %s -> %s\n' "$mode" "$target" "$dest"
    fi
done
