# Amber Vim Plugin

![Amber Vim plugin in action](factorial.png)

## Syntax Highlighting

The plugin applies syntax highlighting to the following Amber script elements:

* Shebang lines
* Inline and documentation comments (with `TODO`/`FIXME` markers)
* Compiler flags
* Function names for definitions and calls
* Keywords: conditionals, loops, imports, declarations
* Command modifiers (`silent`, `suppress`, `trust`, `sudo`)
* Failure handlers (`failed`, `succeeded`, `exited`) and `?` propagation
* Builtins (`echo`, `cd`, `mv`, `lines`, `len`, `status`, ...)
* Data types, including union types like `Text | Int`
* Arithmetic, comparison, range and word operators
* Integer, float, boolean and null literals
* String literals with escapes and interpolated expressions
* Bash commands with escapes, options and interpolated expressions

Blocks support `foldmethod=syntax`.

## Editor Options

The plugin also sets these Vim options:

* Insert spaces not tabs; indent by four spaces
* Enable smart indentation, so we indent on line after "{"
* Continue inline or documentation comments on next line
* Comment lines with `//` (`commentstring`)

## Plugin Installation

In Vim 8 and above:

    hwalters@Ghostwheel ~
    $ mkdir -p ~/.vim/pack/plugins/start
    hwalters@Ghostwheel ~
    $ cd ~/.vim/pack/plugins/start
    hwalters@Ghostwheel ~/.vim/pack/plugins/start
    $ git clone git@github.com:amber-lang/amber-vim.git
    Cloning into 'amber-vim'...
