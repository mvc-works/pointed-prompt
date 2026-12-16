
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |pointed-prompt
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'pointed-prompt.app.main/main!) (:mode :js) (:reload-fn 'pointed-prompt.app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |js-ffi/
      :type-slots $ {}
  :files $ {}
    'pointed-prompt.app.main $ %{} 'FileEntry
      :defs $ {}
        'listen! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn listen! ()
            browser/add-event-listener! |click $ fn (event)
              hint-fn $ Fn browser/EventHost $ -> Unit
              let
                  mouse $ browser/mouse-event-host event
                mouse .prevent-default!
                , &unit $ prompt-at-typed!
                  [] (mouse :client-x) (mouse :client-y)
                  PromptOptions :style ({}) :placeholder |text... :initial | :textarea? $ > (browser/random) 0.5
                  fn (content)
                    hint-fn $ Fn String $ -> Unit
                    browser/console-log! content
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!) (listen!) (println "|App Started") &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () (listen!) (println "|Code updated.") &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns pointed-prompt.app.main
          :require
            pointed-prompt.core :refer $ prompt-at-typed! PromptOptions clear-prompt!
            js-ffi.browser :as browser
            js-ffi.shared :as shared
    'pointed-prompt.core $ %{} 'FileEntry
      :defs $ {}
        '*box-root $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *box-root None
          :examples $ []
          :schema $ quote $ Ref (Option browser/DomElementHost)
        'PromptOptions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct PromptOptions (:textarea? Bool) (:placeholder String) (:initial String)
            :style $ Map Tag pointed-prompt.util.styles/CssValue
          :examples $ []
          :schema $ quote StructDef
        'clear-prompt! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn clear-prompt! ()
            when (@*box-root .some?)
              let
                  root $ @*box-root .unwrap
                  created $ decode-map-as
                    js/parseFloat $
                      browser/element-data-get root |createdTime
                      , .unwrap-or |0
                    , 'Number
                  duration $ - (shared/performance-now) created
                when (> duration 100) (browser/element-remove! root)
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'decode-options $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-options (raw)
            let
                textarea? $ match (get raw :textarea?)
                  (:some value) (decode-map-as value 'Bool)
                  (:none) false
                style $ match (get raw :style)
                  (:some value) (normalize-custom-style value)
                  (:none) ({})
                placeholder $ match (get raw :placeholder)
                  (:some value) (decode-map-as value 'String)
                  (:none) |text...
                initial $ match (get raw :initial)
                  (:some value) (decode-map-as value 'String)
                  (:none) |
              PromptOptions :textarea? textarea? :style style :placeholder placeholder :initial initial
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) (-> PromptOptions) (:generics V)
        'prompt-at! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prompt-at! (position raw-options cb)
            prompt-at-typed! position (decode-options raw-options) cb
          :examples $ []
          :schema $ quote $ Fn (List Number) (Map Tag V)
            Fn String $ -> Unit
            -> Unit
            :generics V
            :features :js-ffi :state
        'prompt-at-typed! $ %{} 'CodeEntry (:doc "|Open a prompt with already typed options.")
          :code $ quote $ defn prompt-at-typed! (position options cb)
            let
                root $ browser/create-element |div
                control $ browser/create-element |div
                textarea? $ :textarea? options
                empty-style $ assert-type ({}) (Map Tag pointed-prompt.util.styles/CssValue)
                custom-style $ :style options
                input-node $ browser/create-element $ if textarea? |textarea |input
                submit $ browser/create-element |a
                x $
                  nth position 0
                  , .unwrap-or 0
                y $
                  nth position 1
                  , .unwrap-or 0
                close $ browser/create-element |span
                width $ if textarea? 320 240
                position-style $ {}
                  :top $ str y |px
                  :left $ str x |px
                  :width $ str width |px
                horizontal-style $ if
                  <
                    - (browser/viewport-width) x
                    , width
                  {} (:left |auto) (:right |8px)
                  , empty-style
                vertical-style $ if
                  <
                    - (browser/viewport-height) y
                    , 70
                  {} (:top |auto) (:bottom |8px)
                  , empty-style
                input-size-style $ {} $ :height (if textarea? |80px |28px)
                control-style $ {} $ :justify-content |space-evenly
              when (@*box-root .some?)
                browser/element-remove! $ @*box-root .unwrap
              reset! *box-root $ Some root
              browser/append-child! root input-node
              browser/append-child! root control
              browser/append-child! control close
              when textarea? $ browser/append-child! control submit
              browser/element-set-text-content! submit |Ok
              browser/append-child! root control
              browser/element-set-css-text! root $ style->string $ merge layout-row style-container position-style horizontal-style vertical-style
              browser/element-data-set! root |createdTime $ str $ shared/performance-now
              browser/element-set-css-text! input-node $ style->string $ merge layout-expand style-input input-size-style custom-style
              browser/element-set-css-text! control $ style->string $ merge layout-column control-style
              browser/element-set-css-text! close $ style->string style-close
              browser/element-set-placeholder! input-node $ :placeholder options
              browser/element-set-value! input-node $ :initial options
              browser/element-set-text-content! close "|×"
              browser/element-add-event-listener! root |click $ fn (event) (event .stop-propagation!) &unit
              browser/element-add-event-listener! input-node |keydown $ fn (event)
                let
                    key-event $ browser/keyboard-event-host event
                  when
                    and
                      = |Enter $ key-event :key
                      if textarea? (key-event :meta-key?) true
                    do
                      cb $ browser/element-value input-node
                      browser/element-remove! root
                  when
                    = |Escape $ key-event :key
                    browser/element-remove! root
                  event .stop-propagation!
                  , &unit
              browser/element-add-event-listener! close |click $ fn (event) (browser/element-remove! root)
              when textarea?
                browser/element-set-css-text! submit $ style->string style-submit
                browser/element-add-event-listener! submit |click $ fn (event)
                  cb $ browser/element-value input-node
                  browser/element-remove! root
              browser/append-child!
                  browser/document-body
                  , .unwrap
                , root
              browser/element-select! $ browser/selectable-element-host input-node
          :examples $ []
          :schema $ quote $ Fn (List Number) PromptOptions
            Fn String $ -> Unit
            -> Unit
            :features :js-ffi :state
        'style-close $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-close
            {} (:margin-left 8) (:font-family "|Helvetica, sans-serif") (:font-size 24) (:font-weight 100)
              :color $ hsl 0 80 80
              :cursor :pointer
          :examples $ []
          :schema $ quote $ Map Tag pointed-prompt.util.styles/CssValue
        'style-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-container
            {} (:position :absolute) (:padding "|10px 12px")
              :background-color $ hsl 0 0 30 0.9
              :border $ str "|1px solid " $ hsl 0 0 30
              :width 240
              :border-radius |2px
          :examples $ []
          :schema $ quote $ Map Tag pointed-prompt.util.styles/CssValue
        'style-input $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-input
            {} (:outline :none) (:font-family font-normal) (:line-height |20px) (:font-size 14) (:padding "|6px 8px") (:width |100%) (:border-radius |2px) (:border :none) (:height 28)
          :examples $ []
          :schema $ quote $ Map Tag pointed-prompt.util.styles/CssValue
        'style-submit $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-submit
            {} (:margin-left 8)
              :color $ hsl 200 80 80
              :cursor :pointer
              :font-size 14
              :font-family font-normal
          :examples $ []
          :schema $ quote $ Map Tag pointed-prompt.util.styles/CssValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns pointed-prompt.core
          :require
            pointed-prompt.util.styles :refer $ hsl style->string normalize-custom-style layout-row layout-column layout-expand font-code font-normal
            js-ffi.browser :as browser
            js-ffi.shared :as shared
    'pointed-prompt.util.styles $ %{} 'FileEntry
      :defs $ {}
        'CssValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion CssValue String Tag Number
          :examples $ []
          :schema $ quote UnionDef
        'RegexHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait RegexHost
            .test $ Fn pointed-prompt.util.styles/RegexHost String $ -> Bool
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'StringHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait StringHost
            .replaceRegex $ Fn pointed-prompt.util.styles/StringHost pointed-prompt.util.styles/RegexHost
              Fn String String Number String $ -> String
              -> String
            .replaceText $ Fn pointed-prompt.util.styles/StringHost String String $ -> String
            .toUpperCase $ Fn pointed-prompt.util.styles/StringHost $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:replaceRegex |replace) (:replaceText |replace) (:toUpperCase |toUpperCase)
          :schema $ quote Trait
        'dashed->camel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dashed->camel (x)
            ffi/regex-replace-with x (js-cast dashed-letter-pattern 'ffi/RegExpHost)
              fn (m)
                match
                  nth (:groups m) 0
                  (:some maybe-letter)
                    match maybe-letter
                      (:some letter)
                        .to-upper-case $ js-string letter
                      (:none) (:text m)
                  (:none) (:text m)
          :examples $ []
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'dashed-letter-pattern $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dashed-letter-pattern (make-regex "|-([a-z])" |g)
          :examples $ []
          :schema $ quote RegexHost
        'escape-html $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn escape-html (text)
            let
                escaped-quote $ .replace (js-string text) "|\"" |&quot;
                escaped-lt $ .replace (js-string escaped-quote) |< |&lt;
                escaped-gt $ .replace (js-string escaped-lt) |> |&gt;
              .replace (js-string escaped-gt) &newline |&#13;&#10;
          :examples $ []
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'font-code $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def font-code "|Source Code Pro, Menlo, Ubuntu Mono, Consolas, monospace"
          :examples $ []
          :schema $ quote String
        'font-normal $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def font-normal "|Hind, Helvatica, Arial, sans-serif"
          :examples $ []
          :schema $ quote String
        'get-style-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-style-value (x prop)
            match x
              (String text) text
              (Tag name) (to-string name)
              (Number size)
                if (.test pattern-non-dimension-props prop) (str size) (str size |px)
          :examples $ []
          :schema $ quote $ Fn CssValue String (-> String) (:features :js-ffi)
        'hsl $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn hsl (h s l & more)
            let
                a $
                  first more
                  , .unwrap-or 1
              str "|hsl(" h |, s |%, l |%, a "|)"
          :examples $ []
          :schema $ quote $ Fn Number Number Number (& Number) (-> String)
        'layout-column $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def layout-column
            {} (:display |flex) (:align-items |stretch) (:flex-direction |column)
          :examples $ []
          :schema $ quote $ Map Tag CssValue
        'layout-expand $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def layout-expand
            {} (:flex 1) (:overflow :auto)
          :examples $ []
          :schema $ quote $ Map Tag CssValue
        'layout-row $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def layout-row
            {} (:display |flex) (:align-items |stretch) (:flex-direction |row)
          :examples $ []
          :schema $ quote $ Map Tag CssValue
        'make-regex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-regex (pattern flags)
            js-cast (calcit.js/new js/RegExp pattern flags) 'RegexHost
          :examples $ []
          :schema $ quote $ Fn String String (-> RegexHost) (:features :js-ffi)
        'normalize-custom-style $ %{} 'CodeEntry
          :doc "|Keep the public custom-style fallback for non-CSS values at the options boundary."
          :code $ quote $ defn normalize-custom-style (value)
            if (map? value) (normalize-custom-style-map value) (raise "|Expected a custom style map")
          :examples $ []
          :schema $ quote $ Fn Input
            -> $ Map Tag CssValue
            :generics Input
            :open :decode
          :tests $ [] $ %{} 'TestEntry (:name |accepts-map-rejects-other)
            :code $ quote $ do
              assert=
                {} (:color :red) (:width 3)
                normalize-custom-style $ {} (:color :red) (:width 3)
              assert= "|Expected a custom style map" $ try (normalize-custom-style 42)
                fn (message) message
            :tags $ #{} :regression :unit
        'normalize-custom-style-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-custom-style-map (m)
            filter-map-kv m $ fn (raw-key item)
              hint-fn $ Fn K V $ -> (MapEntryDecision Tag CssValue)
              let
                  key $ decode-map-as raw-key $ quote Tag
                match
                  try-decode-map-as item $ quote pointed-prompt.util.styles/CssValue
                  (:ok css) (MapEntryDecision :keep key css)
                  (:err _)
                    MapEntryDecision :keep key $ str item
          :examples $ []
          :schema $ quote $ Fn (Map K V)
            -> $ Map Tag CssValue
            :generics K V
            :open :decode
        'pattern-non-dimension-props $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def pattern-non-dimension-props
            make-regex "|acit|ex(?:s|g|n|p|$)|rph|grid|ows|mnc|ntw|ine[ch]|zoo|^ord|itera" |i
          :examples $ []
          :schema $ quote RegexHost
        'style->string $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn style->string (styles)
            ->
              map-list-kv styles $ fn (k value)
                let
                    style-name $ to-string k
                    v $ get-style-value value $ dashed->camel style-name
                  str style-name |: (escape-html v) |;
              join-string |
          :examples $ []
          :schema $ quote $ Fn (Map Tag CssValue) (-> String)
        'uppercase-replacement $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn uppercase-replacement (matched letter offset source)
            .to-upper-case $ js-string letter
          :examples $ []
          :schema $ quote $ Fn String String Number String (-> String) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns pointed-prompt.util.styles
          :require $ js-ffi.shared :as ffi
