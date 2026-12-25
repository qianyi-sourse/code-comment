# JVM & .NET Comment Conventions

## Java (Javadoc)

- Use `/** ... */` on classes, interfaces, enums, records, constructors, methods, and public fields; use `//` for inline comments.
- Standard tag order: summary sentence (ends with punctuation), optional detail paragraph, `@param`, `@return` (omit for `void`), `@throws`, `@since`, `@deprecated`.
- Reference types/methods with `{@link ClassName#method}` and literals/keywords with `{@code true}`.

```java
/**
 * 基于令牌桶算法的限流器。
 */
public class TokenBucketLimiter {

    /**
     * 尝试消耗指定数量的令牌。
     *
     * @param permits 本次请求需要的令牌数，必须大于 0
     * @return 获取成功返回 {@code true}，令牌不足返回 {@code false}
     * @throws IllegalArgumentException 当 {@code permits <= 0} 时抛出
     */
    public synchronized boolean tryAcquire(int permits) {
        if (permits <= 0) {
            throw new IllegalArgumentException("permits must be positive");
        }
        // 先按流逝时间补发令牌，再判断是否足够扣减
        refill();
        if (availableTokens < permits) {
            return false;
        }
        availableTokens -= permits;
        return true;
    }
}
```

## Kotlin (KDoc)

- Use `/** ... */` with Markdown formatting (instead of HTML tags).
- Reference symbols in square brackets (`[UserRepository]`, `[IllegalArgumentException]`) rather than `{@link ...}`.
- Standard tags: `@param`, `@return`, `@throws`, `@property` (for primary constructor properties), `@constructor`, `@receiver`.

```kotlin
/**
 * 用户资料缓存仓库。
 *
 * @property ttlSeconds 缓存条目过期时间（秒）。
 */
class UserCache(private val ttlSeconds: Long) {

    /**
     * 按用户 ID 读取未过期的资料快照。
     *
     * @param userId 目标用户唯一标识。
     * @return 命中且未过期时返回 [UserProfile]，否则返回 `null`。
     */
    fun get(userId: String): UserProfile? {
        // ...
    }
}
```

## C# (XML Documentation Comments)

- Use triple-slash `///` XML tags on types, methods, properties, events, and delegates; use `//` for inline comments.
- Standard tags: `<summary>`, `<typeparam>`, `<param name="...">`, `<returns>`, `<exception cref="...">`, `<remarks>`.
- Reference symbols via `<see cref="..."/>` and parameter names via `<paramref name="..."/>`.

```csharp
/// <summary>
/// 提供订单状态的持久化与流转服务。
/// </summary>
public class OrderService
{
    /// <summary>
    /// 将指定订单标记为已取消。
    /// </summary>
    /// <param name="orderId">订单唯一标识。</param>
    /// <param name="reason">取消原因，会写入审计日志。</param>
    /// <returns>状态发生变更返回 <see langword="true"/>；若已取消则返回 <see langword="false"/>。</returns>
    /// <exception cref="ArgumentException">当 <paramref name="orderId"/> 为空时抛出。</exception>
    public bool Cancel(string orderId, string reason)
    {
        // ...
    }
}
```
