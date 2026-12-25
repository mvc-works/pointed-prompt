
Pointed Prompt
----

> a tiny non-blocking prompt box for Canvas apps.

Previews http://r.tiye.me/mvc-works/pointed-prompt/ .

Browse `calcit.cirru` online in <a href="https://repo.calcit-lang.org/calcit-viewer/?repo=mvc-works/pointed-prompt" target="_blank" rel="noopener noreferrer">Calcit Viewer</a>.

### Usage

```cirru
:require
  pointed-prompt.core :refer $ prompt-at! clear-prompt!

prompt-at! ([] 100 100)
  {}
    :textarea? false
    :style $ {}
    :initial |TODO
  fn (content)
    println content
    , &unit

clear-prompt!
```

### 当前工具链与使用者影响

当前源码的 0.0.56 配对 Calcit 和 `@calcit/procs` **0.79.0**，JS-FFI 使用正式 tag `0.2.55`，请同步安装并重新生成 JS。提示框接口、输入和回调行为保持不变。


已发布的 0.0.43 配对 Calcit / `@calcit/procs` 0.62.0-alpha.4 和 JS FFI 0.2.42；已发布的 0.0.42 配对正式 Calcit / `@calcit/procs` 0.61.0 和 JS FFI 0.2.37；0.0.44 的配对版本见上方；请在对应 Git tag 发布后使用。已发布 0.0.41 配对 Calcit 0.60.1，0.0.40 配对 Calcit 0.58.2，0.0.39 配对 Calcit 0.57.0，0.0.38 配对 Calcit 0.53.0，0.0.37 配对 Calcit 0.52.0。升级后请同步依赖并重新生成 JS。 字符串转义与大小写使用受检 JsString，保留原 JavaScript 单次替换语义；正则替换使用受检宿主能力与类型化回调，不再使用宿主强转。

`prompt-at!`、`prompt-at-typed!`、`clear-prompt!` 会读写全局 Ref，`Fn` schema 声明了 `:state`（0.43.0 效果边界）。调用它们的函数也需要声明 `:state`，否则 0.42 会给出 `W_STATE_FEATURE_REQUIRED` 提示。

`prompt-at!` 继续接收现有 Map 选项并保留默认值。调用方已知选项形状时，可以直接构造
`PromptOptions` 并调用 `prompt-at-typed!`。具名选项要求提供四个字段，样式值支持
String、Tag 和 Number。旧入口仍保留其他自定义样式值的字符串转换。

```cirru
:require
  pointed-prompt.core :refer $ PromptOptions prompt-at-typed!

prompt-at-typed! ([] 100 100)
  PromptOptions :textarea? false :placeholder |Enter-text :initial |TODO :style $ {} (:font-size 14)
  fn (content)
    hint-fn $ Fn String $ -> Unit
    println content
    , &unit
```

本地使用 Node.js 24 和 Yarn 4.18.0。生成的 `js-out/` 不进入仓库。PR 预览使用
独立 COS 前缀和 action 内置校验。

```bash
caps --strict --ci
yarn install --immutable
caps verify --toolchain
calcit fix --workflow strict --verify --format json > /tmp/pointed-prompt-strict.json
jq -e '.data.workflow.status == "passed" and (.diagnostics | length == 0)' /tmp/pointed-prompt-strict.json
calcit --check-only --all-defs
calcit js
yarn vite build --base=./
```

### License

MIT
