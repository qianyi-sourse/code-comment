# Web & Frontend Comment Conventions

## JavaScript (JSDoc)

- Use `/** ... */` for classes, functions, methods, exported constants, and typedefs; use `//` for inline comments.
- Include explicit `{Type}` annotations in `@param`, `@returns`, and `@throws` because JS lacks static type signatures.

```js
/**
 * 计算订单折后实付金额。
 *
 * @param {number} subtotal - 原始小计金额（单位：分）。
 * @param {number} [discountRate=1] - 折扣系数，范围 (0, 1]。
 * @returns {number} 四舍五入后的实付金额（单位：分）。
 * @throws {RangeError} 当折扣系数超出合法范围时抛出。
 */
function calcFinalPrice(subtotal, discountRate = 1) {
  if (discountRate <= 0 || discountRate > 1) {
    throw new RangeError('discountRate must be within (0, 1]');
  }
  // 财务计算统一按分四舍五入，避免浮点精度误差
  return Math.round(subtotal * discountRate);
}
```

## TypeScript (TSDoc / JSDoc)

- Use `/** ... */` with `@param`, `@returns`, `@throws`, `@deprecated`, and `@remarks` when helpful.
- Omit redundant `{Type}` annotations inside `@param` / `@returns` because TypeScript signatures are the single source of truth for types (unless project ESLint/JSDoc rules explicitly require them).
- Document interfaces, type aliases, and their non-trivial fields with `/** ... */` so IDE hover tooltips render cleanly.

```ts
/** 支付回调验签配置。 */
export interface VerifyOptions {
  /** 商户密钥，用于计算 HMAC 签名。 */
  secret: string;
  /** 允许的最大时间戳偏移（秒），默认 300。 */
  toleranceSeconds?: number;
}

/**
 * 校验 webhook 请求签名是否在有效时间窗内。
 *
 * @param payload - 原始请求体字节串。
 * @param signature - 请求头中的签名值。
 * @param options - 验签配置项。
 * @returns 验签通过返回 `true`，否则返回 `false`。
 */
export function verifyWebhook(
  payload: string,
  signature: string,
  options: VerifyOptions,
): boolean {
  // ...
}
```

## JSX / TSX

- Document component props interface and component function with TSDoc/JSDoc above the declaration.
- Inside JSX markup, use `{/* ... */}` for structural or conditional-rendering comments.

```tsx
/**
 * 渲染带加载态的提交按钮。
 *
 * @param props - 按钮组件属性。
 * @returns 按钮 JSX 元素。
 */
export function SubmitButton({ loading, label }: SubmitButtonProps) {
  return (
    <button type="submit" disabled={loading}>
      {/* 加载期间锁定文案宽度，防止按钮抖动 */}
      {loading ? '提交中...' : label}
    </button>
  );
}
```

## Vue Single-File Components (`.vue`)

- Match each block's native syntax:
  - `<template>`: `<!-- ... -->`
  - `<script>` / `<script setup>`: TypeScript TSDoc or JavaScript JSDoc for `defineProps`, `defineEmits`, composables, computed values, and handlers.
  - `<style>`: `/* ... */` in plain CSS; `//` allowed in SCSS/Less.

## HTML

- Use `<!-- ... -->` for major page sections, accessibility landmarks, or non-obvious structural workarounds.
- Avoid putting `--` inside HTML comment bodies (invalid HTML).

## CSS / SCSS / Less

- Standard CSS: use `/* ... */` only (CSS does not support `//`). Use block headers for layout sections and inline `/* ... */` for z-index layering, magic numbers, or browser workarounds.
- SCSS / Less: use `//` for build-stripped developer notes and `/* ... */` (or `/*! ... */`) for comments intended to survive compilation.
