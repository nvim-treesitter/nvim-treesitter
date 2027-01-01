# Supported languages

The following is a list of languages for which a parser can be installed through `:TSInstall`.

Legend:
- **Tier:** _stable_ (updates follow semver releases), _unstable_ (updates follow HEAD), _unmaintained_ (no automatic updates), or _unsupported_ (known to be broken, cannot be installed)
- **Queries** available for **H**ighlights, **F**olds, **I**ndents, In**J**ections, **L**ocals, **M**atching keywords

<!--This section of the README is automatically updated by a CI job-->
<!--parserinfo-->
Language | Tier | Queries
-------- |:----:|:-------:
[ada](https://github.com/briot/tree-sitter-ada) | unstable | `HF JLM`
[agda](https://github.com/tree-sitter/tree-sitter-agda) | unstable | `HF J  `
[angular](https://github.com/dlvandenberg/tree-sitter-angular) | unstable | `HFIJLM`
[apex](https://github.com/aheber/tree-sitter-sfapex) | unstable | `HF JLM`
[arduino](https://github.com/tree-sitter-grammars/tree-sitter-arduino) | unstable | `HFIJLM`
[asm](https://github.com/RubixDev/tree-sitter-asm) | unstable | `H  J  `
[astro](https://github.com/virchau13/tree-sitter-astro) | unstable | `HFIJLM`
[authzed](https://github.com/mleonidas/tree-sitter-authzed) | unstable | `H  J  `
[awk](https://github.com/Beaglefoot/tree-sitter-awk) | unstable | `H  J M`
[bash](https://github.com/tree-sitter/tree-sitter-bash) | unstable | `HFIJLM`
[bass](https://github.com/vito/tree-sitter-bass) | unstable | `HFIJL `
[beancount](https://github.com/polarmutex/tree-sitter-beancount) | unstable | `HF J  `
[bibtex](https://github.com/NvimTeX/tree-sitter-bibtex) | unstable | `HFIJ  `
[bicep](https://github.com/tree-sitter-grammars/tree-sitter-bicep) | unstable | `HFIJL `
[bitbake](https://github.com/tree-sitter-grammars/tree-sitter-bitbake) | unstable | `HFIJLM`
[blade](https://github.com/EmranMR/tree-sitter-blade) | unstable | `HFIJ M`
[bp](https://github.com/ambroisie/tree-sitter-bp)[^bp] | stable | `HFIJL `
[bpftrace](https://github.com/sgruszka/tree-sitter-bpftrace) | stable | `HF J  `
[brightscript](https://github.com/ajdelcimmuto/tree-sitter-brightscript) | unstable | `HFIJ M`
[c](https://github.com/tree-sitter-grammars/tree-sitter-c) | unstable | `HFIJLM`
[c3](https://github.com/c3lang/tree-sitter-c3) | stable | `HFIJ M`
[c_sharp](https://github.com/tree-sitter/tree-sitter-c-sharp) | stable | `HF JLM`
[caddy](https://github.com/opa-oz/tree-sitter-caddy) | unstable | `HFIJ  `
[cairo](https://github.com/tree-sitter-grammars/tree-sitter-cairo) | unstable | `HFIJL `
[capnp](https://github.com/tree-sitter-grammars/tree-sitter-capnp) | unstable | `HFIJL `
[chatito](https://github.com/tree-sitter-grammars/tree-sitter-chatito) | unstable | `HFIJL `
[circom](https://github.com/Decurity/tree-sitter-circom) | unstable | `HF JL `
[clojure](https://github.com/clj-commons/tree-sitter-clojure) | unstable | `HF JL `
[cmake](https://github.com/uyha/tree-sitter-cmake) | stable | `HFIJ M`
[comment](https://github.com/tree-sitter-grammars/tree-sitter-comment) | unstable | `H     `
[commonlisp](https://github.com/tree-sitter-grammars/tree-sitter-commonlisp) | unstable | `HF JL `
[cooklang](https://github.com/addcninblue/tree-sitter-cooklang) | unstable | `H  J  `
[corn](https://github.com/corn-config/tree-sitter-corn) | unstable | `HFIJL `
[cpon](https://github.com/tree-sitter-grammars/tree-sitter-cpon) | unstable | `HFIJL `
[cpp](https://github.com/tree-sitter/tree-sitter-cpp) | unstable | `HFIJLM`
[css](https://github.com/tree-sitter/tree-sitter-css) | unstable | `HFIJ  `
[cst](https://github.com/tree-sitter-grammars/tree-sitter-cst)[^cst] | unstable | `H     `
[csv](https://github.com/tree-sitter-grammars/tree-sitter-csv) | unstable | `H     `
[cuda](https://github.com/tree-sitter-grammars/tree-sitter-cuda) | stable | `HFIJLM`
[cue](https://github.com/cue-lang/tree-sitter-cue) | stable | `HFIJL `
[d](https://github.com/gdamore/tree-sitter-d) | stable | `HFIJLM`
[dart](https://github.com/UserNobody14/tree-sitter-dart) | unstable | `HFIJLM`
[desktop](https://github.com/ValdezFOmar/tree-sitter-desktop) | stable | `HF J  `
[devicetree](https://github.com/joelspadin/tree-sitter-devicetree) | unstable | `HFIJLM`
[dhall](https://github.com/waves/tree-sitter-dhall) | unstable | `HF J M`
[diff](https://github.com/tree-sitter-grammars/tree-sitter-diff) | unstable | `HF J  `
[disassembly](https://github.com/ColinKennedy/tree-sitter-disassembly) | unstable | `H  J  `
[djot](https://github.com/treeman/tree-sitter-djot) | unmaintained | `HFIJLM`
[dockerfile](https://github.com/camdencheek/tree-sitter-dockerfile) | unstable | `H  J M`
[dot](https://github.com/rydesun/tree-sitter-dot) | unstable | `HFIJ  `
[doxygen](https://github.com/tree-sitter-grammars/tree-sitter-doxygen) | unstable | `H IJ M`
[dtd](https://github.com/tree-sitter-grammars/tree-sitter-xml) | unstable | `HF JLM`
[earthfile](https://github.com/glehmann/tree-sitter-earthfile) | unstable | `H  J M`
[ebnf](https://github.com/RubixDev/ebnf) | unstable | `H  J  `
ecma (queries only)[^ecma] | unstable | `HFIJLM`
[editorconfig](https://github.com/ValdezFOmar/tree-sitter-editorconfig) | stable | `HF J  `
[eds](https://github.com/uyha/tree-sitter-eds) | unstable | `HF    `
[eex](https://github.com/connorlay/tree-sitter-eex) | unmaintained | `H  J  `
[elixir](https://github.com/elixir-lang/tree-sitter-elixir) | unstable | `HFIJLM`
[elm](https://github.com/elm-tooling/tree-sitter-elm) | unstable | `HF J M`
[elsa](https://github.com/glapa-grossklag/tree-sitter-elsa) | unstable | `HFIJL `
[elvish](https://github.com/elves/tree-sitter-elvish) | unstable | `H  J  `
[embedded_template](https://github.com/tree-sitter/tree-sitter-embedded-template) | unstable | `H  J  `
[enforce](https://github.com/simonvic/tree-sitter-enforce) | stable | `HFIJLM`
[erlang](https://github.com/WhatsApp/tree-sitter-erlang) | stable | `HF J M`
[expl3](https://github.com/NvimTeX/tree-sitter-expl3)[^expl3] | unstable | `HF J  `
[facility](https://github.com/FacilityApi/tree-sitter-facility) | unstable | `HFIJ  `
[faust](https://github.com/khiner/tree-sitter-faust) | stable | `H  J M`
[fennel](https://github.com/alexmozaidze/tree-sitter-fennel) | unstable | `HF JL `
[fidl](https://github.com/google/tree-sitter-fidl) | unstable | `HF J  `
[firrtl](https://github.com/tree-sitter-grammars/tree-sitter-firrtl) | unstable | `HFIJL `
[fish](https://github.com/ram02z/tree-sitter-fish) | unstable | `HFIJLM`
[foam](https://github.com/FoamScience/tree-sitter-foam) | unstable | `HFIJL `
[forth](https://github.com/AlexanderBrevig/tree-sitter-forth) | unstable | `HFIJL `
[fortran](https://github.com/stadelmanma/tree-sitter-fortran) | unstable | `HFIJ M`
[fsh](https://github.com/mgramigna/tree-sitter-fsh) | unstable | `H  J  `
[fsharp](https://github.com/ionide/tree-sitter-fsharp) | unstable | `H  J M`
[func](https://github.com/tree-sitter-grammars/tree-sitter-func) | unstable | `H  J  `
[gap](https://github.com/gap-system/tree-sitter-gap)[^gap] | unstable | `HF JLM`
[gaptst](https://github.com/gap-system/tree-sitter-gaptst)[^gaptst] | unstable | `HF J M`
[gdscript](https://github.com/PrestonKnopp/tree-sitter-gdscript)[^gdscript] | unmaintained | `HFIJLM`
[gdshader](https://github.com/airblast-dev/tree-sitter-gdshader) | unstable | `H  J M`
[git_config](https://github.com/the-mikedavis/tree-sitter-git-config) | unstable | `HF J  `
[git_rebase](https://github.com/the-mikedavis/tree-sitter-git-rebase) | unstable | `H  J  `
[gitattributes](https://github.com/tree-sitter-grammars/tree-sitter-gitattributes) | unstable | `H  JL `
[gitcommit](https://github.com/gbprod/tree-sitter-gitcommit) | unstable | `H  J  `
[gitignore](https://github.com/shunsambongi/tree-sitter-gitignore) | unmaintained | `H  J  `
[gleam](https://github.com/gleam-lang/tree-sitter-gleam) | unstable | `HFIJL `
[glimmer](https://github.com/ember-tooling/tree-sitter-glimmer)[^glimmer] | unstable | `HFIJLM`
[glimmer_javascript](https://github.com/ember-tooling/tree-sitter-glimmer-javascript) | unstable | `HFIJLM`
[glimmer_typescript](https://github.com/ember-tooling/tree-sitter-glimmer-typescript) | stable | `HFIJ M`
[glsl](https://github.com/tree-sitter-grammars/tree-sitter-glsl) | unstable | `HFIJLM`
[gn](https://github.com/tree-sitter-grammars/tree-sitter-gn) | unstable | `HFIJL `
[gnuplot](https://github.com/dpezto/tree-sitter-gnuplot) | stable | `HF J M`
[go](https://github.com/stefanvanburen/tree-sitter-go) | stable | `HFIJLM`
[goctl](https://github.com/chaozwn/tree-sitter-goctl) | unstable | `HFIJ  `
[godot_resource](https://github.com/PrestonKnopp/tree-sitter-godot-resource)[^godot_resource] | unstable | `HF JL `
[gomod](https://github.com/camdencheek/tree-sitter-go-mod) | unstable | `H  J  `
[gosum](https://github.com/tree-sitter-grammars/tree-sitter-go-sum) | unstable | `H     `
[gotmpl](https://github.com/ngalaiko/tree-sitter-go-template) | unstable | `HF JLM`
[gowork](https://github.com/omertuc/tree-sitter-go-work) | unmaintained | `H  J  `
[gpg](https://github.com/tree-sitter-grammars/tree-sitter-gpg-config) | unstable | `H  J  `
[graphql](https://github.com/joowani/tree-sitter-graphql) | unstable | `H IJ  `
[gren](https://github.com/gren-lang/tree-sitter-gren) | unstable | `H  J M`
[groovy](https://github.com/murtaza64/tree-sitter-groovy) | unstable | `HFIJLM`
[groq](https://github.com/ajrussellaudio/tree-sitter-groq) | unstable | `HFIJ  `
[gstlaunch](https://github.com/tree-sitter-grammars/tree-sitter-gstlaunch) | unstable | `H     `
[hack](https://github.com/slackhq/tree-sitter-hack) | unmaintained | `H  J M`
[hare](https://github.com/tree-sitter-grammars/tree-sitter-hare) | unstable | `HFIJLM`
[haskell](https://github.com/tree-sitter-grammars/tree-sitter-haskell) | unstable | `HF JLM`
[haskell_persistent](https://github.com/MercuryTechnologies/tree-sitter-haskell-persistent) | unstable | `HF J  `
[hcl](https://github.com/tree-sitter-grammars/tree-sitter-hcl) | unstable | `HFIJ M`
[heex](https://github.com/phoenixframework/tree-sitter-heex) | unstable | `HFIJLM`
[helm](https://github.com/ngalaiko/tree-sitter-go-template) | unstable | `HF JLM`
[hjson](https://github.com/winston0410/tree-sitter-hjson) | unmaintained | `HFIJL `
[hlsl](https://github.com/tree-sitter-grammars/tree-sitter-hlsl) | unstable | `HFIJLM`
[hocon](https://github.com/antosha417/tree-sitter-hocon) | unmaintained | `HF J  `
[hoon](https://github.com/urbit-pilled/tree-sitter-hoon) | unstable | `HF JL `
[html](https://github.com/tree-sitter-grammars/tree-sitter-html) | unstable | `HFIJLM`
html_tags (queries only)[^html_tags] | unstable | `H IJ M`
[htmldjango](https://github.com/interdependence/tree-sitter-htmldjango) | unstable | `HFIJ M`
[http](https://github.com/rest-nvim/tree-sitter-http) | unstable | `HF J  `
[hurl](https://github.com/pfeiferj/tree-sitter-hurl) | stable | `HFIJ  `
[hyprlang](https://github.com/tree-sitter-grammars/tree-sitter-hyprlang) | unstable | `HFIJ  `
[idl](https://github.com/cathaysia/tree-sitter-idl) | unstable | `H IJ M`
[idris](https://github.com/kayhide/tree-sitter-idris) | stable | `HF JLM`
[ini](https://github.com/justinmk/tree-sitter-ini) | unstable | `HF J  `
[inko](https://github.com/inko-lang/tree-sitter-inko) | stable | `HFIJL `
[ispc](https://github.com/tree-sitter-grammars/tree-sitter-ispc) | unstable | `HFIJLM`
[janet_simple](https://github.com/sogaiu/tree-sitter-janet-simple) | unstable | `HF JL `
[java](https://github.com/tree-sitter/tree-sitter-java) | unstable | `HFIJLM`
[javadoc](https://github.com/rmuir/tree-sitter-javadoc) | unstable | `H IJ  `
[javascript](https://github.com/tree-sitter/tree-sitter-javascript) | unstable | `HFIJLM`
[jinja](https://github.com/cathaysia/tree-sitter-jinja)[^jinja] | unmaintained | `H  J M`
[jinja_inline](https://github.com/cathaysia/tree-sitter-jinja)[^jinja_inline] | unmaintained | `H  J  `
[jjdescription](https://github.com/ribru17/tree-sitter-jjdescription) | stable | `H  J  `
[jq](https://github.com/flurie/tree-sitter-jq) | unstable | `H  JLM`
[jsdoc](https://github.com/tree-sitter/tree-sitter-jsdoc) | unstable | `H     `
[json](https://github.com/tree-sitter/tree-sitter-json) | unstable | `HFIJL `
[json5](https://github.com/Joakker/tree-sitter-json5) | unstable | `H  J  `
[jsonnet](https://github.com/sourcegraph/tree-sitter-jsonnet) | unstable | `HF JLM`
jsx (queries only)[^jsx] | unstable | `HFIJ M`
[julia](https://github.com/tree-sitter-grammars/tree-sitter-julia) | unstable | `HFIJLM`
[just](https://github.com/casey/tree-sitter-just) | unstable | `HFIJL `
[kcl](https://github.com/kcl-lang/tree-sitter-kcl) | stable | `HF J M`
[kconfig](https://github.com/tree-sitter-grammars/tree-sitter-kconfig) | unstable | `HFIJLM`
[kdl](https://github.com/tree-sitter-grammars/tree-sitter-kdl) | stable | `HFIJL `
[kitty](https://github.com/OXY2DEV/tree-sitter-kitty) | unstable | `H  J  `
[kos](https://github.com/kos-lang/tree-sitter-kos) | unstable | `HF JLM`
[kotlin](https://github.com/fwcd/tree-sitter-kotlin) | unstable | `HF JL `
[koto](https://github.com/koto-lang/tree-sitter-koto) | unstable | `HF JLM`
[kusto](https://github.com/Willem-J-an/tree-sitter-kusto) | unstable | `H  J  `
[lalrpop](https://github.com/traxys/tree-sitter-lalrpop) | unstable | `HF JL `
[latex](https://github.com/latex-lsp/tree-sitter-latex) | unstable | `HF J M`
[lean](https://github.com/tree-sitter-grammars/tree-sitter-lean) | unstable | `HF JLM`
[ledger](https://github.com/cbarrete/tree-sitter-ledger) | unstable | `HFIJ M`
[leo](https://github.com/r001/tree-sitter-leo) | unstable | `H IJ  `
[linkerscript](https://github.com/tree-sitter-grammars/tree-sitter-linkerscript) | unstable | `HFIJL `
[liquid](https://github.com/hankthetank27/tree-sitter-liquid) | unstable | `H  J M`
[liquidsoap](https://github.com/savonet/tree-sitter-liquidsoap) | stable | `HFIJLM`
[llvm](https://github.com/benwilliamgraham/tree-sitter-llvm) | unstable | `H  J  `
[lua](https://github.com/tree-sitter-grammars/tree-sitter-lua) | unstable | `HFIJLM`
[luadoc](https://github.com/tree-sitter-grammars/tree-sitter-luadoc) | unstable | `H     `
[luap](https://github.com/tree-sitter-grammars/tree-sitter-luap)[^luap] | unstable | `H     `
[luau](https://github.com/tree-sitter-grammars/tree-sitter-luau) | unstable | `HFIJLM`
[m68k](https://github.com/grahambates/tree-sitter-m68k) | unstable | `HF JLM`
[make](https://github.com/tree-sitter-grammars/tree-sitter-make) | unstable | `HF J M`
[markdown](https://github.com/tree-sitter-grammars/tree-sitter-markdown)[^markdown] | unstable | `HFIJ M`
[markdown_inline](https://github.com/tree-sitter-grammars/tree-sitter-markdown)[^markdown_inline] | unstable | `H  J  `
[matlab](https://github.com/acristoffers/tree-sitter-matlab) | unstable | `HFIJLM`
[menhir](https://github.com/tmcgilchrist/tree-sitter-menhir) | stable | `H  J  `
[mermaid](https://github.com/monaqa/tree-sitter-mermaid) | unstable | `HFIJ M`
[meson](https://github.com/tree-sitter-grammars/tree-sitter-meson) | unstable | `HFIJ M`
[mlir](https://github.com/artagnon/tree-sitter-mlir) | unstable | `H  JL `
[nasm](https://github.com/naclsn/tree-sitter-nasm) | unmaintained | `H  J  `
[nginx](https://github.com/opa-oz/tree-sitter-nginx) | unstable | `HF J  `
[nickel](https://github.com/nickel-lang/tree-sitter-nickel) | unstable | `H IJ M`
[nim](https://github.com/alaviss/tree-sitter-nim) | unstable | `HF JLM`
[nim_format_string](https://github.com/aMOPel/tree-sitter-nim-format-string) | unstable | `H  J  `
[ninja](https://github.com/alemuller/tree-sitter-ninja) | unmaintained | `HFIJ  `
[nix](https://github.com/nix-community/tree-sitter-nix) | unstable | `HFIJLM`
[nqc](https://github.com/tree-sitter-grammars/tree-sitter-nqc) | unstable | `HFIJLM`
[nu](https://github.com/nushell/tree-sitter-nu) | unstable | `HFIJ  `
[objc](https://github.com/tree-sitter-grammars/tree-sitter-objc) | unstable | `HFIJLM`
[objdump](https://github.com/ColinKennedy/tree-sitter-objdump) | unstable | `H  J  `
[ocaml](https://github.com/tree-sitter/tree-sitter-ocaml) | stable | `HFIJLM`
[ocaml_interface](https://github.com/tree-sitter/tree-sitter-ocaml) | stable | `HFIJLM`
[ocamllex](https://github.com/314eter/tree-sitter-ocamllex) | unstable | `H  J  `
[odin](https://github.com/tree-sitter-grammars/tree-sitter-odin) | unstable | `HFIJLM`
[pascal](https://github.com/Isopod/tree-sitter-pascal) | stable | `HFIJLM`
[passwd](https://github.com/ath3/tree-sitter-passwd) | unmaintained | `H     `
[pem](https://github.com/tree-sitter-grammars/tree-sitter-pem) | unstable | `HF J M`
[perl](https://github.com/tree-sitter-perl/tree-sitter-perl) | stable | `HF J  `
[php](https://github.com/tree-sitter/tree-sitter-php)[^php] | stable | `HFIJLM`
[php_only](https://github.com/tree-sitter/tree-sitter-php)[^php_only] | stable | `HFIJLM`
[phpdoc](https://github.com/claytonrcarter/tree-sitter-phpdoc) | unstable | `H     `
[pioasm](https://github.com/leo60228/tree-sitter-pioasm) | unstable | `H  J  `
[pkl](https://github.com/apple/tree-sitter-pkl) | stable | `HF J M`
[po](https://github.com/tree-sitter-grammars/tree-sitter-po) | unstable | `HF J  `
[pod](https://github.com/tree-sitter-perl/tree-sitter-pod) | unstable | `H    M`
[poe_filter](https://github.com/tree-sitter-grammars/tree-sitter-poe-filter)[^poe_filter] | unstable | `HFIJ  `
[pony](https://github.com/tree-sitter-grammars/tree-sitter-pony) | unstable | `HFIJLM`
[powershell](https://github.com/airbus-cert/tree-sitter-powershell) | stable | `HFIJL `
[printf](https://github.com/tree-sitter-grammars/tree-sitter-printf) | unstable | `H     `
[prisma](https://github.com/victorhqc/tree-sitter-prisma) | unstable | `HF J  `
[promql](https://github.com/MichaHoffmann/tree-sitter-promql) | unstable | `H  J  `
[properties](https://github.com/tree-sitter-grammars/tree-sitter-properties)[^properties] | unstable | `H  JL `
[proto](https://github.com/coder3101/tree-sitter-proto) | stable | `HFIJ  `
[prql](https://github.com/PRQL/tree-sitter-prql) | unstable | `H  J  `
[psv](https://github.com/tree-sitter-grammars/tree-sitter-csv) | unstable | `H     `
[pug](https://github.com/zealot128/tree-sitter-pug) | unstable | `H  J  `
[puppet](https://github.com/tree-sitter-grammars/tree-sitter-puppet) | unstable | `HFIJL `
[purescript](https://github.com/postsolar/tree-sitter-purescript) | unstable | `H  JLM`
[pymanifest](https://github.com/tree-sitter-grammars/tree-sitter-pymanifest) | unstable | `H  J  `
[python](https://github.com/tree-sitter/tree-sitter-python) | stable | `HFIJLM`
[ql](https://github.com/tree-sitter/tree-sitter-ql) | unstable | `HFIJLM`
[qmldir](https://github.com/tree-sitter-grammars/tree-sitter-qmldir) | unstable | `H  J  `
[qmljs](https://github.com/yuja/tree-sitter-qmljs) | stable | `HF J M`
[query](https://github.com/tree-sitter-grammars/tree-sitter-query)[^query] | unstable | `HFIJL `
[r](https://github.com/r-lib/tree-sitter-r) | stable | `H IJL `
[racket](https://github.com/6cdh/tree-sitter-racket) | unstable | `HF J  `
[ralph](https://github.com/alephium/tree-sitter-ralph) | unstable | `H  J  `
[rasi](https://github.com/Fymyte/tree-sitter-rasi) | unstable | `HFIJL `
[razor](https://github.com/tris203/tree-sitter-razor) | unstable | `HF J M`
[rbs](https://github.com/joker1007/tree-sitter-rbs) | stable | `HFIJ M`
[re2c](https://github.com/tree-sitter-grammars/tree-sitter-re2c) | unstable | `HFIJL `
[readline](https://github.com/tree-sitter-grammars/tree-sitter-readline) | unstable | `HFIJ M`
[regex](https://github.com/tree-sitter/tree-sitter-regex) | unstable | `H     `
[rego](https://github.com/FallenAngel97/tree-sitter-rego) | unstable | `H  J  `
[requirements](https://github.com/tree-sitter-grammars/tree-sitter-requirements) | unstable | `H  J  `
[rescript](https://github.com/rescript-lang/tree-sitter-rescript) | unstable | `HFIJLM`
[rifleconf](https://github.com/purarue/tree-sitter-rifleconf) | unstable | `H  J  `
[rnoweb](https://github.com/bamonroe/tree-sitter-rnoweb) | unstable | `HF J  `
[robot](https://github.com/Hubro/tree-sitter-robot) | unstable | `HFIJ M`
[robots_txt](https://github.com/opa-oz/tree-sitter-robots-txt) | unstable | `H  J  `
[roc](https://github.com/faldor20/tree-sitter-roc) | unstable | `H IJL `
[ron](https://github.com/tree-sitter-grammars/tree-sitter-ron) | unstable | `HFIJL `
[rst](https://github.com/stsewd/tree-sitter-rst) | unstable | `H  JL `
[ruby](https://github.com/tree-sitter/tree-sitter-ruby) | unstable | `HFIJLM`
[runescript](https://github.com/LostCityRS/tree-sitter-runescript) | unstable | `H  J M`
[rust](https://github.com/tree-sitter/tree-sitter-rust) | unstable | `HFIJL `
[scala](https://github.com/tree-sitter/tree-sitter-scala) | stable | `HFIJLM`
[scfg](https://github.com/rockorager/tree-sitter-scfg) | unstable | `H  J  `
[scheme](https://github.com/6cdh/tree-sitter-scheme) | stable | `HF J  `
[scss](https://github.com/simeonoff/tree-sitter-scss) | unstable | `HFIJ  `
[sflog](https://github.com/aheber/tree-sitter-sfapex)[^sflog] | unstable | `H     `
[slang](https://github.com/tree-sitter-grammars/tree-sitter-slang)[^slang] | unstable | `HFIJLM`
[slim](https://github.com/theoo/tree-sitter-slim) | unstable | `HFIJL `
[slint](https://github.com/slint-ui/tree-sitter-slint) | unmaintained | `HFIJL `
[smali](https://github.com/tree-sitter-grammars/tree-sitter-smali) | unstable | `HFIJLM`
[smithy](https://github.com/indoorvivants/tree-sitter-smithy) | unstable | `H  J  `
[snakemake](https://github.com/osthomas/tree-sitter-snakemake) | unstable | `HFIJLM`
[snl](https://github.com/minijackson/tree-sitter-snl)[^snl] | unstable | `HFIJLM`
[solidity](https://github.com/JoranHonig/tree-sitter-solidity) | unstable | `HF J  `
[soql](https://github.com/aheber/tree-sitter-sfapex) | unstable | `H    M`
[sosl](https://github.com/aheber/tree-sitter-sfapex) | unstable | `H     `
[sourcepawn](https://github.com/nilshelmig/tree-sitter-sourcepawn) | unstable | `H  JLM`
[sparql](https://github.com/GordianDziwis/tree-sitter-sparql) | unstable | `HFIJL `
[sproto](https://github.com/hanxi/tree-sitter-sproto) | unstable | `HFIJ  `
[sql](https://github.com/derekstride/tree-sitter-sql) | unstable | `HFIJ M`
[squirrel](https://github.com/tree-sitter-grammars/tree-sitter-squirrel) | unstable | `HFIJLM`
[ssh_config](https://github.com/tree-sitter-grammars/tree-sitter-ssh-config) | unstable | `HFIJL `
[starlark](https://github.com/tree-sitter-grammars/tree-sitter-starlark) | unstable | `HFIJLM`
[strace](https://github.com/sigmaSd/tree-sitter-strace) | unstable | `H  J  `
[styled](https://github.com/mskelton/tree-sitter-styled) | unstable | `HFIJ  `
[supercollider](https://github.com/madskjeldgaard/tree-sitter-supercollider) | unstable | `HFIJL `
[superhtml](https://github.com/kristoff-it/superhtml) | stable | `H  J M`
[surface](https://github.com/connorlay/tree-sitter-surface) | unmaintained | `HFIJ M`
[svelte](https://github.com/tree-sitter-grammars/tree-sitter-svelte) | unstable | `HFIJLM`
[sway](https://github.com/FuelLabs/tree-sitter-sway.git) | unstable | `HFIJL `
[swift](https://github.com/alex-pinkus/tree-sitter-swift) | unstable | `HFIJLM`
[sxhkdrc](https://github.com/RaafatTurki/tree-sitter-sxhkdrc) | unmaintained | `HF J  `
[systemtap](https://github.com/ok-ryoko/tree-sitter-systemtap) | unmaintained | `HF JLM`
[systemverilog](https://github.com/gmlarumbe/tree-sitter-systemverilog) | unstable | `HF J M`
[t32](https://github.com/xasc/tree-sitter-t32) | stable | `HFIJL `
[tablegen](https://github.com/tree-sitter-grammars/tree-sitter-tablegen) | unstable | `HFIJL `
[tact](https://github.com/tact-lang/tree-sitter-tact) | unstable | `HFIJL `
[tcl](https://github.com/tree-sitter-grammars/tree-sitter-tcl) | unstable | `HFIJ  `
[teal](https://github.com/euclidianAce/tree-sitter-teal) | unstable | `HFIJLM`
[templ](https://github.com/vrischmann/tree-sitter-templ) | unstable | `HF J M`
[tera](https://github.com/uncenter/tree-sitter-tera) | stable | `H  J M`
[terraform](https://github.com/tree-sitter-grammars/tree-sitter-hcl) | unstable | `HFIJ M`
[test](https://github.com/tree-sitter-grammars/tree-sitter-test)[^test] | unstable | `HF J  `
[textproto](https://github.com/PorterAtGoogle/tree-sitter-textproto) | unstable | `HFIJ  `
[thrift](https://github.com/tree-sitter-grammars/tree-sitter-thrift) | unstable | `HFIJL `
[tiger](https://github.com/ambroisie/tree-sitter-tiger) | unstable | `HFIJLM`
[tlaplus](https://github.com/tlaplus-community/tree-sitter-tlaplus) | unstable | `HF JLM`
[todotxt](https://github.com/arnarg/tree-sitter-todotxt) | unstable | `H     `
[toml](https://github.com/tree-sitter-grammars/tree-sitter-toml) | unstable | `HFIJL `
[tssexp](https://github.com/tree-sitter-grammars/tree-sitter-tssexp)[^tssexp] | unstable | `HF    `
[tsv](https://github.com/tree-sitter-grammars/tree-sitter-csv) | unstable | `H     `
[tsx](https://github.com/tree-sitter/tree-sitter-typescript) | unstable | `HFIJLM`
[turtle](https://github.com/GordianDziwis/tree-sitter-turtle) | unstable | `HFIJL `
[twig](https://github.com/gbprod/tree-sitter-twig) | unstable | `H  J  `
[typescript](https://github.com/tree-sitter/tree-sitter-typescript) | unstable | `HFIJLM`
[typespec](https://github.com/happenslol/tree-sitter-typespec) | unstable | `H IJ  `
[typoscript](https://github.com/Teddytrombone/tree-sitter-typoscript) | unstable | `HFIJ  `
[typst](https://github.com/uben0/tree-sitter-typst) | unstable | `HFIJ  `
[udev](https://github.com/tree-sitter-grammars/tree-sitter-udev) | unstable | `H  JL `
[ungrammar](https://github.com/tree-sitter-grammars/tree-sitter-ungrammar) | unstable | `HFIJL `
[unison](https://github.com/kylegoetz/tree-sitter-unison) | unstable | `HF J M`
[usd](https://github.com/ColinKennedy/tree-sitter-usd) | stable | `HFIJL `
[uxntal](https://github.com/tree-sitter-grammars/tree-sitter-uxntal) | unstable | `HFIJL `
[v](https://github.com/vlang/v-analyzer) | unmaintained | `HFIJL `
[vala](https://github.com/vala-lang/tree-sitter-vala) | unstable | `HF J M`
[vento](https://github.com/ventojs/tree-sitter-vento) | unmaintained | `H  J M`
[vhdl](https://github.com/jpt13653903/tree-sitter-vhdl) | stable | `HFIJ M`
[vhs](https://github.com/charmbracelet/tree-sitter-vhs) | unstable | `H  J  `
[vim](https://github.com/tree-sitter-grammars/tree-sitter-vim) | unstable | `HF JLM`
[vimdoc](https://github.com/neovim/tree-sitter-vimdoc) | unstable | `HF J M`
[vrl](https://github.com/belltoy/tree-sitter-vrl) | stable | `HFIJL `
[vue](https://github.com/tree-sitter-grammars/tree-sitter-vue) | unstable | `HFIJ M`
[wgsl](https://github.com/szebniok/tree-sitter-wgsl) | unstable | `HFIJ M`
[wgsl_bevy](https://github.com/tree-sitter-grammars/tree-sitter-wgsl-bevy) | unstable | `HFI  M`
[wing](https://github.com/winglang/tree-sitter-wing) | unstable | `HF JL `
[wit](https://github.com/bytecodealliance/tree-sitter-wit) | stable | `HF J  `
[wxml](https://github.com/BlockLune/tree-sitter-wxml) | unstable | `HFIJ M`
[xcompose](https://github.com/tree-sitter-grammars/tree-sitter-xcompose) | unstable | `H  JL `
[xml](https://github.com/tree-sitter-grammars/tree-sitter-xml) | unstable | `HFIJLM`
[xresources](https://github.com/ValdezFOmar/tree-sitter-xresources) | stable | `HF JLM`
[yaml](https://github.com/tree-sitter-grammars/tree-sitter-yaml) | unstable | `HFIJL `
[yang](https://github.com/Hubro/tree-sitter-yang) | unmaintained | `HFIJ  `
[yuck](https://github.com/tree-sitter-grammars/tree-sitter-yuck) | unstable | `HFIJL `
[zig](https://github.com/tree-sitter-grammars/tree-sitter-zig) | unstable | `HFIJL `
[ziggy](https://github.com/kristoff-it/ziggy) | unstable | `H IJ  `
[ziggy_schema](https://github.com/kristoff-it/ziggy) | unstable | `H IJ  `
[zsh](https://github.com/georgeharker/tree-sitter-zsh) | stable | `HF JLM`
[^bp]: Android Blueprint
[^cst]: Tree-sitter CST output
[^ecma]: queries required by javascript, typescript, tsx, qmljs
[^expl3]: LaTeX3 programming layer
[^gap]: GAP system
[^gaptst]: GAP system test files
[^gdscript]: Godot
[^glimmer]: Glimmer and Ember
[^godot_resource]: Godot Resources
[^html_tags]: queries required by html, astro, vue, svelte
[^jinja]: basic highlighting
[^jinja_inline]: needed for full highlighting
[^jsx]: queries required by javascript, tsx
[^luap]: Lua patterns
[^markdown]: basic highlighting
[^markdown_inline]: needed for full highlighting
[^php]: PHP with embedded HTML
[^php_only]: PHP without embedded HTML
[^poe_filter]: Path of Exile item filter
[^properties]: Java properties files
[^query]: Tree-sitter query language
[^sflog]: Salesforce debug log
[^slang]: Shader Slang
[^snl]: EPICS Sequencer's SNL files
[^test]: Tree-sitter corpus tests
[^tssexp]: Tree-sitter S-expression output
<!--parserinfo-->
