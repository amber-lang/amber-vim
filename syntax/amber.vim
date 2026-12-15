if exists("b:current_syntax")
    finish
endif

" Shebang line.
syntax match amberShebang "\%^#!.*$"
highlight default link amberShebang PreProc

" Compiler flags, e.g. `#[allow_absurd_cast]`.
syntax match amberAttribute "#\[\h\w*\]"
highlight default link amberAttribute PreProc

" Keywords.
syntax keyword amberConditional if else then
syntax keyword amberRepeat for in while loop break continue
syntax keyword amberStatement return fail
syntax keyword amberInclude import from
syntax keyword amberStorageClass let const pub ref
syntax keyword amberKeyword main test
syntax keyword amberKeyword fun nextgroup=amberFunctionName skipwhite
syntax match amberKeyword "\<__\w\+"
highlight default link amberConditional Conditional
highlight default link amberRepeat Repeat
highlight default link amberStatement Statement
highlight default link amberInclude Include
highlight default link amberStorageClass StorageClass
highlight default link amberKeyword Keyword

" Command modifiers.
syntax keyword amberModifier silent suppress trust unsafe sudo
highlight default link amberModifier StorageClass

" Failure handlers and failure propagation.
syntax keyword amberException failed succeeded exited
syntax match amberException "?"
highlight default link amberException Exception

" Builtins.
syntax keyword amberBuiltin await cd clear cp disown echo exit lock mv rm sleep touch
syntax keyword amberBuiltin len lines ls nameof pid pwd shellname shellversion status
highlight default link amberBuiltin Function

" Function names for definitions and calls.
syntax match amberFunctionName "\h\w*" contained
syntax match amberFunction "\<\h\w*\ze("
highlight default link amberFunctionName Function
highlight default link amberFunction Function

" Data types.
syntax keyword amberType Text Num Int Bool Null
highlight default link amberType Type

" Operators.
syntax match amberOperator "\.\.=\?\|[-+*/%]=\?\|[=!<>]=\|[<>=|]"
syntax keyword amberOperator and or not is as
highlight default link amberOperator Operator

" Integers, floats (including `.5`), booleans and null.
syntax match amberNumber "\<\d\+\>"
syntax match amberFloat "\<\d\+\.\d\+\>"
syntax match amberFloat "\%(\.\|\w\)\@<!\.\d\+\>"
syntax keyword amberBoolean true false
syntax keyword amberConstant null
highlight default link amberNumber Number
highlight default link amberFloat Float
highlight default link amberBoolean Boolean
highlight default link amberConstant Constant

" Expressions allowed inside `{...}` interpolation.
syntax cluster amberExpr contains=amberString,amberCommand,amberNumber,amberFloat,amberBoolean,amberConstant,amberBuiltin,amberFunction,amberOperator,amberType,amberConditional,amberModifier,amberException

" Strings and commands, with escapes and interpolation.
syntax match amberEscape "\\." contained
syntax region amberInterp matchgroup=amberInterpDelim start="{" end="}" contained contains=@amberExpr
syntax region amberString start=/"/ skip=/\\\\\|\\"/ end=/"/ contains=amberEscape,amberInterp
syntax match amberCommandOption "\%(\s\|\$\)\@<=--\?\a[[:alnum:]_-]*" contained
syntax region amberCommand start=/\$/ skip=/\\\\\|\\\$/ end=/\$/ contains=amberEscape,amberInterp,amberCommandOption
highlight default link amberEscape SpecialChar
highlight default link amberInterpDelim Delimiter
highlight default link amberString String
highlight default link amberCommand Special
highlight default link amberCommandOption Identifier

" Blocks, for `foldmethod=syntax`.
syntax region amberBlock start="{" end="}" transparent fold contains=TOP

" Inline and documentation comments.
syntax keyword amberTodo TODO FIXME XXX NOTE contained
syntax match amberComment "//.*$" contains=amberTodo
syntax match amberDocComment "///.*$" contains=amberTodo
highlight default link amberTodo Todo
highlight default link amberComment Comment
highlight default link amberDocComment SpecialComment

let b:current_syntax = "amber"
