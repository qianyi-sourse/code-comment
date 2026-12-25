# Scripting & Dynamic Language Comment Conventions

## Python (PEP 257 — Google Style Default)

- Use triple double-quoted docstrings `"""..."""` placed as the first statement inside modules, classes, functions, and methods; use `#` for inline comments.
- **Default style (Google)**: `Args:`, `Returns:`, `Raises:`, `Yields:` (for generators). Keep type annotations in function signatures rather than duplicating them inside docstrings unless the function is untyped.
- **Project-style compatibility**:
  - If the file/project uses **NumPy style** (`Parameters\n----------`, `Returns\n-------`), follow NumPy style.
  - If the file/project uses **Sphinx / reST style** (`:param name:`, `:returns:`, `:raises Error:`), follow Sphinx style.

```python
def load_records(path: Path, *, strict: bool = True) -> list[dict[str, str]]:
    """从 CSV 文件加载并标准化记录列表。

    Args:
        path: CSV 文件路径。
        strict: 为 True 时遇到字段缺失立即报错；为 False 时跳过坏行。

    Returns:
        由字段名映射到去空白字符串的字典列表。

    Raises:
        FileNotFoundError: 目标文件不存在时抛出。
        ValueError: 严格模式下检测到必填列缺失时抛出。
    """
    # 兼容 Windows 导出的 UTF-8 BOM，避免首列表头混入 \ufeff
    with path.open("r", encoding="utf-8-sig", newline="") as fp:
        ...
```

## PHP (PHPDoc)

- Use `/** ... */` with `@param Type $name`, `@return Type`, `@throws ExceptionClass`, `@var Type`; use `//` for inline comments.
- Include generic/array shapes (e.g., `array<string, int>`, `User[]`) in PHPDoc even when PHP native types (`array`) are declared.

```php
/**
 * 汇总各门店当日销售额。
 *
 * @param array<int, array{storeId: string, amount: int}> $orders 订单列表。
 * @return array<string, int> 以门店 ID 为键、总金额（分）为值的映射。
 * @throws \InvalidArgumentException 当订单金额为负数时抛出。
 */
function aggregateSales(array $orders): array
{
    // ...
}
```

## Ruby (YARD)

- Use `#` comment blocks directly above modules, classes, and methods with `@param name [Type]`, `@return [Type]`, `@raise [ErrorClass]`, `@option` (for option hashes).

```ruby
# 按时间区间拉取结算账单。
#
# @param start_date [Date] 起始日期（含）。
# @param end_date [Date] 结束日期（含）。
# @return [Array<Invoice>] 按创建时间升序排列的账单列表。
# @raise [ArgumentError] 当结束日期早于起始日期时抛出。
def fetch_invoices(start_date, end_date)
  raise ArgumentError, "end_date must be >= start_date" if end_date < start_date
  # ...
end
```

## Swift (DocC / Swift Markup)

- Use `///` (or `/** ... */`) with Markdown plus callouts `- Parameters:` (or `- Parameter name:` for a single parameter), `- Returns:`, `- Throws:`; use `//` for inline comments.

```swift
/// 根据令牌刷新当前用户的访问凭证。
///
/// - Parameters:
///   - refreshToken: 服务端签发的刷新令牌。
///   - force: 为 `true` 时忽略本地未过期缓存强制刷新。
/// - Returns: 更新后的访问凭证对象。
/// - Throws: ``AuthError/tokenExpired`` 当刷新令牌已失效时抛出。
func refreshSession(refreshToken: String, force: Bool = false) async throws -> SessionToken {
    // ...
}
```
