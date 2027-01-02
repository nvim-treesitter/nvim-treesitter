; -- Keywords
[
  (kBegin)
  (kEnd)
  (kAsm)
  (kVar)
  (kThreadvar)
  (kConst)
  (kResourcestring)
  (kLabel)
  (kProperty)
  (kRead)
  (kWrite)
  (kImplements)
  (kArray)
  (kFile)
  (kSet)
  (kOf)
  (kInherited)
  (kReference)
  (kImplementation)
  (kInitialization)
  (kFinalization)
  (kCase)
  (kWith)
  (kGoto)
] @keyword

[
  (kType)
  (kClass)
  (kInterface)
  (kObject)
  (kRecord)
  (kObjcclass)
  (kObjccategory)
  (kObjcprotocol)
  (kProgram)
  (kLibrary)
  (kUnit)
  (kHelper)
] @keyword.type

; "interface" section of a unit
(interface
  (kInterface) @keyword)

[
  (kFunction)
  (kProcedure)
  (kConstructor)
  (kDestructor)
  (kOperator)
] @keyword.function

[
  (kTry)
  (kExcept)
  (kFinally)
  (kRaise)
  (kOn)
] @keyword.exception

[
  (kFor)
  (kTo)
  (kDownto)
  (kDo)
  (kWhile)
  (kRepeat)
  (kUntil)
] @keyword.repeat

(with
  (kDo) @keyword)

(exceptionHandler
  (kDo) @keyword.exception)

; "class helper for T"
(declHelper
  (kFor) @keyword)

; "reference to function"
(declProcRef
  (kTo) @keyword)

[
  (kIf)
  (kThen)
  (kElse)
] @keyword.conditional

; "case" is also used for variant parts of records
(case
  (kCase) @keyword.conditional)

[
  (kPublished)
  (kPublic)
  (kProtected)
  (kPrivate)
  (kStrict)
  (kRequired)
  (kOptional)
] @keyword.modifier

[
  (kPacked)
  (kAbsolute)
  (kConstref)
  (kOut)
  (kStatic)
  (kVirtual)
  (kAbstract)
  (kSealed)
  (kDynamic)
  (kOverride)
  (kOverload)
  (kReintroduce)
  (kInline)
  (kForward)
  (kExternal)
  (kGeneric)
  (kSpecialize)
  (kDefault)
  (kIndex)
  (kNodefault)
  (kStored)
  (kStdcall)
  (kCdecl)
  (kCppdecl)
  (kPascal)
  (kRegister)
  (kMwpascal)
  (kName)
  (kMessage)
  (kDeprecated)
  (kExperimental)
  (kPlatform)
  (kUnimplemented)
  (kCvar)
  (kExport)
  (kFar)
  (kNear)
  (kSafecall)
  (kAssembler)
  (kNostackframe)
  (kInterrupt)
  (kNoreturn)
  (kIocheck)
  (kLocal)
  (kHardfloat)
  (kSoftfloat)
  (kMs_abi_default)
  (kMs_abi_cdecl)
  (kSaveregisters)
  (kSysv_abi_default)
  (kSysv_abi_cdecl)
  (kVectorcall)
  (kVarargs)
  (kWinapi)
  (kAlias)
  (kDelayed)
] @keyword.modifier

(declArg
  [
    (kVar)
    (kConst)
  ] @keyword.modifier)

; class methods, properties, and variables
[
  (declProc
    (kClass) @keyword.modifier)
  (declProp
    (kClass) @keyword.modifier)
  (declVars
    (kClass) @keyword.modifier)
  (declConsts
    (kClass) @keyword.modifier)
]

[
  (kUses)
  (kExports)
] @keyword.import

(kString) @type.builtin

; -- Attributes
(rttiAttributes) @attribute

; -- Punctuation & operators
[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  ";"
  ","
  ":"
  (kDot)
  (kEndDot)
] @punctuation.delimiter

[
  ".."
  (kAdd)
  (kSub)
  (kMul)
  (kFdiv)
  (kAssign)
  (kAssignAdd)
  (kAssignSub)
  (kAssignMul)
  (kAssignDiv)
  (kEq)
  (kLt)
  (kLte)
  (kGt)
  (kGte)
  (kNeq)
  (kAt)
  (kHat)
] @operator

[
  (genericTpl
    [
      (kLt)
      (kGt)
    ] @punctuation.bracket)
  (typerefTpl
    [
      (kLt)
      (kGt)
    ] @punctuation.bracket)
  (exprTpl
    [
      (kLt)
      (kGt)
    ] @punctuation.bracket)
]

[
  (kOr)
  (kXor)
  (kDiv)
  (kMod)
  (kAnd)
  (kShl)
  (kShr)
  (kNot)
  (kIs)
  (kAs)
  (kIn)
] @keyword.operator

(foreach
  (kIn) @keyword.repeat)

; -- Builtin constants
[
  (kTrue)
  (kFalse)
] @boolean

(kNil) @constant.builtin

; -- Literals
(literalNumber) @number

(literalString) @string

; -- Variables
(exprBinary
  (identifier) @variable)

(exprUnary
  (identifier) @variable)

(assignment
  (identifier) @variable)

(exprBrackets
  (identifier) @variable)

(exprParens
  (identifier) @variable)

(exprDot
  (identifier) @variable)

(exprTpl
  (identifier) @variable)

(exprArgs
  (identifier) @variable)

(defaultValue
  (identifier) @variable)

; -- Comments
(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///[^/]"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///$"))

((comment) @comment.documentation
  .
  [
    (unit)
    (declProc)
  ])

(declTypes
  (comment) @comment.documentation
  .
  (declType))

(declSection
  (comment) @comment.documentation
  .
  [
    (declField)
    (declProc)
  ])

(declEnum
  (comment) @comment.documentation
  .
  (declEnumValue))

(declConsts
  (comment) @comment.documentation
  .
  (declConst))

(declVars
  (comment) @comment.documentation
  .
  (declVar))

(pp) @keyword.directive

; -- Type declaration
(declType
  name: (identifier) @type)

(declType
  name: (genericTpl
    entity: (identifier) @type))

; -- Procedure & function declarations
; foobar
(declProc
  name: (identifier) @function)

; foobar<t>
(declProc
  name: (genericTpl
    entity: (identifier) @function))

; Treat property declarations like functions
(declProp
  name: (identifier) @function)

(declProp
  getter: (identifier) @variable.member)

(declProp
  setter: (identifier) @variable.member)

; -- Function parameters
(declArg
  name: (identifier) @variable.parameter)

; -- Template parameters
(genericArg
  name: (identifier) @type)

(genericArg
  type: (typeref) @type)

(declProc
  name: (genericDot
    lhs: (identifier) @type))

(declType
  (genericDot
    (identifier) @type))

(genericDot
  (genericTpl
    (identifier) @type))

(genericDot
  (genericDot
    (identifier) @type))

(genericTpl
  entity: (identifier) @type)

(genericTpl
  entity: (genericDot
    (identifier) @type))

; -- Methods
(declClass
  (declProc
    name: [
      (identifier) @function.method
      (genericTpl
        entity: (identifier) @function.method)
    ]))

(declSection
  (declProc
    name: [
      (identifier) @function.method
      (genericTpl
        entity: (identifier) @function.method)
    ]))

(declIntf
  (declProc
    name: [
      (identifier) @function.method
      (genericTpl
        entity: (identifier) @function.method)
    ]))

(declHelper
  (declProc
    name: [
      (identifier) @function.method
      (genericTpl
        entity: (identifier) @function.method)
    ]))

; foo.bar
(declProc
  name: (genericDot
    rhs: [
      (identifier) @function.method
      (genericTpl
        entity: (identifier) @function.method)
    ]))

; -- Exception parameters
(exceptionHandler
  variable: (identifier) @variable.parameter)

; -- Type usage
(typeref) @type

; -- Constant usage
(caseLabel) @constant

(label) @label

(procAttribute
  (identifier) @constant)

(procExternal
  (identifier) @constant)

; -- Variable & constant declarations
; (This is only questionable because we cannot detect types of identifiers
; declared in other units, so the results will be inconsistent)
(declVar
  name: (identifier) @variable)

(declConst
  name: (identifier) @constant)

(declEnumValue
  name: (identifier) @constant)

; -- Fields
(exprDot
  rhs: (identifier) @variable.member)

(exprDot
  rhs: (exprDot) @variable.member)

(declClass
  (declField
    name: (identifier) @variable.member))

(declSection
  (declField
    name: (identifier) @variable.member))

(declSection
  (declVars
    (declVar
      name: (identifier) @variable.member)))

(recInitializerField
  name: (identifier) @variable.member)

; ---------------------------------------------- ;;;
; EVERYTHING BELOW THIS IS OF QUESTIONABLE VALUE ;;;
; ---------------------------------------------- ;;;
; -- Procedure name in calls with parentheses
; (Pascal doesn't require parentheses for procedure calls, so this will not
; detect all calls)
; foobar
(exprCall
  entity: (identifier) @function.call)

; foobar<t>
(exprCall
  entity: (exprTpl
    entity: (identifier) @function.call))

; foo.bar
(exprCall
  entity: (exprDot
    rhs: (identifier) @function.method.call))

; foo.bar<t>
(exprCall
  entity: (exprDot
    rhs: (exprTpl
      entity: (identifier) @function.method.call)))

(inherited) @function.method.call

; -- Heuristic for procedure/function calls without parentheses
; (If a statement consists only of an identifier, assume it's a procedure)
; (This will still not match all procedure calls, and also may produce false
; positives in rare cases, but only for nonsensical code)
(statement
  (identifier) @function.call)

(statement
  (exprDot
    rhs: (identifier) @function.method.call))

(statement
  (exprTpl
    entity: (identifier) @function.call))

(statement
  (exprDot
    rhs: (exprTpl
      entity: (identifier) @function.method.call)))

; -- Break, Continue & Exit
; (Not ideal: ideally, there would be a way to check if these special
; identifiers are shadowed by a local variable)
(statement
  ((identifier) @keyword.return
    (#lua-match? @keyword.return "^[eE][xX][iI][tT]$")))

(statement
  (exprCall
    entity: ((identifier) @keyword.return
      (#lua-match? @keyword.return "^[eE][xX][iI][tT]$"))))

(statement
  ((identifier) @keyword.repeat
    (#lua-match? @keyword.repeat "^[bB][rR][eE][aA][kK]$")))

(statement
  ((identifier) @keyword.repeat
    (#lua-match? @keyword.repeat "^[cC][oO][nN][tT][iI][nN][uU][eE]$")))

; -- Identifier type inference
; VERY QUESTIONABLE: Highlighting of identifiers based on spelling
(exprBinary
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(exprUnary
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(assignment
  rhs: ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(exprBrackets
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(exprParens
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(exprDot
  rhs: ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(exprTpl
  args: ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(exprArgs
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(declEnumValue
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))

(defaultValue
  ((identifier) @constant
    (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")))
