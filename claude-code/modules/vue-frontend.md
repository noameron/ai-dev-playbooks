# Frontend — Vue.js 3 + TypeScript

## Project Structure

```
src/
├── api/modules/          # API calls split by domain
├── assets/               # Images, styles
├── components/
│   ├── base/             # Base UI components (Button, Input)
│   └── business/         # Business-specific shared components
├── composables/          # Composition functions (useAuth, useRequest)
├── layouts/              # Page layouts
├── router/modules/       # Route modules by domain
├── stores/modules/       # Pinia stores by domain
├── types/                # Global type definitions
├── utils/                # Pure utility functions (formatDate, debounce)
├── views/                # Page components by domain
├── App.vue
└── main.ts
```

Separate `composables/` (reactive logic) from `utils/` (pure functions).

## TypeScript DOs

- Enable `strict: true` in tsconfig.json — always.
- Use TypeScript for **all** code.
- Use `interface` when you expect extension/implementation (extends, implements) for cross-module boundaries. Use `type` for plain data modeling (props/DTOs) and any union/intersection or mapped/utility types.
- Use `defineProps<Props>()` and `defineEmits<Emits>()` with generics for type-safe component contracts.
- Use `withDefaults()` for prop defaults.
- Use descriptive variable names with auxiliary verbs (`isLoading`, `hasError`, `canSubmit`).
- Use the `function` keyword for pure functions (benefits from hoisting).
- Favor named exports.
- Use `vue-tsc` for type checking.
- Use `@` alias for src imports: `import X from '@/services/X'`.

## TypeScript DON'Ts

- **DON'T** use `any` — ban `@typescript-eslint/no-explicit-any` via ESLint.
- **DON'T** use enums — use `as const` objects or maps for better type safety and tree-shaking.
- **DON'T** use classes for components or logic — use functional/declarative patterns.

## Vue.js 3 DOs

- Always use **Composition API** with `<script setup lang="ts">`.
- Use **Pinia** for state management with Composition API style (`defineStore` + `ref`/`computed`).
- Use `storeToRefs()` when destructuring reactive state from Pinia stores.
- Use **composables** (`useXxx`) to extract and reuse reactive logic.
- Implement route-level **lazy loading** with `() => import('@/views/...')`.
- Use `Suspense` with a fallback UI for async components.
- Use VueUse functions for common reactive utilities.
- Implement responsive design with Tailwind CSS, mobile-first approach.
- Optimize images: WebP format, lazy loading, explicit dimensions.
- Use `unplugin-auto-import` to auto-import Vue/Router/Pinia APIs.
- Split route guards into separate functions by concern (auth, permissions, analytics).
- Use lowercase-with-dashes for directories (e.g., `components/auth-wizard`).

## Vue.js 3 DON'Ts

- **DON'T** use Options API for new code — Composition API is the standard.
- **DON'T** use Vuex — use Pinia (smaller, better TS support, no mutations boilerplate).
- **DON'T** destructure Pinia store state directly (loses reactivity) — use `storeToRefs()`.
- **DON'T** use Class-based components.
- **DON'T** stuff all logic into `beforeEach` — split into dedicated guard functions.
- **DON'T** use Reactivity Transform (deprecated).
- **DON'T** pile all types into a single `types/` file — keep component-internal types in the component file.

## Code Style

- **Avoid ESLint disable comments**: Never use `eslint-disable` to suppress errors. Fix the underlying issue instead.
- **No imports inside functions or classes**: Always place imports at the top of the file.
- **Avoid nested function definitions**: Helper functions should be defined at module level, not inside other functions.
- **Use decorators for cleaner code**: Prefer decorators over repetitive boilerplate when they improve readability.

## Syntactic Patterns

```typescript
// Arrow functions for callbacks and small functions
const ids = items.map(i => i.id);

// Safe access + defaults (?. + ??)
const type = cfg?.sourceType ?? DefaultType;

// Ternary for compact branching
const muted = this.videoStarted ? this.shouldMute : true;

// Async/await with try/catch
try { const res = await fetch(url); } catch (err) { /* handle */ }

// Spread for merge/clone
const next = { ...state, ready: true };

// Destructuring with defaults
const { width = 0, height = 0 } = screenSize ?? {};
```

## Class Design (when classes are used in services)

- **Dependencies type**: When a class has 3+ constructor params, create a `Dependencies` type at file top and destructure in constructor.
- **Naming**: Use `$` prefix for injected service dependencies (`$store`, `$logger`), no prefix for config/data values.
- **Logging**: If a class lacks a logger, suggest adding one as a dependency.
- **Log only critical behavior**: State transitions, trigger fires, failures — not routine operations.

## Verification Command

```bash
npm run lint && npm run tsc && npm run test:unit
```
