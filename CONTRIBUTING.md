# Contributing to `nvim-treesitter`

The main parts of `nvim-treesitter` are
* a curated list of [parsers](#Parsers);
* a collection of [queries](#Queries).

Before describing these in detail, some general advice:
* Some basic knowledge of how tree-sitter works is assumed; we recommend reading
  - the [upstream documentation](https://tree-sitter.github.io/tree-sitter/);
  - [Neovim's documentation](https://neovim.io/doc/user/treesitter.html#treesitter).
* There are dedicated Matrix channels for questions and general help:
  - [#nvim-treesitter](https://matrix.to/#/#nvim-treesitter:matrix.org) for questions specific to Neovim's implementation and the queries here;
  - [#tree-sitter](https://matrix.to/#/#tree-sitter-chat:matrix.org) for general questions regarding treesitter queries and the `tree-sitter` CLI.

## Parsers

>[!IMPORTANT]
> To qualify for inclusion, a parser must meet the following criteria:
> * correspond to a filetype detected by Neovim (nightly)
> * feature complete, tested by users, and actively maintained (according to maintainer discretion)
> * hosted or mirrored on Github (other codeforges are not reliable enough for CI)
> * covered by CI using [upstream workflows](https://github.com/tree-sitter/workflows)
> * provide reference queries covered by a [`ts_query_ls` workflow](https://github.com/tree-sitter-grammars/template/blob/9c46d09d688d27c7aef31c2b32f50260de4e7906/.github/workflows/ci.yml#L69-L86)
> * if the repo contains a `src/parser.c`, it must support the latest ABI
> * if the repo does _not_ contain a `src/parser.c`, it must contain an up-to-date `src/grammar.json`
> * if the repo contains an external scanner, it must be written in C99
>
> Tier 1 parsers (preferred) in addition need to
> * make regular releases following semver (_patch_ for fixes not affecting queries; _minor_ for changes introducing new nodes or patterns; _major_ for changes removing nodes or previously valid patterns)
> * provide WASM release artifacts (recommended; not required as long as Nvim does not use them)

To add a new parser, edit the following files:

1. In `lua/parsers.lua`, add an entry to the returned table of the following form:

```lua
zimbu = {
  install_info = {
    url = 'https://github.com/zimbulang/tree-sitter-zimbu', -- git repo; use `path` for local path
    revision = 'v2.1', -- tag or commit hash
    -- optional entries:
    branch = 'develop', -- only needed if different from default branch
    location = 'parser', -- only needed if the parser is in subdirectory of a "monorepo"
    generate = true, -- only needed if repo does not contain pre-generated src/parser.c
  },
  tier = 1, -- stable: track versioned releases instead of latest commit
  -- optional entries:
  requires = { 'vim' }, -- if the queries inherit from another language
  readme_note = "an example language",
}
```

2. If the parser name is not the same as the Vim filetype, add an entry to the `filetypes` table in `plugin/filetypes.lua`:

```lua
  zimbu = { 'zu' },
```

3. Update the list of [supported languages] by running `make docs` (or `./scripts/update-readme.lua` if on Windows).

4. Test if both `:TSInstall zimbu` and `:TSInstallFromGrammar zimbu` work without errors (`:checkhealth treesitter` or `./scripts/check-parsers.lua zimbu`).

>[!IMPORTANT]
> You also need to add queries in order for the parser to actually be useful!

When you're done, open a Pull Request using the [provided template](.github/PULL_REQUEST_TEMPLATE/new_language.md), e.g. using `gh pr create -B main -T new_language`.

## Queries

To add (or edit existing) queries, create a corresponding `runtime/queries/zimbu/*.scm` file:

- `highlights.scm` used for syntax highlighting,
- `injections.scm` used to specify nodes whose content should be parsed as a different language;
- `folds.scm`; used to define folds;
- `match.scm`: used to specify matching keywords for `%`;
- `locals.scm`: used to extract keyword definitions, scopes, references, etc. (not used in this plugin).
- `indents.scm`; used to control indentation.

See [tree-sitter queries] for a basic description of the query language. The following tools can be helpful when writing or editing queries:
* [ts_query_ls] is a language server for treesitter queries, which can validate, autocomplete, and format. This tool can also be used as an offline linter and formatter (accessible through `make lintquery`, `make checkquery`, `make formatquery` targets).
* Neovim's `:InspectTree` will show the parsed tree for a buffer and highlight the text corresponding to any given node (and vice versa).
* `:EditQuery` opens a "playground" where you can write query patterns and see which parts of the buffer are captured by each capture.

>[!IMPORTANT]
> The valid captures that can be used in queries is different for each editor, so you cannot just copy them, e.g., from Helix or the parser repositories. For Neovim, all valid captures are listed below. You can verify that your changes adhere to this by running `make lintquery`.

>[!IMPORTANT]
> Since grammars can change constantly, it is important to make sure that the patterns in a query are actually valid for the parser specified in nvim-treesitter's manifest. This can be verified using `make checkquery` (which requires the parser to be installed in the default directory(!) through `nvim-treesitter`). Opening the query in Neovim with the parser installed will also show all invalid patterns, either via [ts_query_ls] or Neovim's builtin query-linter.

>[!TIP]
> Before opening a PR, run `make query` to format, lint, and check all queries.

#### Inheriting languages

If your language is an extension of a language (TypeScript is an extension of JavaScript for
example), you can include the queries from your base language by adding the following _as the first
line of your file_:

```query
; inherits: lang1,(optionallang)
```

If you want to inherit a language, but don't want the languages inheriting from yours to inherit it,
you can mark the language as optional (by putting it between parenthesis).

>[!IMPORTANT]
> All patterns must be valid for every language that inherits them, whose grammar may lack some of the nodes. Run `./scripts/check-queries.lua` to check this for all installed parsers, since `make checkquery` can miss such errors.

#### Formatting

All queries are expected to follow a standard format, with every node on a single line and indented by two spaces for each level of nesting. You can automatically format the bundled queries by running `make formatquery`.

Should you need to preserve a specific format for a node, you can exempt it (and all contained nodes) by placing before it
```query
; format-ignore
```

### Highlights

Syntax highlighting is specified in a `highlights.scm` query, which assigns treesitter nodes to captures that can be assigned a highlight group. This feature is implemented in Neovim and documented at [`:h treesitter-highlight`](https://neovim.io/doc/user/treesitter.html#treesitter-highlight).
Note that your color scheme needs to define (or link) these captures as highlight groups. You can use Neovim's built-in `:Inspect` function to see exactly which highlight groups are applied at a given position.

The valid captures are listed below.

#### Identifiers

```query
@variable                    ; various variable names
@variable.builtin            ; built-in variable names (e.g. `this`, and predefined names whose value depends on the program or environment, e.g. `stdout` / `__name__`)
@variable.parameter          ; parameters of a function
@variable.parameter.builtin  ; special parameters (e.g. `_` as a parameter name, and implicit ones like `it` in Kotlin or `value` in C# setters)
@variable.member             ; object and struct fields (declarations, accesses, and in literals like `Foo { x = 1 }`)

@constant          ; constant identifiers, including enum members
@constant.builtin  ; built-in constant values (e.g. `nil` / `null` / `undefined`, and fixed words used as values)
@constant.macro    ; constants defined by the preprocessor (including in conditions, e.g. `#ifdef FOO`)

@module            ; modules or namespaces
@module.builtin    ; built-in modules or namespaces
@label             ; GOTO and other labels (e.g. `label:` in C), including heredoc labels and language tags (e.g. `@en` in `"chat"@en` in Turtle)
```

#### Literals

```query
@string                 ; string literals, including quoted file names in imports and unquoted words that stand for a string
@string.documentation   ; string documenting code (e.g. Python docstrings)
@string.regexp          ; regular expressions
@string.escape          ; escape sequences
@string.special         ; other special strings (e.g. dates)
@string.special.symbol  ; symbols or atoms
@string.special.url     ; URIs (e.g. hyperlinks)
@string.special.path    ; filenames without quotes

@character              ; character literals
@character.special      ; special characters (e.g. wildcards, including `_` in patterns and `*` in imports, or flags in format specifiers, e.g. `!r` in `{x!r}` in Python)

@boolean                ; boolean literals
@number                 ; numeric literals, including units (e.g. `px` in `10px`) and hex colors (e.g. `#fff`)
@number.float           ; floating-point number literals
```

#### Types

```query
@type             ; type or class definitions and annotations, including type parameters (e.g. `T` in `Foo<T>`)
@type.builtin     ; built-in types
@type.definition  ; identifiers in type definitions (e.g. `typedef <type> <identifier>` in C)

@attribute          ; attribute annotations (e.g. Python decorators, Rust lifetimes)
@attribute.builtin  ; builtin annotations (e.g. `@property` in Python)
@property           ; the key in key/value pairs (e.g. in data formats or object literals; not struct fields)
```

#### Functions

```query
@function             ; function definitions
@function.builtin     ; built-in functions (and instructions in assembly languages)
@function.call        ; function calls
@function.macro       ; preprocessor macros (and macros in Lisps that are not special forms)

@function.method      ; method definitions
@function.method.call ; method calls

@constructor          ; constructor calls and definitions (but `Foo` in `new Foo()` is `@type`)
@operator             ; symbolic operators (e.g. `+` / `*`, arrows that operate on values, e.g. `<-` for assignment, and symbols that build a type, e.g. `?` in `int? x`)
```

#### Keywords

```query
@keyword                   ; keywords not fitting into specific categories (including declarations like `let` / `var` / `const`)
@keyword.coroutine         ; keywords that start, suspend, or wait for concurrent work (e.g. `go` in Go, `async/await` in Python; not locks)
@keyword.function          ; keywords that define a function or anything else that can be called (e.g. `func` in Go, `def` in Python, `fun`, `lambda`, `macro`, `constructor`, including symbols that start a lambda, e.g. `\` in Haskell)
@keyword.operator          ; operators that are English words, i.e., take operands and yield a value (e.g. `and` / `or`, `new`, `typeof`, `as` for casts)
@keyword.import            ; keywords for including or exporting modules (e.g. `import` / `from` in Python, `use` in Rust, `using` in C#), including all other keywords in these statements (e.g. `as`, `hiding`)
@keyword.type              ; keywords that declare or extend namespaces and composite types (e.g. `struct`, `enum`, `interface`, `type` / `typedef`, `extension`, `module` / `namespace` declarations)
@keyword.modifier          ; keywords modifying other constructs (e.g. `static`, `public`, `const` as a type qualifier, `rec`, `asc`)
@keyword.repeat            ; keywords related to loops (e.g. `for` / `while`), including `in` / `of` in loops and comprehensions and `break` / `continue`
@keyword.return            ; keywords like `return` and `yield`
@keyword.debug             ; keywords related to debugging (e.g. `assert`, `debugger`)
@keyword.exception         ; keywords related to exceptions (e.g. `throw` / `catch`)

@keyword.conditional         ; keywords related to conditionals (e.g. `if` / `else`, `switch` / `case` / `default` / `fallthrough`)
@keyword.conditional.ternary ; ternary operator (e.g. `?` / `:`)

@keyword.directive         ; preprocessor directives, shebangs, and other instructions to the compiler, assembler, or parser (e.g. pragmas, `<!DOCTYPE>`)
@keyword.directive.define  ; preprocessor definition directives (e.g. `#define` / `#undef`)
```

#### Punctuation

```query
@punctuation.delimiter ; delimiters (e.g. `;` / `.` / `,`, including `?.`, `::` as path separator, and arrows that separate syntax, e.g. `->` for return types)
@punctuation.bracket   ; brackets (e.g. `()` / `{}` / `[]`)
@punctuation.special   ; special symbols (e.g. `{}` in string interpolation, template delimiters `{{ }}` / `{% %}`, `...` for variadic parameters and spread values, and sigils that mark what follows)
```

#### Comments

```query
@comment               ; line and block comments
@comment.documentation ; comments documenting code

@comment.error         ; error-type comments (e.g. `ERROR`, `FIXME`, `DEPRECATED`)
@comment.warning       ; warning-type comments (e.g. `WARNING`, `FIX`, `HACK`)
@comment.todo          ; todo-type comments (e.g. `TODO`, `WIP`)
@comment.note          ; note-type comments (e.g. `NOTE`, `INFO`, `XXX`)
```

#### Markup

Mainly for markup languages.

```query
@markup.strong         ; bold text
@markup.italic         ; italic text
@markup.strikethrough  ; struck-through text
@markup.underline      ; underlined text (only for literal underline markup!)

@markup.heading        ; headings, titles (including markers), and section names in config files
@markup.heading.1      ; top-level heading
@markup.heading.2      ; section heading
@markup.heading.3      ; subsection heading
@markup.heading.4      ; and so on
@markup.heading.5      ; and so forth
@markup.heading.6      ; six levels ought to be enough for anybody

@markup.quote          ; block quotes
@markup.math           ; math environments (e.g. `$ ... $` in LaTeX)

@markup.link           ; text references, footnotes, citations, etc.
@markup.link.label     ; link, reference descriptions
@markup.link.url       ; URL-style links

@markup.raw            ; literal or verbatim text (e.g. inline code)
@markup.raw.block      ; literal or verbatim text as a stand-alone block
                       ; (use priority 90 for blocks with injections)

@markup.list           ; list markers
@markup.list.checked   ; checked todo-style list markers
@markup.list.unchecked ; unchecked todo-style list markers
```

```query
@diff.plus       ; added text (for diff files)
@diff.minus      ; deleted text (for diff files)
@diff.delta      ; changed text (for diff files)
```

```query
@tag           ; XML-style tag names (and similar), including components (e.g. `<Foo />` in JSX)
@tag.builtin   ; builtin tag names (e.g. HTML5 tags)
@tag.attribute ; XML-style tag attributes
@tag.delimiter ; XML-style tag delimiters
```

#### Non-highlighting captures

```query
@conceal ; captures that are only meant to be concealed
```

>[!TIP]
> * See [`:h tree-sitter-highlight-conceal`](https://neovim.io/doc/user/treesitter.html#treesitter-highlight-conceal).
> * The capture should be meaningful to allow proper highlighting when `set conceallevel=0`.
> * A conceal can be restricted to part of the capture via the [`#offset!` directive](https://neovim.io/doc/user/treesitter.html#treesitter-directive-offset%21).

```query
@spell   ; for defining regions to be spellchecked
@nospell ; for defining regions that should NOT be spellchecked
```

>[!TIP]
> The main types of nodes that should be spell checked are
> - comments (except commented-out code, e.g. s-expression comments, and generated text, e.g. in git messages)
> - strings; where it makes sense. Strings that have interpolation or are typically used for non text purposes are not spell checked (e.g. bash).

#### Conventions

* Capture keywords by their role in the language, not by their spelling. For example, `const x = 1` is `@keyword` (like `let`), but `const int` in C is `@keyword.modifier`; `using` that brings names into scope is `@keyword.import`, but a `using` resource declaration in C# is `@keyword`; `new Foo()` is `@keyword.operator`, but `new` in `public new void Foo()` in C# is `@keyword.modifier`, and `new` that defines a constructor is `@keyword.function`.
  The same holds for words with several roles: `in` is `@keyword.operator` in the test `x in xs`, but `@keyword.repeat` in `for x in xs` and `@keyword.modifier` in `interface Foo<in T>`; `default` is `@keyword.conditional` in a `switch`, but `@keyword.modifier` for a method in a Java interface. Use the most common role for the general pattern and nested patterns for the others.
* Some keywords can also be used as names (e.g. `prefix` in Swift or `where` in Kotlin), and the grammar may still have the keyword as a child of the identifier. Capture these only in the constructs where they are keywords (e.g. `(operator_declaration "prefix" @keyword)`), and check that a variable with this name is not highlighted as a keyword.
* Use keyword captures only for keywords. Library functions that act like keywords (e.g. `raise` in F# or `error` in Haskell) are `@function.builtin`; exceptions are Lisps (see below), shells, functions that import modules (e.g. `require` in Lua), and functions for loops, branches, or returning from a function (e.g. `return` in R).
* Conditional compilation with keywords of its own (e.g. `#if`, `$if` in V, `%rep` in NASM) is `@keyword.directive`. Ordinary code that runs at compile time keeps its captures (e.g. `comptime` in Zig is `@keyword.modifier`, and `when` in Nim is `@keyword.conditional`).
* Distinguish definitions from uses, and functions from methods: `@function` and `@function.method` are only for the name in a definition, `@function.call` and `@function.method.call` for calls. Functions defined in the body of a class (or interface, trait, etc.) are methods, and so are calls on an object (`x.foo()`). In a definition without parameters (e.g. `foo = 1` in functional languages), the name is `@variable`.
* Capture struct and object fields as `@variable.member` in declarations and accesses, even if the language calls them properties; `@property` is for keys in key/value pairs without a declared type (data formats, JavaScript objects, settings).
* Capture symbols by what they do: `@punctuation.delimiter` if they separate parts or access a member (`.`, `::`, `$` in R), `@operator` if they operate on values or types (`..` in ranges, `?` in `int? x`), and `@punctuation.special` if they only mark what follows or precedes (`...` in `f(xs...)`, `*` in `f(*args)`, `?` of an optional parameter, `~` of a labeled argument in OCaml). The `@` of an attribute has the capture of the attribute.
* Command-line options (e.g. `-l` in a shell script) are `@variable.parameter`; other unquoted arguments are `@string`.
* Capture arrows (`->`, `=>`, `<-`, …) according to one of two categories:
  - Arrows that *separate parts of a construct* are `@punctuation.delimiter`, like `.` and `:` in the same roles in other languages. These are arrows for member access (`p->x`), return and function types (`-> T`, `a -> b`), match and case arms (`pattern => expr`), lambda and clause bodies (`x => x + 1`), and key–value pairs (`"key" => value`).
  - Arrows that *operate on values* are `@operator`, like `=`. These are arrows for assignment and binding (`x <- 1`, `x <- action` in `do` blocks), channel operations (`ch <- v`), pipes, logical implication, and relations.

  If a language uses the same arrow in both categories, use nested patterns to distinguish them (e.g. Fortran `=>` for pointer assignment and for renames).
* Capture special forms and core macros of Lisps that correspond to keywords in other languages (e.g. `if`, `let`, `defun`, `loop`) with the specific keyword capture; use `@function.macro` for other macros. `&` before rest parameters is `@punctuation.special`.
* For ALL_CAPS constants, use
  ```query
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))
  ```
  unless the language assigns meaning to capitalization (e.g. Ruby constants).

#### Predicates

Captures can be restricted according to node contents using [predicates](https://neovim.io/doc/user/treesitter.html#treesitter-predicates).

>[!IMPORTANT]
> Prefer the simplest predicate that works, i.e., earlier predicates in this list:
>
> 1. `#eq?` (literal match)
> 2. `#any-of?` (one of several literal matches)
> 3. `#lua-match?` (match against a [Lua pattern](https://neovim.io/doc/user/luaref.html#lua-pattern))
> 4. `#match?`/`#vim-match?` (match against a [Vim regular expression](https://neovim.io/doc/user/pattern.html#regexp)
>
> Every pattern with a predicate costs one call per matching node, so the number of such patterns for a frequent node (e.g. `identifier`) matters more than the kind of predicate; see [Performance](#performance).

>[!TIP]
> Use `#has-ancestor?` only for nodes that can be nested at any depth (e.g. names in the patterns of a parameter); otherwise, list the possible parents. It walks up the tree for every matching node.

Besides those provided by Neovim, nvim-treesitter also implements

```query
#kind-eq?      ; checks whether a capture corresponds to a given set of nodes
#any-kind-eq?  ; checks whether any of a list of captures corresponds to a given set of nodes
```

#### Directives

Nodes contain metadata that can be modified via [directives](https://neovim.io/doc/user/treesitter.html#treesitter-directives).

#### Priority

Captures can be assigned a priority to control precedence of highlights via the
`#set! priority <number>` directive (see [`:h treesitter-highlight-priority`](https://neovim.io/doc/user/treesitter.html#treesitter-highlight-priority)). This is useful for controlling conflicts with injected languages or when inheriting queries from other languages.

>[!NOTE]
> The default priority for treesitter highlights is `100`; queries should only
set priorities between `90` and `120`, to avoid conflict with other sources of highlighting (such as diagnostics or LSP semantic tokens).

>[!TIP]
> Precedence is also influenced by pattern order in a query file: if several patterns capture the same node, the last one wins. Put general patterns (e.g. `(identifier) @variable`, lists of all keywords) before specific ones. If possible, try to achieve the correct result by reordering patterns before resorting to explicit priorities.

>[!NOTE]
> Captures on a node usually take precedence over those on its parents, regardless of pattern order. A capture on a parent is therefore only visible where its children have none. The exception is nodes that start at the same position: if the pattern for the parent also has to match a later sibling (e.g. `(call . (_) @function.call . (argument_list))`), the capture on the parent can win.

>[!IMPORTANT]
> The tests in `tests/query/highlights` check that a node has the expected capture, not that this capture wins. Use `:Inspect` to verify what is actually visible.

#### Performance

Neovim returns captures in document order, so a pattern that has captured a node but is not complete yet holds back all later captures. Some pattern shapes make this last until the parent node ends, which delays highlighting and makes it quadratic for large nodes:

* Do not follow a capture with an optional or repeated node in the same parent. Use a separate pattern instead:
  ```query
  ; bad: waits for `toc:` until the section ends
  (section
    command: _ @module
    toc: (brack_group
      (_) @markup.heading.3)?
    text: (curly_group
      (_) @markup.heading.3))

  ; good
  (section
    command: _ @module
    text: (curly_group
      (_) @markup.heading.3))

  (section
    toc: (brack_group
      (_) @markup.heading.3))
  ```
* Anchor later siblings with `.` where possible, and use field names for them.
* If a predicate needs a node from the start of a large parent (e.g. a tag name), take it from the end instead (e.g. the end tag).
* Do not use a wildcard as parent (`(_ "{" (varname) "}")`); list the possible parent nodes. Leave out a parent that is not needed to identify the child.
* Avoid repeated captures (`(comment)+ @comment.documentation`) for nodes that can occur in long runs.
* Merge patterns that differ only in the words of an `#eq?` or `#any-of?` predicate, unless another pattern for the same node lies between them.

Loading a query takes time as well, which delays opening the first file of a language. Lists of sibling nodes are expensive for nodes that occur in many places, such as expressions; use a wildcard with `#kind-eq?` instead:
```query
; bad: takes 600 ms to load in Idris
((exp_name) @function.call
  .
  [
    (exp_name)
    (literal)
    ; ... 16 more
  ])

; good: 20 ms
((exp_name) @function.call
  .
  _ @_next
  (#kind-eq? @_next "exp_name" "literal"))
```
`#kind-eq?` only accepts named nodes; for others (e.g. `"("`), compare the text with `#any-of?`. Also leave out parents that are not needed to identify the child. Run `./scripts/check-queries.lua idris` to see how long the queries of a language take to load.

### Injections

Language injections are controlled by `injections.scm` queries, which specify nodes that should be parsed as a different language. This feature is implemented in Neovim and documented at
[`:h treesitter-language-injections](https://neovim.io/doc/user/treesitter.html#treesitter-language-injections).

The valid captures are:

```query
@injection.language ; dynamic detection of the injection language (i.e. the text of the captured node describes the language)
@injection.content  ; region for the dynamically detected language
@injection.filename ; indicates that the captured node’s text may contain a filename; the corresponding filetype is then looked-up up via vim.filetype.match() and treated as the name of a language that should be used to re-parse the `@injection.content`
```

>[!TIP]
> When writing injection queries, try to ensure that each captured node is only matched by a single pattern.

### Folds

You can define folds for a given language by adding a `folds.scm` query. This is implemented in Neovim. The only valid capture is `@fold`:

```query
(function_definition) @fold ; fold this node
```

Folds should be given to nodes with defined start and end delimiters/patterns, or to consecutive nodes which are part of the same conceptual "grouping", such as consecutive line comments or import statements. The following items are valid fold candidates:

- Function/method definitions
- Class/interface/trait definitions
- Switch/match statements, and individual match arms
- Execution blocks (such as those found in conditional statements or loops)
- Parameter/argument lists
- Array/object/string expressions
- Consecutive import statements, consecutive line comments

The following items would *not* be valid fold candidates:

- Multiline assignment statements
- Multiline property access expressions

As a rule of thumb, these highlight captures usually reside in or around objects which should be folded:

- `@function`, `@function.method`
- `@keyword.import`, `@keyword.conditional`, `@keyword.repeat`
- `@comment`, `@comment.documentation`
- `@string`, `@string.documentation`
- `@markup.heading.x`, `@markup.list`

### Matching keywords

Matching keywords (e.g. `if` / `else` / `end`) are specified in a `match.scm` query, which is used for `%` and the other mappings of the matchit plugin. This feature is implemented in Neovim and documented at [`:h treesitter-match`](https://neovim.io/doc/user/treesitter.html#treesitter-match). Brackets are matched without a query, so languages that only have these do not need one.

The valid captures are:

```query
@match                ; keywords (or delimiters) that have matching ones (e.g. `if` / `else` / `end`)
@match.function       ; keywords that leave a function (e.g. `return`)
@match.loop           ; keywords inside a loop (e.g. `break` / `continue`, or `do` after the condition)
@match.case           ; keywords for alternatives between delimiters (e.g. `case` / `default` in C, `\item` in LaTeX)

@match.scope          ; nodes that contain matching keywords
@match.scope.function ; same, for both `@match` and `@match.function`
@match.scope.loop     ; same, for both `@match` and `@match.loop`
@match.scope.case     ; same, for both `@match` and `@match.case`
```

A `@match` only matches those with the same innermost scope (of any kind), and a `@match.loop` only those with the same name and the same innermost `@match.scope.loop` (similarly for the others). If a keyword has both captures, `@match` takes precedence. For example, for loops in Lua:

```query
(while_statement) @match.scope.loop

(while_statement
  [
    "while"
    "end"
  ] @match @match.loop)

(while_statement
  "do" @match.loop)

(break_statement) @match.loop
```

Here, `%` goes from `while` to `end` and back; from `do`, it goes to each `break` and then to `end`.

#### Conventions

* Use `@match` for all keywords that divide a node into parts (e.g. `else`, `catch`), and the captures with a name for those that should be skipped when going from one part to the next.
* Also add the name to the keywords at the beginning and end of its scope, so that, e.g., `%` goes from the last `break` to the end of the loop. Leave this out if `%` should only go from one keyword with the name to another (e.g. `\item` in LaTeX).
* Use `@match.case` only if the alternatives are between brackets or other delimiters. If the statement begins and ends with a keyword (e.g. `case` / `esac` in Bash) or has no end (e.g. `match` in Python), use `@match`.
* If a keyword is also used in nodes that are not a scope, include its parent in the pattern. Otherwise, e.g., `%` would go from `if` to the `end` of a loop inside it.
* Every `@match` needs a scope around it. Keywords that are siblings without a common parent of their own (e.g. `{% if %}` / `{% endif %}` in Twig) cannot be matched.

### Indents

>[!WARNING]
> Treesitter-based indentation is still experimental and likely to have breaking changes in the future.

Indentation for a language is controlled by `indents.scm` queries. The following captures can be used to set the indentation for nodes, either relative or absolute

* `@indent.begin` specifies that the next line should be indented.  Multiple
indents on the same line get collapsed, e.g.,
```query
  (
   (if_statement)
   (ERROR "else") @indent.begin
  )
```
You can also `#set! indent.immediate` to permit the next line to indent even when the block intended to be indented has no content yet. (This can improve interactive typing.)
For example for Python,
```query
 ((if_statement) @indent.begin
   (#set! indent.immediate 1))
```
will allow
```python
  if True:<CR>
      # Auto indent to here
```

* `@indent.end` is used to specify that the indented region ends and any text subsequent to the capture should be dedented.

* `@indent.branch` is used to specify that a dedented region starts at the line _including_ the captured nodes.

* `@indent.dedent` specifies dedenting starting on the _next_ line.

* `@indent.auto` behaves like Vim's [`autoindent`](https://neovim.io/doc/user/options.html#'autoindent') buffer option (copy whatever the indentation of previous line is when opening a new line after it).

* `@indent.ignore` specifies that no indent should be added to this node.

* `@indent.zero` sets the indentation of this node to 0 (i.e., removes _all_ indentation).

* `@indent.align` can be used to specify blocks that should have the same indentation.
This allows
```
  foo(a,
      b,
      c)
```
as well as
```
  foo(
    a,
    b,
    c)
```
and
```
  foo(
    a,
    b,
    c
  )
```
To specify the delimiters to align at, `#set! indent.open_delimiter` and
`indent.close_delimiter`, e.g.,
```query
 ((argument_list) @indent.align
  (#set! indent.open_delimiter "(")
  (#set! indent.close_delimiter ")"))
```
For some languages, the last line of an `indent.align` block must not be
the same indent as the natural next line.
For example in Python,

```python
  if (a > b and
      c < d):
      pass
```
is not correct, whereas
```python
  if (a > b and
	c < d):
      pass
```
would be correctly indented.  This behavior may be selected by setting
`indent.avoid_last_matching_next`. For example,
```query
 (if_statement
  condition: (parenthesized_expression) @indent.align
  (#set! indent.open_delimiter "(")
  (#set! indent.close_delimiter ")")
  (#set! indent.avoid_last_matching_next 1)
 )
```
specifies that the last line of an `@indent.align` capture
should be additionally indented to avoid clashing with the indent of the first
line of the block inside an `if`.

### Locals

Locals are used to keep track of definitions and references in local or global
scopes, see [upstream
documentation](https://tree-sitter.github.io/tree-sitter/syntax-highlighting#local-variables).
Note that nvim-treesitter uses more specific subcaptures for definitions and
**does not use locals** (for highlighting or any other purpose). These queries
are only provided for limited backwards compatibility.

```query
@local.definition            ; various definitions
@local.definition.constant   ; constants
@local.definition.function   ; functions
@local.definition.method     ; methods
@local.definition.var        ; variables
@local.definition.parameter  ; parameters
@local.definition.macro      ; preprocessor macros
@local.definition.type       ; types or classes
@local.definition.field      ; fields or properties
@local.definition.enum       ; enumerations
@local.definition.namespace  ; modules or namespaces
@local.definition.import     ; imported names
@local.definition.associated ; the associated type of a variable

@local.scope                 ; scope block
@local.reference             ; identifier reference
```

#### Definition scope

You can set the scope of a definition by setting the `scope` property on the definition.

For example, a JavaScript function declaration creates a scope. The function name is captured as the definition.
This means that the function definition would only be available WITHIN the scope of the function, which is not the case.
The definition can be used in the scope the function was defined in.

```javascript
function doSomething() {}

doSomething(); // Should point to the declaration as the definition
```

```query
(function_declaration
  ((identifier) @local.definition.var)
   (#set! definition.var.scope "parent"))
```

Possible scope values are:

- `parent`: The definition is valid in the containing scope and one more scope above that scope
- `global`: The definition is valid in the root scope
- `local`: The definition is valid in the containing scope. This is the default behavior


[supported languages]: https://github.com/nvim-treesitter/nvim-treesitter/SUPPORTED_LANGUAGES.md
[tree-sitter queries]: https://tree-sitter.github.io/tree-sitter/using-parsers/queries/index.html
[ts_query_ls]: https://github.com/ribru17/ts_query_ls
