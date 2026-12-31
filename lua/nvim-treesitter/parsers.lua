---@type nvim-ts.parsers
return {
  ada = {
    install_info = {
      revision = 'b1d2035a83c43c0c66bf249ef8188ddfd12b9ca0',
      url = 'https://github.com/briot/tree-sitter-ada',
    },
    tier = 2,
  },
  agda = {
    install_info = {
      revision = 'e8d47a6987effe34d5595baf321d82d3519a8527',
      url = 'https://github.com/tree-sitter/tree-sitter-agda',
    },
    tier = 2,
  },
  angular = {
    install_info = {
      revision = '38a8014ed5452cd6b7cf1399c00177a1f5374256',
      url = 'https://github.com/dlvandenberg/tree-sitter-angular',
    },
    requires = { 'html', 'html_tags' },
    tier = 2,
  },
  apex = {
    install_info = {
      location = 'apex',
      revision = '06b8d2dc9258066df4139592c876bf5c37ce9fe5',
      url = 'https://github.com/aheber/tree-sitter-sfapex',
    },
    tier = 2,
  },
  arduino = {
    install_info = {
      revision = '61f0cd47a108c3509603e8845df8952e72f41264',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-arduino',
    },
    requires = { 'cpp' },
    tier = 2,
  },
  asm = {
    install_info = {
      revision = '839741fef4dab5128952334624905c82b40c7133',
      url = 'https://github.com/RubixDev/tree-sitter-asm',
    },
    tier = 2,
  },
  astro = {
    install_info = {
      revision = '213f6e6973d9b456c6e50e86f19f66877e7ef0ee',
      url = 'https://github.com/virchau13/tree-sitter-astro',
    },
    requires = { 'html', 'html_tags' },
    tier = 2,
  },
  authzed = {
    install_info = {
      revision = '83e5c26a8687eb4688fe91d690c735cc3d21ad81',
      url = 'https://github.com/mleonidas/tree-sitter-authzed',
    },
    tier = 2,
  },
  awk = {
    install_info = {
      revision = '34bbdc7cce8e803096f47b625979e34c1be38127',
      url = 'https://github.com/Beaglefoot/tree-sitter-awk',
    },
    tier = 2,
  },
  bash = {
    install_info = {
      revision = 'a06c2e4415e9bc0346c6b86d401879ffb44058f7',
      url = 'https://github.com/tree-sitter/tree-sitter-bash',
    },
    tier = 2,
  },
  bass = {
    install_info = {
      revision = '28dc7059722be090d04cd751aed915b2fee2f89a',
      url = 'https://github.com/vito/tree-sitter-bass',
    },
    tier = 2,
  },
  beancount = {
    install_info = {
      revision = '97e38a1f9a20ec3d34ea9381bb45f2ba988c0de0',
      url = 'https://github.com/polarmutex/tree-sitter-beancount',
    },
    tier = 2,
  },
  bibtex = {
    install_info = {
      revision = 'cd1821a85065d19c8511a19792ba7de034747fe7',
      url = 'https://github.com/NvimTeX/tree-sitter-bibtex',
    },
    tier = 2,
  },
  bicep = {
    install_info = {
      revision = '77ee75bdaee080f3622251ca172aba223aeab8bd',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-bicep',
    },
    tier = 2,
  },
  bitbake = {
    install_info = {
      revision = 'c5db6f3f34a237665ae5fe307055434cfb7c0e0d',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-bitbake',
    },
    tier = 2,
  },
  blade = {
    install_info = {
      revision = 'b5291d1ba207a8ebb8383b2ecb8a8a6535210a50',
      url = 'https://github.com/EmranMR/tree-sitter-blade',
    },
    tier = 2,
  },
  bp = {
    install_info = {
      revision = 'v0.8.0',
      url = 'https://github.com/ambroisie/tree-sitter-bp',
    },
    readme_note = 'Android Blueprint',
    tier = 1,
  },
  bpftrace = {
    install_info = {
      revision = 'v0.6.2',
      url = 'https://github.com/sgruszka/tree-sitter-bpftrace',
    },
    tier = 1,
  },
  brightscript = {
    install_info = {
      revision = '0c534d56bb04778d0a3510bed5e720d1fe15cb76',
      url = 'https://github.com/ajdelcimmuto/tree-sitter-brightscript',
    },
    tier = 2,
  },
  c = {
    install_info = {
      revision = '878f846c4643d56b4095adb1c28710c93e13b595',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-c',
    },
    tier = 2,
  },
  c3 = {
    install_info = {
      revision = 'v13.0.1',
      url = 'https://github.com/c3lang/tree-sitter-c3',
    },
    tier = 1,
  },
  c_sharp = {
    install_info = {
      revision = 'v0.25.1',
      url = 'https://github.com/tree-sitter/tree-sitter-c-sharp',
    },
    tier = 1,
  },
  caddy = {
    install_info = {
      revision = '2b0dd9066900568a3d6b33dc51d2e271cb48bd92',
      url = 'https://github.com/opa-oz/tree-sitter-caddy',
    },
    tier = 2,
  },
  cairo = {
    install_info = {
      revision = '44353aae5424b6d2d9e4bd453c82ab9ef884ad9e',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-cairo',
    },
    tier = 2,
  },
  capnp = {
    install_info = {
      revision = 'a9236e530b502cdc417a98d21fe15760647ff57a',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-capnp',
    },
    tier = 2,
  },
  chatito = {
    install_info = {
      revision = '39cd55e87610010871db30e4bdad2cf312d858bd',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-chatito',
    },
    tier = 2,
  },
  circom = {
    install_info = {
      revision = '2b08e767722ba5474f5ae1d10158f78956602e2a',
      url = 'https://github.com/Decurity/tree-sitter-circom',
    },
    tier = 2,
  },
  clojure = {
    install_info = {
      revision = '56a4c9de7940d18bad086cce0815544e0ac2b7f6',
      url = 'https://github.com/clj-commons/tree-sitter-clojure',
    },
    tier = 2,
  },
  cmake = {
    install_info = {
      revision = 'v0.7.7',
      url = 'https://github.com/uyha/tree-sitter-cmake',
    },
    tier = 1,
  },
  comment = {
    install_info = {
      revision = '4cc62e0581a5801917c9c90159e709c980a52858',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-comment',
    },
    tier = 2,
  },
  commonlisp = {
    install_info = {
      generate = true,
      revision = '78bc7494c66c03b2f394758231b4afdda2199ccd',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-commonlisp',
    },
    tier = 2,
  },
  cooklang = {
    install_info = {
      revision = '4ebe237c1cf64cf3826fc249e9ec0988fe07e58e',
      url = 'https://github.com/addcninblue/tree-sitter-cooklang',
    },
    tier = 2,
  },
  corn = {
    install_info = {
      revision = '464654742cbfd3a3de560aba120998f1d5dfa844',
      url = 'https://github.com/corn-config/tree-sitter-corn',
    },
    tier = 2,
  },
  cpon = {
    install_info = {
      revision = '7e33868517039c00a8f0bb3821838b7714e75b78',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-cpon',
    },
    tier = 2,
  },
  cpp = {
    install_info = {
      revision = '70095df84e82f9d022ed884aaf6d002dca0cc11d',
      url = 'https://github.com/tree-sitter/tree-sitter-cpp',
    },
    requires = { 'c' },
    tier = 2,
  },
  css = {
    install_info = {
      revision = 'dda5cfc5722c429eaba1c910ca32c2c0c5bb1a3f',
      url = 'https://github.com/tree-sitter/tree-sitter-css',
    },
    tier = 2,
  },
  cst = {
    install_info = {
      revision = '7cf90ba553bd22f9ade01d88315798d3daf2e42c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-cst',
    },
    readme_note = 'Tree-sitter CST output',
    tier = 2,
  },
  csv = {
    install_info = {
      location = 'csv',
      revision = '8a3fa76c436c7774b65318ab3471678637169398',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-csv',
    },
    requires = { 'tsv' },
    tier = 2,
  },
  cuda = {
    install_info = {
      revision = 'v0.21.2',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-cuda',
    },
    requires = { 'cpp' },
    tier = 1,
  },
  cue = {
    install_info = {
      revision = 'v0.2.0',
      url = 'https://github.com/cue-lang/tree-sitter-cue',
    },
    tier = 1,
  },
  d = {
    install_info = {
      revision = 'v0.9.1',
      url = 'https://github.com/gdamore/tree-sitter-d',
    },
    tier = 1,
  },
  dart = {
    install_info = {
      revision = '0038280b774b65c1b89ba7fec50624d8baed9fe1',
      url = 'https://github.com/UserNobody14/tree-sitter-dart',
    },
    tier = 2,
  },
  desktop = {
    install_info = {
      revision = 'v1.1.1',
      url = 'https://github.com/ValdezFOmar/tree-sitter-desktop',
    },
    tier = 1,
  },
  devicetree = {
    install_info = {
      revision = 'e78bf56f206cb47bee28a217423acb651e076848',
      url = 'https://github.com/joelspadin/tree-sitter-devicetree',
    },
    tier = 2,
  },
  dhall = {
    install_info = {
      revision = '62013259b26ac210d5de1abf64cf1b047ef88000',
      url = 'https://github.com/waves/tree-sitter-dhall',
    },
    tier = 2,
  },
  diff = {
    install_info = {
      revision = '3f1a49f4033c037654cae6c5826d0d4a447f53cc',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-diff',
    },
    tier = 2,
  },
  disassembly = {
    install_info = {
      revision = '0229c0211dba909c5d45129ac784a3f4d49c243a',
      url = 'https://github.com/ColinKennedy/tree-sitter-disassembly',
    },
    tier = 2,
  },
  djot = {
    install_info = {
      revision = '759a61896ccb2200a4becec4443e768638a21d58',
      url = 'https://github.com/treeman/tree-sitter-djot',
    },
    tier = 3,
  },
  dockerfile = {
    install_info = {
      revision = '971acdd908568b4531b0ba28a445bf0bb720aba5',
      url = 'https://github.com/camdencheek/tree-sitter-dockerfile',
    },
    tier = 2,
  },
  dot = {
    install_info = {
      generate = true,
      revision = '80327abbba6f47530edeb0df9f11bd5d5c93c14d',
      url = 'https://github.com/rydesun/tree-sitter-dot',
    },
    tier = 2,
  },
  doxygen = {
    install_info = {
      revision = '2673dad31b78428e2f3e28fc0ce905792e9016af',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-doxygen',
    },
    tier = 2,
  },
  dtd = {
    install_info = {
      location = 'dtd',
      revision = 'e1c7ecca3858f3b014a5ac010eb297dea3d931f7',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-xml',
    },
    tier = 2,
  },
  earthfile = {
    install_info = {
      revision = '64ab242bda32567a0107ecce6408eab0f77718fb',
      url = 'https://github.com/glehmann/tree-sitter-earthfile',
    },
    tier = 2,
  },
  ebnf = {
    install_info = {
      location = 'crates/tree-sitter-ebnf',
      revision = '8e635b0b723c620774dfb8abf382a7f531894b40',
      url = 'https://github.com/RubixDev/ebnf',
    },
    tier = 2,
  },
  ecma = {
    readme_note = 'queries required by javascript, typescript, tsx, qmljs',
    tier = 2,
  },
  editorconfig = {
    install_info = {
      revision = 'v2.0.0',
      url = 'https://github.com/ValdezFOmar/tree-sitter-editorconfig',
    },
    tier = 1,
  },
  eds = {
    install_info = {
      revision = '26d529e6cfecde391a03c21d1474eb51e0285805',
      url = 'https://github.com/uyha/tree-sitter-eds',
    },
    tier = 2,
  },
  eex = {
    install_info = {
      generate = true,
      revision = 'f742f2fe327463335e8671a87c0b9b396905d1d1',
      url = 'https://github.com/connorlay/tree-sitter-eex',
    },
    tier = 3,
  },
  elixir = {
    install_info = {
      revision = '8361af680e6a25bd0cf2467f9134e452592fe841',
      url = 'https://github.com/elixir-lang/tree-sitter-elixir',
    },
    tier = 2,
  },
  elm = {
    install_info = {
      revision = 'e1e8fea161a1e66f3997855d316be2a43e4e956f',
      url = 'https://github.com/elm-tooling/tree-sitter-elm',
    },
    tier = 2,
  },
  elsa = {
    install_info = {
      revision = '0a66b2b3f3c1915e67ad2ef9f7dbd2a84820d9d7',
      url = 'https://github.com/glapa-grossklag/tree-sitter-elsa',
    },
    tier = 2,
  },
  elvish = {
    install_info = {
      revision = '5e7210d945425b77f82cbaebc5af4dd3e1ad40f5',
      url = 'https://github.com/elves/tree-sitter-elvish',
    },
    tier = 2,
  },
  embedded_template = {
    install_info = {
      revision = '3499d85f0a0d937c507a4a65368f2f63772786e1',
      url = 'https://github.com/tree-sitter/tree-sitter-embedded-template',
    },
    tier = 2,
  },
  enforce = {
    install_info = {
      revision = 'v0.4.1',
      url = 'https://github.com/simonvic/tree-sitter-enforce',
    },
    tier = 1,
  },
  erlang = {
    install_info = {
      revision = '0.23.0',
      url = 'https://github.com/WhatsApp/tree-sitter-erlang',
    },
    tier = 1,
  },
  expl3 = {
    install_info = {
      revision = '60b4297ba0289dfd20945d21b579e90b491b6355',
      url = 'https://github.com/NvimTeX/tree-sitter-expl3',
    },
    readme_note = 'LaTeX3 programming layer',
    tier = 2,
  },
  facility = {
    install_info = {
      revision = 'e4bfd3e960de9f4b4648acb1c92e9b95b47d8cfb',
      url = 'https://github.com/FacilityApi/tree-sitter-facility',
    },
    tier = 2,
  },
  faust = {
    install_info = {
      revision = 'v2.0.1',
      url = 'https://github.com/khiner/tree-sitter-faust',
    },
    tier = 1,
  },
  fennel = {
    install_info = {
      revision = '7221fb4f80dd74669e009c2094d6e03ab8c69836',
      url = 'https://github.com/alexmozaidze/tree-sitter-fennel',
    },
    tier = 2,
  },
  fidl = {
    install_info = {
      revision = 'bd81f6429a1539b05f52a4344bc9f6ac11d73d1f',
      url = 'https://github.com/google/tree-sitter-fidl',
    },
    tier = 2,
  },
  firrtl = {
    install_info = {
      revision = 'ca41b40915c69079c36242eaa45849201c53e89e',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-firrtl',
    },
    tier = 2,
  },
  fish = {
    install_info = {
      revision = 'b7f1d682941e0c62dfcd6bf9ef481638351bab16',
      url = 'https://github.com/ram02z/tree-sitter-fish',
    },
    tier = 2,
  },
  foam = {
    install_info = {
      revision = 'f72e493dadcca6a334c113b4cbaf864460541de4',
      url = 'https://github.com/FoamScience/tree-sitter-foam',
    },
    tier = 2,
  },
  forth = {
    install_info = {
      revision = '7190f2173060d19a2174c96bfb5b7c6f9745512b',
      url = 'https://github.com/AlexanderBrevig/tree-sitter-forth',
    },
    tier = 2,
  },
  fortran = {
    install_info = {
      revision = 'd05165a6f0bd044ba1f89865927a752dd5168e66',
      url = 'https://github.com/stadelmanma/tree-sitter-fortran',
    },
    tier = 2,
  },
  fsh = {
    install_info = {
      revision = 'fad2e175099a45efbc98f000cc196d3674cc45e0',
      url = 'https://github.com/mgramigna/tree-sitter-fsh',
    },
    tier = 2,
  },
  fsharp = {
    install_info = {
      location = 'fsharp',
      revision = '2e040feeae1044d9b763b592d83f829de5b4ec82',
      url = 'https://github.com/ionide/tree-sitter-fsharp',
    },
    tier = 2,
  },
  func = {
    install_info = {
      revision = 'ca78b0af32a4b68b0ec973b783deba3681005f40',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-func',
    },
    tier = 2,
  },
  gap = {
    install_info = {
      revision = '96fe2e49745ecd62b80cd19dca01fb52b83f93a1',
      url = 'https://github.com/gap-system/tree-sitter-gap',
    },
    readme_note = 'GAP system',
    tier = 2,
  },
  gaptst = {
    install_info = {
      revision = '69086d7627c03e1f4baf766bcef14c60d9e92331',
      url = 'https://github.com/gap-system/tree-sitter-gaptst',
    },
    readme_note = 'GAP system test files',
    requires = { 'gap' },
    tier = 2,
  },
  gdscript = {
    install_info = {
      revision = '9686853b696db07118ad110e440d6de0ca6498b4',
      url = 'https://github.com/PrestonKnopp/tree-sitter-gdscript',
    },
    readme_note = 'Godot',
    tier = 3,
  },
  gdshader = {
    install_info = {
      revision = '68268631c8b6dc093985f1246b099f81b30ea7d1',
      url = 'https://github.com/airblast-dev/tree-sitter-gdshader',
    },
    tier = 2,
  },
  git_config = {
    install_info = {
      revision = '3a61756a81a86291a0f48e3eeeaa0692b9981aa9',
      url = 'https://github.com/the-mikedavis/tree-sitter-git-config',
    },
    tier = 2,
  },
  git_rebase = {
    install_info = {
      revision = '32686d6b72980b36f876ae2d07719c9c3ed154e2',
      url = 'https://github.com/the-mikedavis/tree-sitter-git-rebase',
    },
    tier = 2,
  },
  gitattributes = {
    install_info = {
      revision = '7f48311d6b1a83c1a1f5a0c16f7b36e13002ca30',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-gitattributes',
    },
    tier = 2,
  },
  gitcommit = {
    install_info = {
      revision = '55a265cf763ec15d6e2d96bb206e3f5e30d82bae',
      url = 'https://github.com/gbprod/tree-sitter-gitcommit',
    },
    tier = 2,
  },
  gitignore = {
    install_info = {
      generate = true,
      revision = 'f4685bf11ac466dd278449bcfe5fd014e94aa504',
      url = 'https://github.com/shunsambongi/tree-sitter-gitignore',
    },
    tier = 3,
  },
  gleam = {
    install_info = {
      revision = 'fa6d0d94804f1b342e175865a3dbeb316ee5115e',
      url = 'https://github.com/gleam-lang/tree-sitter-gleam',
    },
    tier = 2,
  },
  glimmer = {
    install_info = {
      revision = 'c67a73679db2945a686ca45d3e5318d86138e72a',
      url = 'https://github.com/ember-tooling/tree-sitter-glimmer',
    },
    readme_note = 'Glimmer and Ember',
    tier = 2,
  },
  glimmer_javascript = {
    install_info = {
      revision = 'd9cf7a2f1dad3c6b660148eaf77e955d418fdb8b',
      url = 'https://github.com/ember-tooling/tree-sitter-glimmer-javascript',
    },
    requires = { 'ecma' },
    tier = 2,
  },
  glimmer_typescript = {
    install_info = {
      revision = 'v0.3.1',
      url = 'https://github.com/ember-tooling/tree-sitter-glimmer-typescript',
    },
    requires = { 'typescript' },
    tier = 1,
  },
  glsl = {
    install_info = {
      revision = 'efcc73be71fbe9aca568b6d0caf78c1db5c2404b',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-glsl',
    },
    requires = { 'c' },
    tier = 2,
  },
  gn = {
    install_info = {
      revision = 'e5eb1fcb6808c24cbbd5849330bc136febe00c08',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-gn',
    },
    readme_name = 'GN (Generate Ninja)',
    tier = 2,
  },
  gnuplot = {
    install_info = {
      revision = 'v5.0.0',
      url = 'https://github.com/dpezto/tree-sitter-gnuplot',
    },
    tier = 1,
  },
  go = {
    install_info = {
      revision = 'v0.25.2',
      url = 'https://github.com/stefanvanburen/tree-sitter-go',
    },
    tier = 1,
  },
  goctl = {
    install_info = {
      revision = '49c43532689fe1f53e8b9e009d0521cab02c432b',
      url = 'https://github.com/chaozwn/tree-sitter-goctl',
    },
    tier = 2,
  },
  godot_resource = {
    install_info = {
      revision = '302c1895f54bf74d53a08572f7b26a6614209adc',
      url = 'https://github.com/PrestonKnopp/tree-sitter-godot-resource',
    },
    readme_note = 'Godot Resources',
    tier = 2,
  },
  gomod = {
    install_info = {
      revision = '2e886870578eeba1927a2dc4bd2e2b3f598c5f9a',
      url = 'https://github.com/camdencheek/tree-sitter-go-mod',
    },
    tier = 2,
  },
  gosum = {
    install_info = {
      revision = 'f54d6a4e7659fce9de7305832895b25b6fc3b03c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-go-sum',
    },
    tier = 2,
  },
  gotmpl = {
    install_info = {
      revision = '06b2fd2ac32a7be71cdcf925eeeb868a68e2acde',
      url = 'https://github.com/ngalaiko/tree-sitter-go-template',
    },
    tier = 2,
  },
  gowork = {
    install_info = {
      generate = true,
      revision = '949a8a470559543857a62102c84700d291fc984c',
      url = 'https://github.com/omertuc/tree-sitter-go-work',
    },
    tier = 3,
  },
  gpg = {
    install_info = {
      revision = '95271efb4dd6dbfc6d9a487da9995b4b93a06ce6',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-gpg-config',
    },
    tier = 2,
  },
  graphql = {
    install_info = {
      revision = '53ca05c707af1d1d01185452378006881815a203',
      url = 'https://github.com/joowani/tree-sitter-graphql',
    },
    tier = 2,
  },
  gren = {
    install_info = {
      revision = 'cecd8ce9b18f1803d37682f33b6224978fd04d31',
      url = 'https://github.com/gren-lang/tree-sitter-gren',
    },
    tier = 2,
  },
  groovy = {
    install_info = {
      revision = '2a6ddd558b6aa39c5b77d8db9fe9baf817486b2c',
      url = 'https://github.com/murtaza64/tree-sitter-groovy',
    },
    tier = 2,
  },
  groq = {
    install_info = {
      revision = '1fa1ab0eb391a270957e8ad8c731b492e3645649',
      url = 'https://github.com/ajrussellaudio/tree-sitter-groq',
    },
    tier = 2,
  },
  gstlaunch = {
    install_info = {
      revision = '801457a55a776ff95b0a0ec9cb51b6727351e779',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-gstlaunch',
    },
    tier = 2,
  },
  hack = {
    install_info = {
      generate = true,
      revision = '1a7ded90288189746c54861ac144ede97df95081',
      url = 'https://github.com/slackhq/tree-sitter-hack',
    },
    tier = 3,
  },
  hare = {
    install_info = {
      revision = '7425b8cfc2fa6eb97be955e4e1303a46b1ea21da',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-hare',
    },
    tier = 2,
  },
  haskell = {
    install_info = {
      generate = true,
      revision = '93a66d79eb90c5e81bd4a2d71694c749bdf69c95',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-haskell',
    },
    tier = 2,
  },
  haskell_persistent = {
    install_info = {
      revision = '577259b4068b2c281c9ebf94c109bd50a74d5857',
      url = 'https://github.com/MercuryTechnologies/tree-sitter-haskell-persistent',
    },
    tier = 2,
  },
  hcl = {
    install_info = {
      revision = 'ab500d33245a48ddd76a95e75877c26711d31120',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-hcl',
    },
    tier = 2,
  },
  heex = {
    install_info = {
      revision = '5842537f734d7c12685bf27d6005313e3e5a47a0',
      url = 'https://github.com/phoenixframework/tree-sitter-heex',
    },
    tier = 2,
  },
  helm = {
    install_info = {
      location = 'dialects/helm',
      revision = '06b2fd2ac32a7be71cdcf925eeeb868a68e2acde',
      url = 'https://github.com/ngalaiko/tree-sitter-go-template',
    },
    tier = 2,
  },
  hjson = {
    install_info = {
      generate = true,
      revision = '02fa3b79b3ff9a296066da6277adfc3f26cbc9e0',
      url = 'https://github.com/winston0410/tree-sitter-hjson',
    },
    requires = { 'json' },
    tier = 3,
  },
  hlsl = {
    install_info = {
      revision = '5df514dff95c2af6ddafb75b7daafc524b4f4adc',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-hlsl',
    },
    requires = { 'cpp' },
    tier = 2,
  },
  hocon = {
    install_info = {
      revision = 'c390f10519ae69fdb03b3e5764f5592fb6924bcc',
      url = 'https://github.com/antosha417/tree-sitter-hocon',
    },
    tier = 3,
  },
  hoon = {
    install_info = {
      revision = '1545137aadcc63660c47db9ad98d02fa602655d0',
      url = 'https://github.com/urbit-pilled/tree-sitter-hoon',
    },
    tier = 2,
  },
  html = {
    install_info = {
      revision = '7112154f8297daeacebb8b87e4487362ce35bb0c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-html',
    },
    requires = { 'html_tags' },
    tier = 2,
  },
  html_tags = {
    readme_note = 'queries required by html, astro, vue, svelte',
    tier = 2,
  },
  htmldjango = {
    install_info = {
      revision = 'a10318892603d9a0b925df7cc7771a840304b997',
      url = 'https://github.com/interdependence/tree-sitter-htmldjango',
    },
    tier = 2,
  },
  http = {
    install_info = {
      revision = 'db8b4398de90b6d0b6c780aba96aaa2cd8e9202c',
      url = 'https://github.com/rest-nvim/tree-sitter-http',
    },
    tier = 2,
  },
  hurl = {
    install_info = {
      revision = 'v1.8.0',
      url = 'https://github.com/pfeiferj/tree-sitter-hurl',
    },
    tier = 1,
  },
  hyprlang = {
    install_info = {
      revision = 'e4f30407068eb1d1a077822668bb3f2add888124',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-hyprlang',
    },
    tier = 2,
  },
  idl = {
    install_info = {
      revision = 'bba2a7b82ee5a6619463da9871adf4bdc7ff08c6',
      url = 'https://github.com/cathaysia/tree-sitter-idl',
    },
    tier = 2,
  },
  idris = {
    install_info = {
      revision = 'v0.1.0',
      url = 'https://github.com/kayhide/tree-sitter-idris',
    },
    tier = 1,
  },
  ini = {
    install_info = {
      revision = 'e4018b5176132b4f3c5d6e61cea383f42288d0f5',
      url = 'https://github.com/justinmk/tree-sitter-ini',
    },
    tier = 2,
  },
  inko = {
    install_info = {
      revision = 'v0.9.0',
      url = 'https://github.com/inko-lang/tree-sitter-inko',
    },
    tier = 1,
  },
  ispc = {
    install_info = {
      revision = '2beea753511cffdab5a8a35d308029a7fc1ed7f6',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-ispc',
    },
    requires = { 'c' },
    tier = 2,
  },
  janet_simple = {
    install_info = {
      revision = '3c1bdcfff374138da03a1db25c75efce623910fe',
      url = 'https://github.com/sogaiu/tree-sitter-janet-simple',
    },
    tier = 2,
  },
  java = {
    install_info = {
      revision = 'e10607b45ff745f5f876bfa3e94fbcc6b44bdc11',
      url = 'https://github.com/tree-sitter/tree-sitter-java',
    },
    tier = 2,
  },
  javadoc = {
    install_info = {
      revision = '13287f1ea408d1f3a7f88b7fcc72c2b4e64e3e0f',
      url = 'https://github.com/rmuir/tree-sitter-javadoc',
    },
    tier = 2,
  },
  javascript = {
    install_info = {
      revision = '58404d8cf191d69f2674a8fd507bd5776f46cb11',
      url = 'https://github.com/tree-sitter/tree-sitter-javascript',
    },
    requires = { 'ecma', 'jsx' },
    tier = 2,
  },
  jinja = {
    install_info = {
      location = 'tree-sitter-jinja',
      revision = 'v0.13.1',
      url = 'https://github.com/cathaysia/tree-sitter-jinja',
    },
    readme_note = 'basic highlighting',
    requires = { 'jinja_inline' },
    tier = 3,
  },
  jinja_inline = {
    install_info = {
      location = 'tree-sitter-jinja_inline',
      revision = 'v0.13.1',
      url = 'https://github.com/cathaysia/tree-sitter-jinja',
    },
    readme_note = 'needed for full highlighting',
    tier = 3,
  },
  jjdescription = {
    install_info = {
      revision = 'v1.0.3',
      url = 'https://github.com/ribru17/tree-sitter-jjdescription',
    },
    tier = 1,
  },
  jq = {
    install_info = {
      generate = true,
      revision = 'c204e36d2c3c6fce1f57950b12cabcc24e5cc4d9',
      url = 'https://github.com/flurie/tree-sitter-jq',
    },
    tier = 2,
  },
  jsdoc = {
    install_info = {
      revision = '658d18dcdddb75c760363faa4963427a7c6b52db',
      url = 'https://github.com/tree-sitter/tree-sitter-jsdoc',
    },
    tier = 2,
  },
  json = {
    install_info = {
      revision = '254c42a6476413b776221e03982ac8ae159eeb72',
      url = 'https://github.com/tree-sitter/tree-sitter-json',
    },
    tier = 2,
  },
  json5 = {
    install_info = {
      revision = '248b8564567087d7866be76569b182f6dd7e14e9',
      url = 'https://github.com/Joakker/tree-sitter-json5',
    },
    tier = 2,
  },
  jsonnet = {
    install_info = {
      revision = 'ddd075f1939aed8147b7aa67f042eda3fce22790',
      url = 'https://github.com/sourcegraph/tree-sitter-jsonnet',
    },
    tier = 2,
  },
  jsx = {
    readme_note = 'queries required by javascript, tsx',
    tier = 2,
  },
  julia = {
    install_info = {
      generate = true,
      revision = '8417f730c0604d6ddf6e7fb90fb76d1c54453a37',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-julia',
    },
    tier = 2,
  },
  just = {
    install_info = {
      revision = '5685543a6e64f66335e25518c9ae8ffa1dae3d01',
      url = 'https://github.com/casey/tree-sitter-just',
    },
    tier = 2,
  },
  kcl = {
    install_info = {
      revision = 'v0.2.0',
      url = 'https://github.com/kcl-lang/tree-sitter-kcl',
    },
    tier = 1,
  },
  kconfig = {
    install_info = {
      revision = '4776588e854c235bb15403cda49b2cf09c1927d0',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-kconfig',
    },
    tier = 2,
  },
  kdl = {
    install_info = {
      revision = 'v2.0.0',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-kdl',
    },
    tier = 1,
  },
  kitty = {
    install_info = {
      revision = '0e3eca6e786356bd37b1633f5e8b5a1c864333c1',
      url = 'https://github.com/OXY2DEV/tree-sitter-kitty',
    },
    tier = 2,
  },
  kos = {
    install_info = {
      revision = 'a7338629da17c5246dc2129cd2a493a6ee59e922',
      url = 'https://github.com/kos-lang/tree-sitter-kos',
    },
    tier = 2,
  },
  kotlin = {
    install_info = {
      revision = 'd6af96d2e23ef0a8ff5ab512864378cf08fba311',
      url = 'https://github.com/fwcd/tree-sitter-kotlin',
    },
    tier = 2,
  },
  koto = {
    install_info = {
      revision = 'e8d41cbaca867aa1b0213e1fc1caeaf593da7bf7',
      url = 'https://github.com/koto-lang/tree-sitter-koto',
    },
    tier = 2,
  },
  kusto = {
    install_info = {
      revision = '8353a1296607d6ba33db7c7e312226e5fc83e8ce',
      url = 'https://github.com/Willem-J-an/tree-sitter-kusto',
    },
    tier = 2,
  },
  lalrpop = {
    install_info = {
      revision = '27b0f7bb55b4cabd8f01a933d9ee6a49dbfc2192',
      url = 'https://github.com/traxys/tree-sitter-lalrpop',
    },
    tier = 2,
  },
  latex = {
    install_info = {
      generate = true,
      revision = '1d8222213289185a99ca1098c4cd67742e4d71e6',
      url = 'https://github.com/latex-lsp/tree-sitter-latex',
    },
    tier = 2,
  },
  lean = {
    install_info = {
      generate = true,
      revision = 'abde1ba2c73f701451975e009a08d3d283555632',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-lean',
    },
    tier = 2,
  },
  ledger = {
    install_info = {
      revision = 'd5f3973cfe2d42f98819336ce6334ada75b7696f',
      url = 'https://github.com/cbarrete/tree-sitter-ledger',
    },
    tier = 2,
  },
  leo = {
    install_info = {
      revision = '6bc5564917edacd070afc4d33cf5e2e677831ea9',
      url = 'https://github.com/r001/tree-sitter-leo',
    },
    tier = 2,
  },
  linkerscript = {
    install_info = {
      revision = '827f02d40fb2da27815d68bb6b9687aff543e6b5',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-linkerscript',
    },
    tier = 2,
  },
  liquid = {
    install_info = {
      revision = 'e45dbac8c5fa95b1f0e00e7e0c04bc8855823391',
      url = 'https://github.com/hankthetank27/tree-sitter-liquid',
    },
    tier = 2,
  },
  liquidsoap = {
    install_info = {
      revision = 'v1.2.5',
      url = 'https://github.com/savonet/tree-sitter-liquidsoap',
    },
    tier = 1,
  },
  llvm = {
    install_info = {
      revision = '2914786ae6774d4c4e25a230f4afe16aa68fe1c1',
      url = 'https://github.com/benwilliamgraham/tree-sitter-llvm',
    },
    tier = 2,
  },
  lua = {
    install_info = {
      revision = '2eb7203be0ef826d96b097b9d144a5f0ddb71b15',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-lua',
    },
    tier = 2,
  },
  luadoc = {
    install_info = {
      revision = 'b84cf3d64fc406ae155ba421bbcaf507b1e6f059',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-luadoc',
    },
    tier = 2,
  },
  luap = {
    install_info = {
      revision = 'ccdc36e82e9fc2dc483320f4111f53f7162755f6',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-luap',
    },
    readme_note = 'Lua patterns',
    tier = 2,
  },
  luau = {
    install_info = {
      revision = '8c7009de9cec5db2327ec70317104c3048027d2e',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-luau',
    },
    requires = { 'lua' },
    tier = 2,
  },
  m68k = {
    install_info = {
      revision = 'ab9f2ad96db56619d05a6474a52e3dbdd705a637',
      url = 'https://github.com/grahambates/tree-sitter-m68k',
    },
    tier = 2,
  },
  make = {
    install_info = {
      revision = 'b96175ccd8f5419a1b781db4551b19bce7540f5a',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-make',
    },
    tier = 2,
  },
  markdown = {
    install_info = {
      location = 'tree-sitter-markdown',
      revision = 'a17750cc77a990ed1995a148dc1fc32acc6929eb',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-markdown',
    },
    readme_note = 'basic highlighting',
    requires = { 'markdown_inline' },
    tier = 2,
  },
  markdown_inline = {
    install_info = {
      location = 'tree-sitter-markdown-inline',
      revision = 'a17750cc77a990ed1995a148dc1fc32acc6929eb',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-markdown',
    },
    readme_note = 'needed for full highlighting',
    tier = 2,
  },
  matlab = {
    install_info = {
      revision = '057bdcc339a102c17e6fe33573e098fa46ffd49e',
      url = 'https://github.com/acristoffers/tree-sitter-matlab',
    },
    tier = 2,
  },
  menhir = {
    install_info = {
      revision = 'v0.6.1',
      url = 'https://github.com/tmcgilchrist/tree-sitter-menhir',
    },
    tier = 1,
  },
  mermaid = {
    install_info = {
      revision = '90ae195b31933ceb9d079abfa8a3ad0a36fee4cc',
      url = 'https://github.com/monaqa/tree-sitter-mermaid',
    },
    tier = 2,
  },
  meson = {
    install_info = {
      revision = '6142ade1993c5ba4f4eaea28a58d08056177063c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-meson',
    },
    tier = 2,
  },
  mlir = {
    install_info = {
      generate = true,
      revision = '1f9d500117b15d8ef0cc80991225f89daed96c29',
      url = 'https://github.com/artagnon/tree-sitter-mlir',
    },
    tier = 2,
  },
  nasm = {
    install_info = {
      revision = 'd1b3638d017f2a8585e26dcfc66fe1df94185e30',
      url = 'https://github.com/naclsn/tree-sitter-nasm',
    },
    tier = 3,
  },
  nginx = {
    install_info = {
      revision = '7cdf006ed1addef698fc680ae31721950f85e5e9',
      url = 'https://github.com/opa-oz/tree-sitter-nginx',
    },
    tier = 2,
  },
  nickel = {
    install_info = {
      revision = '993603d47173b0b6098f92a4d6a89505f719fec2',
      url = 'https://github.com/nickel-lang/tree-sitter-nickel',
    },
    tier = 2,
  },
  nim = {
    install_info = {
      revision = 'ac72ba30d16edf0be021588a9301ede4accd6cf4',
      url = 'https://github.com/alaviss/tree-sitter-nim',
    },
    requires = { 'nim_format_string' },
    tier = 2,
  },
  nim_format_string = {
    install_info = {
      revision = 'd45f75022d147cda056e98bfba68222c9c8eca3a',
      url = 'https://github.com/aMOPel/tree-sitter-nim-format-string',
    },
    tier = 2,
  },
  ninja = {
    install_info = {
      generate = true,
      revision = '0a95cfdc0745b6ae82f60d3a339b37f19b7b9267',
      url = 'https://github.com/alemuller/tree-sitter-ninja',
    },
    tier = 3,
  },
  nix = {
    install_info = {
      revision = 'a122db16a4d7886c838f5ecc2183d38e35fdb921',
      url = 'https://github.com/nix-community/tree-sitter-nix',
    },
    tier = 2,
  },
  nqc = {
    install_info = {
      revision = '6b55b074588983896460faa3f7a5dcdf17812a89',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-nqc',
    },
    tier = 2,
  },
  nu = {
    install_info = {
      revision = '99817023fe9be1c56d1723112b757a9aa6217f3c',
      url = 'https://github.com/nushell/tree-sitter-nu',
    },
    tier = 2,
  },
  objc = {
    install_info = {
      generate = true,
      revision = 'fbf8cb254f5ef8c7686f9881807f08d42d262074',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-objc',
    },
    requires = { 'c' },
    tier = 2,
  },
  objdump = {
    install_info = {
      revision = '28d3b2e25a0b1881d1b47ed1924ca276c7003d45',
      url = 'https://github.com/ColinKennedy/tree-sitter-objdump',
    },
    tier = 2,
  },
  ocaml = {
    install_info = {
      location = 'grammars/ocaml',
      revision = 'v0.26.0',
      url = 'https://github.com/tree-sitter/tree-sitter-ocaml',
    },
    tier = 1,
  },
  ocaml_interface = {
    install_info = {
      location = 'grammars/interface',
      revision = 'v0.26.0',
      url = 'https://github.com/tree-sitter/tree-sitter-ocaml',
    },
    requires = { 'ocaml' },
    tier = 1,
  },
  ocamllex = {
    install_info = {
      generate = true,
      revision = '64d543e98b4092e2efe5d0c93d78ff4db9cbff39',
      url = 'https://github.com/314eter/tree-sitter-ocamllex',
    },
    tier = 2,
  },
  odin = {
    install_info = {
      revision = '5137c097d4817df3117165d8691eef81ad7b4bcd',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-odin',
    },
    tier = 2,
  },
  pascal = {
    install_info = {
      revision = 'v0.10.3',
      url = 'https://github.com/Isopod/tree-sitter-pascal',
    },
    tier = 1,
  },
  passwd = {
    install_info = {
      revision = '20239395eacdc2e0923a7e5683ad3605aee7b716',
      url = 'https://github.com/ath3/tree-sitter-passwd',
    },
    tier = 3,
  },
  pem = {
    install_info = {
      revision = 'e4687f12f35fc12d3425d673066646ec6cb86c1d',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-pem',
    },
    tier = 2,
  },
  perl = {
    install_info = {
      generate = true,
      revision = 'v2.1.4',
      url = 'https://github.com/tree-sitter-perl/tree-sitter-perl',
    },
    tier = 1,
  },
  php = {
    install_info = {
      location = 'php',
      revision = 'v0.26.0',
      url = 'https://github.com/tree-sitter/tree-sitter-php',
    },
    readme_note = 'PHP with embedded HTML',
    requires = { 'php_only' },
    tier = 1,
  },
  php_only = {
    install_info = {
      location = 'php_only',
      revision = 'v0.26.0',
      url = 'https://github.com/tree-sitter/tree-sitter-php',
    },
    readme_note = 'PHP without embedded HTML',
    tier = 1,
  },
  phpdoc = {
    install_info = {
      revision = '12d50307e6c02e5f4f876fa6cf2edea1f7808c0d',
      url = 'https://github.com/claytonrcarter/tree-sitter-phpdoc',
    },
    tier = 2,
  },
  pioasm = {
    install_info = {
      revision = 'afece58efdb30440bddd151ef1347fa8d6f744a9',
      url = 'https://github.com/leo60228/tree-sitter-pioasm',
    },
    tier = 2,
  },
  pkl = {
    install_info = {
      revision = 'v0.22.0',
      url = 'https://github.com/apple/tree-sitter-pkl',
    },
    tier = 1,
  },
  po = {
    install_info = {
      revision = 'c817fb7e7705d3228cdb70991d8839f727afd2b1',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-po',
    },
    tier = 2,
  },
  pod = {
    install_info = {
      generate = true,
      revision = '554dfcab10cc5864053e2fc1e7893d8e8d3dc9b3',
      url = 'https://github.com/tree-sitter-perl/tree-sitter-pod',
    },
    tier = 2,
  },
  poe_filter = {
    install_info = {
      revision = '35e76c088bff92eafcd7e07400a50a001ffc24b8',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-poe-filter',
    },
    readme_note = 'Path of Exile item filter',
    tier = 2,
  },
  pony = {
    install_info = {
      revision = '222ee20cd1d8dc08fc07a5309137181f26f110b6',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-pony',
    },
    tier = 2,
  },
  powershell = {
    filetype = 'ps1',
    install_info = {
      revision = 'v0.26.6',
      url = 'https://github.com/airbus-cert/tree-sitter-powershell',
    },
    tier = 1,
  },
  printf = {
    install_info = {
      revision = '0337b66c02d8c931ac7cf6b186d0a0f78f99dbd8',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-printf',
    },
    tier = 2,
  },
  prisma = {
    install_info = {
      revision = '3556b2c1f20ec9ac91e92d32c43d9d2a0ca3cc49',
      url = 'https://github.com/victorhqc/tree-sitter-prisma',
    },
    tier = 2,
  },
  promql = {
    install_info = {
      revision = '77625d78eebc3ffc44d114a07b2f348dff3061b0',
      url = 'https://github.com/MichaHoffmann/tree-sitter-promql',
    },
    tier = 2,
  },
  properties = {
    install_info = {
      revision = '55f3787e8fe70348dad2b3a87a1ca0156fa74153',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-properties',
    },
    readme_note = 'Java properties files',
    tier = 2,
  },
  proto = {
    install_info = {
      revision = '0.6.1',
      url = 'https://github.com/coder3101/tree-sitter-proto',
    },
    tier = 1,
  },
  prql = {
    install_info = {
      revision = '09e158cd3650581c0af4c49c2e5b10c4834c8646',
      url = 'https://github.com/PRQL/tree-sitter-prql',
    },
    tier = 2,
  },
  psv = {
    install_info = {
      location = 'psv',
      revision = '8a3fa76c436c7774b65318ab3471678637169398',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-csv',
    },
    requires = { 'tsv' },
    tier = 2,
  },
  pug = {
    install_info = {
      revision = '27d9808b06cd63b3ec0f04aa4ea2e1932bd334aa',
      url = 'https://github.com/zealot128/tree-sitter-pug',
    },
    tier = 2,
  },
  puppet = {
    install_info = {
      revision = 'cf3b0958b8faae1017ddf41272eace2f679853c1',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-puppet',
    },
    tier = 2,
  },
  purescript = {
    install_info = {
      revision = 'f541f95ffd6852fbbe88636317c613285bc105af',
      url = 'https://github.com/postsolar/tree-sitter-purescript',
    },
    tier = 2,
  },
  pymanifest = {
    install_info = {
      revision = '928d5a81de4a36f9fa35564cb560319dc0a6e349',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-pymanifest',
    },
    readme_name = 'PyPA manifest',
    tier = 2,
  },
  python = {
    install_info = {
      revision = 'v0.25.0',
      url = 'https://github.com/tree-sitter/tree-sitter-python',
    },
    tier = 1,
  },
  ql = {
    install_info = {
      revision = 'd9d6c853caf0f882e6371e4d4da5817c48c8a8d8',
      url = 'https://github.com/tree-sitter/tree-sitter-ql',
    },
    tier = 2,
  },
  qmldir = {
    install_info = {
      revision = '971f59115a1fdffeb88885eb3d5cced516e6f6d5',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-qmldir',
    },
    tier = 2,
  },
  qmljs = {
    install_info = {
      revision = '0.3.1',
      url = 'https://github.com/yuja/tree-sitter-qmljs',
    },
    requires = { 'ecma' },
    tier = 1,
  },
  query = {
    install_info = {
      revision = 'c92c0dc9a685373e0e74cd81efc38dd19dd85199',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-query',
    },
    readme_note = 'Tree-sitter query language',
    tier = 2,
  },
  r = {
    install_info = {
      revision = 'v1.3.0',
      url = 'https://github.com/r-lib/tree-sitter-r',
    },
    tier = 1,
  },
  racket = {
    install_info = {
      revision = '530640107e733f2fcac6ba63c505331d886b45d4',
      url = 'https://github.com/6cdh/tree-sitter-racket',
    },
    tier = 2,
  },
  ralph = {
    install_info = {
      revision = 'f6d81bf7a4599c77388035439cf5801cd461ff77',
      url = 'https://github.com/alephium/tree-sitter-ralph',
    },
    tier = 2,
  },
  rasi = {
    install_info = {
      revision = 'e735c6881d8b475aaa4ef8f0a2bdfd825b438143',
      url = 'https://github.com/Fymyte/tree-sitter-rasi',
    },
    tier = 2,
  },
  razor = {
    install_info = {
      revision = 'd4664e409caaea12f73c9525484e3cf88b1cf718',
      url = 'https://github.com/tris203/tree-sitter-razor',
    },
    tier = 2,
  },
  rbs = {
    install_info = {
      revision = 'v0.2.3',
      url = 'https://github.com/joker1007/tree-sitter-rbs',
    },
    tier = 1,
  },
  re2c = {
    install_info = {
      revision = '5a357788b31523ed8df002e6680d82dd9553b816',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-re2c',
    },
    tier = 2,
  },
  readline = {
    install_info = {
      revision = 'baea3ae0fd0cc2b48aea59c80208e0c3b72b806c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-readline',
    },
    tier = 2,
  },
  regex = {
    install_info = {
      revision = 'b2ac15e27fce703d2f37a79ccd94a5c0cbe9720b',
      url = 'https://github.com/tree-sitter/tree-sitter-regex',
    },
    tier = 2,
  },
  rego = {
    install_info = {
      revision = 'da2a1f63cd877efb05d56de61fe516e90012b9a7',
      url = 'https://github.com/FallenAngel97/tree-sitter-rego',
    },
    tier = 2,
  },
  requirements = {
    install_info = {
      revision = '2c50b6ee389b718b20571481c368921da85bc7e3',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-requirements',
    },
    readme_name = 'pip requirements',
    tier = 2,
  },
  rescript = {
    install_info = {
      revision = 'd23cd687d509a5f8adeda8207bae71f704da7c5b',
      url = 'https://github.com/rescript-lang/tree-sitter-rescript',
    },
    tier = 2,
  },
  rifleconf = {
    install_info = {
      revision = '6389ef0fc0d48f0397ec233109c074a0cb685e36',
      url = 'https://github.com/purarue/tree-sitter-rifleconf',
    },
    tier = 2,
  },
  rnoweb = {
    install_info = {
      generate = true,
      revision = '1a74dc0ed731ad07db39f063e2c5a6fe528cae7f',
      url = 'https://github.com/bamonroe/tree-sitter-rnoweb',
    },
    tier = 2,
  },
  robot = {
    install_info = {
      revision = '85c0bf63b7146292404974e6b01d3f5cb2c80708',
      url = 'https://github.com/Hubro/tree-sitter-robot',
    },
    tier = 2,
  },
  robots_txt = {
    install_info = {
      revision = '0c066107e3548de79316a6a4ec771e2f7cf7c468',
      url = 'https://github.com/opa-oz/tree-sitter-robots-txt',
    },
    tier = 2,
  },
  roc = {
    install_info = {
      revision = '49c5144fee5689d1794c009e219597a154c15c54',
      url = 'https://github.com/faldor20/tree-sitter-roc',
    },
    tier = 2,
  },
  ron = {
    install_info = {
      revision = '552e5aa3808fb8b05ea05e8d74bc94b40c1ffaa7',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-ron',
    },
    tier = 2,
  },
  rst = {
    install_info = {
      revision = 'a60f1070b824cb8bb8409b4b6d7da0d07997c30e',
      url = 'https://github.com/stsewd/tree-sitter-rst',
    },
    tier = 2,
  },
  ruby = {
    install_info = {
      revision = 'ad907a69da0c8a4f7a943a7fe012712208da6dee',
      url = 'https://github.com/tree-sitter/tree-sitter-ruby',
    },
    tier = 2,
  },
  runescript = {
    install_info = {
      revision = 'cf85bbd5da0c5ad243301d889c7f84d790a4cae4',
      url = 'https://github.com/LostCityRS/tree-sitter-runescript',
    },
    tier = 2,
  },
  rust = {
    install_info = {
      revision = '77a3747266f4d621d0757825e6b11edcbf991ca5',
      url = 'https://github.com/tree-sitter/tree-sitter-rust',
    },
    tier = 2,
  },
  scala = {
    install_info = {
      revision = 'v0.26.15',
      url = 'https://github.com/tree-sitter/tree-sitter-scala',
    },
    tier = 1,
  },
  scfg = {
    install_info = {
      revision = 'd850fd470445d73de318a21d734d1e09e29b773c',
      url = 'https://github.com/rockorager/tree-sitter-scfg',
    },
    tier = 2,
  },
  scheme = {
    install_info = {
      revision = 'v0.25.0',
      url = 'https://github.com/6cdh/tree-sitter-scheme',
    },
    tier = 1,
  },
  scss = {
    install_info = {
      revision = 'db0072fc9af1a2b488b646b4e6360e96541f495d',
      url = 'https://github.com/simeonoff/tree-sitter-scss',
    },
    tier = 2,
  },
  sflog = {
    install_info = {
      location = 'sflog',
      revision = '06b8d2dc9258066df4139592c876bf5c37ce9fe5',
      url = 'https://github.com/aheber/tree-sitter-sfapex',
    },
    readme_note = 'Salesforce debug log',
    tier = 2,
  },
  slang = {
    install_info = {
      revision = '84ebbd1effededea93ecda076d261a11608090ad',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-slang',
    },
    readme_note = 'Shader Slang',
    tier = 2,
  },
  slim = {
    install_info = {
      revision = 'd4ff7e388eb271c04662f2176c08548c9c51078f',
      url = 'https://github.com/theoo/tree-sitter-slim',
    },
    tier = 2,
  },
  slint = {
    install_info = {
      revision = '68b25244cec6eb9d7f8f790ef781c29c822d8f84',
      url = 'https://github.com/slint-ui/tree-sitter-slint',
    },
    tier = 3,
  },
  smali = {
    install_info = {
      revision = '3ed14a35f01cb210387b21c041822dda275af0c4',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-smali',
    },
    tier = 2,
  },
  smithy = {
    install_info = {
      revision = 'ec4fe14586f2b0a1bc65d6db17f8d8acd8a90433',
      url = 'https://github.com/indoorvivants/tree-sitter-smithy',
    },
    tier = 2,
  },
  snakemake = {
    install_info = {
      revision = '68010430c3e51c0e84c1ce21c6551df0e2469f51',
      url = 'https://github.com/osthomas/tree-sitter-snakemake',
    },
    tier = 2,
  },
  snl = {
    install_info = {
      revision = '846e2d6809ac5863a15b5494f20fd267c21221c8',
      url = 'https://github.com/minijackson/tree-sitter-snl',
    },
    readme_note = "EPICS Sequencer's SNL files",
    tier = 2,
  },
  solidity = {
    install_info = {
      revision = '048fe686cb1fde267243739b8bdbec8fc3a55272',
      url = 'https://github.com/JoranHonig/tree-sitter-solidity',
    },
    tier = 2,
  },
  soql = {
    install_info = {
      location = 'soql',
      revision = '06b8d2dc9258066df4139592c876bf5c37ce9fe5',
      url = 'https://github.com/aheber/tree-sitter-sfapex',
    },
    tier = 2,
  },
  sosl = {
    install_info = {
      location = 'sosl',
      revision = '06b8d2dc9258066df4139592c876bf5c37ce9fe5',
      url = 'https://github.com/aheber/tree-sitter-sfapex',
    },
    tier = 2,
  },
  sourcepawn = {
    install_info = {
      revision = '2ef2d389c29b952f8b23909783f7d3c7972046f5',
      url = 'https://github.com/nilshelmig/tree-sitter-sourcepawn',
    },
    tier = 2,
  },
  sparql = {
    install_info = {
      revision = '1ef52d35a73a2a5f2e433ecfd1c751c1360a923b',
      url = 'https://github.com/GordianDziwis/tree-sitter-sparql',
    },
    tier = 2,
  },
  sproto = {
    install_info = {
      revision = 'd554c1456e35e7b2690552d52921c987d0cf6799',
      url = 'https://github.com/hanxi/tree-sitter-sproto',
    },
    tier = 2,
  },
  sql = {
    install_info = {
      branch = 'gh-pages',
      revision = '3330a4b0ae331221b0ff9264224e8310acddc384',
      url = 'https://github.com/derekstride/tree-sitter-sql',
    },
    tier = 2,
  },
  squirrel = {
    install_info = {
      revision = '694541d9c55ccd4356094ed341fb1ad7cc0f474c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-squirrel',
    },
    tier = 2,
  },
  ssh_config = {
    install_info = {
      revision = '789b937047dcf03695f15a9aa50eaab8b3e50684',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-ssh-config',
    },
    tier = 2,
  },
  starlark = {
    install_info = {
      revision = '33d5e6747c8fa209e2a25e4e4b23fcc560759b8c',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-starlark',
    },
    tier = 2,
  },
  strace = {
    install_info = {
      revision = 'ac874ddfcc08d689fee1f4533789e06d88388f29',
      url = 'https://github.com/sigmaSd/tree-sitter-strace',
    },
    tier = 2,
  },
  styled = {
    install_info = {
      revision = '319cdcaa0346ba6db668a222d938e5c3569e2a51',
      url = 'https://github.com/mskelton/tree-sitter-styled',
    },
    tier = 2,
  },
  supercollider = {
    install_info = {
      revision = '2b03ff49dd19b046add072d0861c4d1ca8a384c8',
      url = 'https://github.com/madskjeldgaard/tree-sitter-supercollider',
    },
    tier = 2,
  },
  superhtml = {
    install_info = {
      location = 'tree-sitter-superhtml',
      revision = 'v0.7.1',
      url = 'https://github.com/kristoff-it/superhtml',
    },
    tier = 1,
  },
  surface = {
    install_info = {
      generate = true,
      revision = 'f4586b35ac8548667a9aaa4eae44456c1f43d032',
      url = 'https://github.com/connorlay/tree-sitter-surface',
    },
    tier = 3,
  },
  svelte = {
    install_info = {
      revision = '0dd632e59615fdd912c80aab8c98d0f11361a68f',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-svelte',
    },
    requires = { 'html_tags' },
    tier = 2,
  },
  sway = {
    install_info = {
      revision = '9b7845ce06ecb38b040c3940970b4fd0adc331d1',
      url = 'https://github.com/FuelLabs/tree-sitter-sway.git',
    },
    tier = 2,
  },
  swift = {
    install_info = {
      generate = true,
      revision = 'cfa327833a465b80e38add31f0bfe5764d0dc01d',
      url = 'https://github.com/alex-pinkus/tree-sitter-swift',
    },
    tier = 2,
  },
  sxhkdrc = {
    install_info = {
      generate = true,
      revision = '440d5f913d9465c9c776a1bd92334d32febcf065',
      url = 'https://github.com/RaafatTurki/tree-sitter-sxhkdrc',
    },
    tier = 3,
  },
  systemtap = {
    install_info = {
      revision = 'f2b378a9af0b7e1192cff67a5fb45508c927205d',
      url = 'https://github.com/ok-ryoko/tree-sitter-systemtap',
    },
    tier = 3,
  },
  systemverilog = {
    install_info = {
      revision = 'b9b112a3035ad764ffae07b9b66fefd63e08fb3f',
      url = 'https://github.com/gmlarumbe/tree-sitter-systemverilog',
    },
    tier = 2,
  },
  t32 = {
    install_info = {
      revision = 'v10.0.0',
      url = 'https://github.com/xasc/tree-sitter-t32',
    },
    tier = 1,
  },
  tablegen = {
    install_info = {
      revision = 'e8c5d3179dbbe63b6d00e1d32b7e4b2ac90284b6',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-tablegen',
    },
    tier = 2,
  },
  tact = {
    install_info = {
      revision = '1c689f0a8bbe5910db628a62bfc26d37f54bf9be',
      url = 'https://github.com/tact-lang/tree-sitter-tact',
    },
    tier = 2,
  },
  tcl = {
    install_info = {
      revision = 'f63a8c2dcc79ace3bfaf5cf72a4d0f87773606e4',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-tcl',
    },
    tier = 2,
  },
  teal = {
    install_info = {
      generate = true,
      revision = 'ac6b42ffb23d5d52b582c02508dd3524ac0ba3df',
      url = 'https://github.com/euclidianAce/tree-sitter-teal',
    },
    tier = 2,
  },
  templ = {
    install_info = {
      revision = '14b3c846ca3a48df7c6f56be9b72bba3f855e86f',
      url = 'https://github.com/vrischmann/tree-sitter-templ',
    },
    tier = 2,
  },
  tera = {
    install_info = {
      revision = 'v0.1.3',
      url = 'https://github.com/uncenter/tree-sitter-tera',
    },
    tier = 1,
  },
  terraform = {
    install_info = {
      location = 'dialects/terraform',
      revision = 'ab500d33245a48ddd76a95e75877c26711d31120',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-hcl',
    },
    requires = { 'hcl' },
    tier = 2,
  },
  test = {
    install_info = {
      revision = '81ebbc669edb0f95c53fa924c7d6d75ff0b985fe',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-test',
    },
    readme_note = 'Tree-sitter corpus tests',
    tier = 2,
  },
  textproto = {
    install_info = {
      revision = '568471b80fd8793d37ed01865d8c2208a9fefd1b',
      url = 'https://github.com/PorterAtGoogle/tree-sitter-textproto',
    },
    tier = 2,
  },
  thrift = {
    install_info = {
      revision = 'b7b91859ecdb8e356f453f712ec04220691cec29',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-thrift',
    },
    tier = 2,
  },
  tiger = {
    install_info = {
      revision = '4a77b2d7a004587646bddc4e854779044b6db459',
      url = 'https://github.com/ambroisie/tree-sitter-tiger',
    },
    tier = 2,
  },
  tlaplus = {
    install_info = {
      revision = 'add40814fda369f6efd989977b2c498aaddde984',
      url = 'https://github.com/tlaplus-community/tree-sitter-tlaplus',
    },
    tier = 2,
  },
  todotxt = {
    install_info = {
      generate = true,
      revision = '3937c5cd105ec4127448651a21aef45f52d19609',
      url = 'https://github.com/arnarg/tree-sitter-todotxt',
    },
    tier = 2,
  },
  toml = {
    install_info = {
      revision = '3aed5691e5643ab85f524a36a3f9c825d3c89a4f',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-toml',
    },
    tier = 2,
  },
  tssexp = {
    install_info = {
      revision = '57b6d2d015cec88af8a288fc78d0b6c6dbee8426',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-tssexp',
    },
    readme_note = 'Tree-sitter S-expression output',
    tier = 2,
  },
  tsv = {
    install_info = {
      location = 'tsv',
      revision = '8a3fa76c436c7774b65318ab3471678637169398',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-csv',
    },
    tier = 2,
  },
  tsx = {
    install_info = {
      location = 'tsx',
      revision = '75b3874edb2dc714fb1fd77a32013d0f8699989f',
      url = 'https://github.com/tree-sitter/tree-sitter-typescript',
    },
    requires = { 'ecma', 'jsx', 'typescript' },
    tier = 2,
  },
  turtle = {
    install_info = {
      revision = '7f789ea7ef765080f71a298fc96b7c957fa24422',
      url = 'https://github.com/GordianDziwis/tree-sitter-turtle',
    },
    tier = 2,
  },
  twig = {
    install_info = {
      revision = '2208d2a3c3ee7ef378e97df2e51c18feb7ee9dfc',
      url = 'https://github.com/gbprod/tree-sitter-twig',
    },
    tier = 2,
  },
  typescript = {
    install_info = {
      location = 'typescript',
      revision = '75b3874edb2dc714fb1fd77a32013d0f8699989f',
      url = 'https://github.com/tree-sitter/tree-sitter-typescript',
    },
    requires = { 'ecma' },
    tier = 2,
  },
  typespec = {
    install_info = {
      revision = '6775617c3b7b2fe1bdcd39a14ba7de6c94bb4348',
      url = 'https://github.com/happenslol/tree-sitter-typespec',
    },
    tier = 2,
  },
  typoscript = {
    install_info = {
      revision = 'b5d0162b328ec52cf300054a8a23d47f84f55cb4',
      url = 'https://github.com/Teddytrombone/tree-sitter-typoscript',
    },
    tier = 2,
  },
  typst = {
    install_info = {
      revision = '46cf4ded12ee974a70bf8457263b67ad7ee0379d',
      url = 'https://github.com/uben0/tree-sitter-typst',
    },
    tier = 2,
  },
  udev = {
    install_info = {
      revision = 'f09eda10b15d55620497d788c039a5828c7fd4aa',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-udev',
    },
    tier = 2,
  },
  ungrammar = {
    install_info = {
      revision = '802eabc21601af9041b6e5541ccfe17d5c0124f3',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-ungrammar',
    },
    tier = 2,
  },
  unison = {
    install_info = {
      revision = 'b08375429ed3a226fd9ed2376c59960bfd3d70b5',
      url = 'https://github.com/kylegoetz/tree-sitter-unison',
    },
    tier = 2,
  },
  usd = {
    install_info = {
      revision = 'v0.8.1',
      url = 'https://github.com/ColinKennedy/tree-sitter-usd',
    },
    tier = 1,
  },
  uxntal = {
    install_info = {
      revision = 'd0d8bb4bbf07129cfab608919b0d4bc601b54532',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-uxntal',
    },
    tier = 2,
  },
  v = {
    install_info = {
      location = 'tree_sitter_v',
      revision = '1edcc6f0a634c6943cbd9df748fb3c6d5b94c467',
      url = 'https://github.com/vlang/v-analyzer',
    },
    tier = 3,
  },
  vala = {
    install_info = {
      generate = true,
      revision = 'dff1b1cf0c80ce625902b90359dbd50be6bfdbde',
      url = 'https://github.com/vala-lang/tree-sitter-vala',
    },
    tier = 2,
  },
  vento = {
    install_info = {
      revision = 'edd6596d4b0f392b87fc345dc26d84a6c32f7059',
      url = 'https://github.com/ventojs/tree-sitter-vento',
    },
    tier = 3,
  },
  vhdl = {
    install_info = {
      revision = 'v2.1.1',
      url = 'https://github.com/jpt13653903/tree-sitter-vhdl',
    },
    tier = 1,
  },
  vhs = {
    install_info = {
      revision = '0c6fae9d2cfc5b217bfd1fe84a7678f5917116db',
      url = 'https://github.com/charmbracelet/tree-sitter-vhs',
    },
    tier = 2,
  },
  vim = {
    install_info = {
      revision = 'ba41904fb44cf53e4ca8bc0ea93715c55ad02b74',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-vim',
    },
    tier = 2,
  },
  vimdoc = {
    install_info = {
      revision = 'b2d85c1f9d6a756d1d594c49f20cf1a6ee0da03a',
      url = 'https://github.com/neovim/tree-sitter-vimdoc',
    },
    tier = 2,
  },
  vrl = {
    install_info = {
      revision = 'v0.2.0',
      url = 'https://github.com/belltoy/tree-sitter-vrl',
    },
    tier = 1,
  },
  vue = {
    install_info = {
      revision = '35c8ebdd9a206da9030c7d275a6c4c69e5e3056d',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-vue',
    },
    requires = { 'html_tags' },
    tier = 2,
  },
  wgsl = {
    install_info = {
      generate = true,
      revision = '40259f3c77ea856841a4e0c4c807705f3e4a2b65',
      url = 'https://github.com/szebniok/tree-sitter-wgsl',
    },
    tier = 2,
  },
  wgsl_bevy = {
    install_info = {
      revision = '8bd107581a1df765ba609504a8f5def81cc6d7b3',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-wgsl-bevy',
    },
    tier = 2,
  },
  wing = {
    install_info = {
      revision = '76e0c25844a66ebc6e866d690fcc5f4e90698947',
      url = 'https://github.com/winglang/tree-sitter-wing',
    },
    tier = 2,
  },
  wit = {
    install_info = {
      revision = 'v1.4.0',
      url = 'https://github.com/bytecodealliance/tree-sitter-wit',
    },
    tier = 1,
  },
  wxml = {
    install_info = {
      revision = '1cc1761c8c11cacab5516dbe64e20ee689aa4428',
      url = 'https://github.com/BlockLune/tree-sitter-wxml',
    },
    tier = 2,
  },
  xcompose = {
    install_info = {
      revision = '36f3c4fa6a1b45afa1b1fa351eadfb7127b8cccb',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-xcompose',
    },
    tier = 2,
  },
  xml = {
    install_info = {
      location = 'xml',
      revision = 'e1c7ecca3858f3b014a5ac010eb297dea3d931f7',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-xml',
    },
    requires = { 'dtd' },
    tier = 2,
  },
  xresources = {
    install_info = {
      revision = 'v1.0.0',
      url = 'https://github.com/ValdezFOmar/tree-sitter-xresources',
    },
    tier = 1,
  },
  yaml = {
    install_info = {
      revision = '53883504a69172b4d9e94684ebeacf0b53dc1d83',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-yaml',
    },
    tier = 2,
  },
  yang = {
    install_info = {
      generate = true,
      revision = '2c0e6be8dd4dcb961c345fa35c309ad4f5bd3502',
      url = 'https://github.com/Hubro/tree-sitter-yang',
    },
    tier = 3,
  },
  yuck = {
    install_info = {
      revision = 'ef16b258ed48d6d8d630568417726bd4d1cd3c28',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-yuck',
    },
    tier = 2,
  },
  zig = {
    install_info = {
      revision = '6cf5c45cdfeaf7cb2691fb35927b4794380ae1f6',
      url = 'https://github.com/tree-sitter-grammars/tree-sitter-zig',
    },
    tier = 2,
  },
  ziggy = {
    install_info = {
      location = 'tree-sitter-ziggy',
      revision = '7fc62a537ba3e3a84287025b5b794e0cfaadef2f',
      url = 'https://github.com/kristoff-it/ziggy',
    },
    tier = 2,
  },
  ziggy_schema = {
    install_info = {
      location = 'tree-sitter-ziggy-schema',
      revision = '7fc62a537ba3e3a84287025b5b794e0cfaadef2f',
      url = 'https://github.com/kristoff-it/ziggy',
    },
    tier = 2,
  },
  zsh = {
    install_info = {
      revision = 'v0.64.3',
      url = 'https://github.com/georgeharker/tree-sitter-zsh',
    },
    tier = 1,
  },
}
