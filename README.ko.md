[English](./README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | **한국어** | [Español](./README.es.md) | [Français](./README.fr.md) | [Deutsch](./README.de.md) | [Русский](./README.ru.md) | [Português](./README.pt.md)

# `code-comment` Skill

주요 프로그래밍 언어의 관례에 맞는 문서 주석과 핵심 인라인 주석을 작성·업데이트하는 AI 코딩 Skill입니다. 코드 수정 시 자동 적용과 `/code-comment` 명시적 호출을 모두 지원하며, Windows / macOS / Linux용 무의존성 설치 스크립트를 제공합니다.

## 주요 기능

- **주요 언어 폭넓은 지원(필요 시 온디맨드 로드)**:
  - **Web / 프론트엔드**: JavaScript (JSDoc), TypeScript (TSDoc), JSX/TSX, Vue, HTML, CSS/SCSS/Less
  - **JVM / .NET**: Java (Javadoc), Kotlin (KDoc), C# (XML Doc)
  - **시스템 언어**: Go (GoDoc), Rust (Rustdoc), C / C++ (Doxygen)
  - **스크립트·동적 언어**: Python (Google / NumPy / Sphinx), PHP (PHPDoc), Ruby (YARD), Swift (DocC)
  - **셸·데이터·설정**: Bash/POSIX Shell, PowerShell (Comment-Based Help), SQL, YAML / TOML / Dockerfile
  - 목록에 없는 언어에 대한 범용 폴백 규칙 포함
- **완전한 주석 + 기존 프로젝트 관례 존중**:
  - **자동 트리거**: 코드를 추가하거나 수정할 때 변경된 클래스·인터페이스·구조체·함수·메서드의 문서 주석과 주요 인라인 주석을 자동 보완·갱신하며, 무관한 기존 코드는 건드리지 않습니다.
  - **명시적 호출**: `/code-comment`(파일, 디렉터리 또는 심볼 지정 가능)로 특정 대상이나 커밋되지 않은 변경 사항에 일괄 주석을 작성할 수 있습니다.
  - **스타일 및 자연어 우선순위**: 현재 파일/프로젝트의 기존 주석 스타일과 자연어를 우선 따르며, 기존 주석이 없는 새 파일은 기본적으로 중국어 간체를 사용합니다.
- **멀티 에이전트 지원**: Antigravity, Agent Skills 표준 디렉터리(`~/.agents/skills`), Claude Code, Codex, Cursor의 전역 및 프로젝트 단위 설치를 지원합니다.

## 디렉터리 구조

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

## 설치 방법

먼저 저장소를 클론합니다:

```bash
git clone https://github.com/qianyi-sourse/code-comment.git
cd code-comment
```

### Windows (PowerShell)

```powershell
# 설치된 도구를 자동 감지하고 대화형으로 확인(기본 복사 설치)
.\install.ps1

# 감지된 모든 도구에 비대화형 일괄 설치
.\install.ps1 -Yes

# 특정 대상 지정(antigravity, agents, claude, codex, cursor, all)
.\install.ps1 -Target antigravity,claude -Yes

# 프로젝트 단위 설치
.\install.ps1 -Scope project -ProjectDir D:\work\my-repo -Target antigravity -Yes

# 심볼릭 링크 / NTFS 정션 설치(git pull 즉시 반영)
.\install.ps1 -Target antigravity -Link -Yes

# 제거
.\install.ps1 -Target antigravity -Uninstall -Yes
```

### macOS / Linux (Shell)

```bash
# 필요 시 실행 권한 부여
chmod +x ./install.sh

# 설치된 도구를 자동 감지하고 대화형으로 확인(기본 복사 설치)
./install.sh

# 감지된 모든 도구에 비대화형 일괄 설치
./install.sh -y

# 특정 대상 지정(쉼표 구분 또는 --target 반복)
./install.sh --target antigravity,claude -y

# 프로젝트 단위 설치
./install.sh --scope project --project /path/to/repo --target antigravity -y

# 심볼릭 링크 설치
./install.sh --target antigravity --link -y

# 제거
./install.sh --target antigravity --uninstall -y
```

## 지원 대상 경로

| Target | 전역 경로 (`global`) | 프로젝트 경로 (`project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `agents` | `~/.agents/skills/code-comment` | `<project>/.agents/skills/code-comment` |
| `claude` | `~/.claude/skills/code-comment` | `<project>/.claude/skills/code-comment` |
| `codex` | `~/.codex/skills/code-comment` | `<project>/.codex/skills/code-comment` |
| `cursor` | `~/.cursor/skills/code-comment` | `<project>/.cursor/skills/code-comment` |

> 한 번의 실행에서 동일한 경로로 매핑되는 대상은 자동으로 중복 제거됩니다.

## 사용 방법

- **자동 적용**: 평소처럼 AI에게 코드 작성·수정을 요청하면 변경된 심볼과 주요 분기에 언어 관례에 맞는 주석을 자동으로 추가·업데이트합니다.
- **슬래시 명령어 명시적 호출**:
  - `/code-comment` — 커밋되지 않은 변경(`git diff`) 또는 최근 수정된 파일에 주석 추가
  - `/code-comment src/utils/parser.ts` — 지정된 파일의 모든 심볼과 주요 분기에 주석 추가
  - `/code-comment src/services/` — 지정된 디렉터리 내 파일에 주석 추가
