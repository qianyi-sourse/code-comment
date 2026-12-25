# Shell, Data & Config Comment Conventions

## Bash / POSIX Shell (`.sh`, `.bash`, `.zsh`)

- Keep the shebang (`#!/usr/bin/env bash` or `#!/bin/sh`) strictly on **line 1**; place file header comments immediately below it.
- Document every non-trivial function with a `#` block covering purpose, `Arguments`, `Outputs` (stdout/stderr), and `Returns` (exit codes).

```bash
#!/usr/bin/env bash
# 同步构建产物到目标发布目录并校验完整性。

# 复制构建产物并在失败时保留旧版本。
# Arguments:
#   $1 - 源构建目录路径
#   $2 - 目标部署目录路径
# Outputs:
#   向 stderr 输出校验失败的错误信息
# Returns:
#   0 成功；1 参数无效或目录不存在
deploy_artifacts() {
  local src_dir="$1"
  local dst_dir="$2"
  # 使用 --delete 前先确认源目录非空，防止误清空目标目录
  [[ -d "$src_dir" ]] || return 1
  ...
}
```

## PowerShell (`.ps1`, `.psm1`)

- Use Comment-Based Help (`<# ... #>`) with `.SYNOPSIS`, `.DESCRIPTION`, `.PARAMETER <Name>`, `.OUTPUTS`, and `.EXAMPLE` above scripts and functions (so `Get-Help` parses them natively). Use `#` for inline comments.

```powershell
function Invoke-ConfigSync {
    <#
    .SYNOPSIS
        将本地配置同步到目标目录。
    .PARAMETER SourcePath
        源配置文件或目录路径。
    .PARAMETER TargetPath
        目标输出目录路径。
    .OUTPUTS
        System.Boolean。同步成功返回 $true。
    #>
    param(
        [Parameter(Mandatory)]
        [string]$SourcePath,
        [Parameter(Mandatory)]
        [string]$TargetPath
    )
    # PowerShell 5.1 默认不会自动创建缺失的父目录
    if (-not (Test-Path -LiteralPath $TargetPath)) {
        New-Item -ItemType Directory -Path $TargetPath -Force | Out-Null
    }
}
```

## SQL (`.sql`)

- Use `/* ... */` block headers for DDL scripts, views, stored procedures, and complex analytical queries (stating business purpose, grain, parameters, and assumptions); use `--` for single-line / inline notes.
- Note dialect-specific behavior (MySQL / PostgreSQL / SQL Server / SQLite) when relevant (e.g., index hints, NULL ordering, `COMMENT ON`).

```sql
/*
 * 统计近 30 天各渠道活跃付费用户数（按 user_id 去重）。
 * 依赖表: orders (已支付状态 status = 'PAID')
 */
SELECT
    channel,
    COUNT(DISTINCT user_id) AS paid_users
FROM orders
WHERE status = 'PAID'
  -- 过滤测试渠道账号，避免污染运营报表
  AND channel <> 'internal_test'
  AND created_at >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY channel;
```

## YAML / TOML / Dockerfile / JSON

- **YAML / TOML**: place `#` comments on the line above keys/sections (or after scalar values) explaining non-obvious defaults, units, and constraints. Match YAML indentation level cleanly.
- **Dockerfile**: place `#` comments above each build stage (`FROM ... AS ...`) and non-obvious `RUN` commands (especially cache cleanup, platform flags, or pinned versions). Never place `#` comments mid-line after `\` line continuations.
- **JSON**: standard `.json` forbids comments—do not add comments to `.json` files. Only `.jsonc` (e.g., `tsconfig.json`, VS Code settings explicitly supporting JSONC) allows `//` and `/* ... */`.
