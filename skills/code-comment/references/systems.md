# Systems Language Comment Conventions

## Go (GoDoc)

- Use `//` line comments directly above packages, types, functions, methods, constants, and exported vars (avoid `/* ... */` except for large multi-line package docs).
- **Mandatory GoDoc rule**: start every doc comment with the exact declared symbol name (e.g., `// ParseConfig ...`, `// Package retry ...`) with no blank line between the comment and declaration.
- Do not use Javadoc-style `@param`/`@return` tags; describe parameters, return values, and error semantics directly in natural prose (and blank `//` lines between paragraphs).

```go
// Package retry 提供带指数退避的通用重试执行器。
package retry

// Do 在遇到可重试错误时按指数退避策略重复执行 fn。
//
// 参数 maxAttempts 指定最大总尝试次数（至少为 1）；baseDelay 为首次失败后的基础等待时长。
// 若所有尝试均失败，返回最后一次调用产生的错误；若 ctx 提前取消，立即返回 ctx.Err()。
func Do(ctx context.Context, maxAttempts int, baseDelay time.Duration, fn func() error) error {
	// 兜底保证至少执行一次，避免调用方传 0 导致静默跳过
	if maxAttempts < 1 {
		maxAttempts = 1
	}
	// ...
}
```

## Rust (Rustdoc)

- Use `///` for outer doc comments (structs, enums, traits, functions, methods, fields) and `//!` for inner module/crate-level docs. Use `//` for inline comments.
- Write Markdown body: first line is a concise summary, followed by standard sections when relevant: `# Arguments`, `# Returns`, `# Errors` (for `Result`), `# Panics` (when panics are possible), `# Safety` (mandatory for `unsafe fn`), and `# Examples`.

```rust
/// 将十六进制字符串解析为固定长度的 32 字节摘要。
///
/// # Arguments
///
/// * `hex` - 长度必须为 64 的十六进制文本（不区分大小写）。
///
/// # Returns
///
/// 解析成功时返回对应的 `[u8; 32]` 数组。
///
/// # Errors
///
/// 当输入长度不是 64 或包含非法十六进制字符时返回 [`DigestError`]。
pub fn parse_digest(hex: &str) -> Result<[u8; 32], DigestError> {
    // ...
}
```

## C / C++ (Doxygen)

- Default format: Javadoc-style Doxygen `/** ... */` with `@brief` (or leading summary line), `@param` (optionally `@param[in]` / `@param[out]`), `@return`, `@throws` (C++), `@note`.
- If the project already uses Qt/slash style (`///` with `\param`, `\return`, `\brief`), preserve that style.
- **Header vs. implementation placement**: place public API Doxygen comments on declarations in `.h`/`.hpp` files; place internal/static function doc comments and implementation inline `//` comments in `.c`/`.cpp` files (avoid duplicating identical doc blocks in both header and source unless the project convention requires it).

```cpp
/**
 * 向环形缓冲区写入一段连续字节。
 *
 * @param[in]  data 待写入数据首地址，不可为空。
 * @param[in]  len  待写入字节数。
 * @param[out] written 实际写入的字节数（可为 nullptr）。
 * @return 全部写入返回 0，空间不足或参数无效返回负错误码。
 */
int ring_buffer_write(const uint8_t* data, size_t len, size_t* written);
```
