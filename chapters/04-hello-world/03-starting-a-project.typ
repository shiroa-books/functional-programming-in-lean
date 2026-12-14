#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "2.3. Starting a Project")

#metadata(none) <starting-a-project>

As a program written in Lean becomes more serious, an ahead-of-time compiler-based workflow that results in an executable becomes more attractive. Like other languages, Lean has tools for building multiple-file packages and managing dependencies. The standard Lean build tool is called Lake (short for “Lean Make”). Lake is typically configured using a TOML file that declaratively specifies dependencies and describes what is to be built. For advanced use cases, Lake can also be configured in Lean itself.

== First steps <lake-new>

To get started with a project that uses Lake, use the command `lake new greeting` in a directory that does not already contain a file or directory called `greeting`. This creates a directory called `greeting` that contains the following files:

- `Main.lean` is the file in which the Lean compiler will look for the `main` action.
- `Greeting.lean` and `Greeting/Basic.lean` are the scaffolding of a support library for the program.
- `lakefile.toml` contains the configuration that `lake` needs to build the application.
- `lean-toolchain` contains an identifier for the specific version of Lean that is used for the project.

Additionally, `lake new` initializes the project as a Git repository and configures its `.gitignore` file to ignore intermediate build products. Typically, the majority of the application logic will be in a collection of libraries for the program, while `Main.lean` will contain a small wrapper around these pieces that does things like parsing command lines and executing the central application logic. To create a project in an already-existing directory, run `lake init` instead of `lake new`.

By default, the library file `Greeting/Basic.lean` contains a single definition:

#example-file("Greeting/Basic.lean")[
```lean
def hello := "world"
```
]

The library file `Greeting.lean` imports `Greeting/Basic.lean`:

#example-file("Greeting.lean")[
```lean
-- This module serves as the root of the `Greeting` library.
-- Import modules here that should be built as part of the library.
import Greeting.Basic
```
]

This means that everything defined in `Greeting/Basic.lean` is also available to files that import `Greeting.lean`. In `import` statements, dots are interpreted as directories on disk.

The executable source `Main.lean` contains:

#example-file("Main.lean")[
```lean
import Greeting

def main : IO Unit :=
  IO.println s!"Hello, {hello}!"
```
]

Because `Main.lean` imports `Greeting.lean` and `Greeting.lean` imports `Greeting/Basic.lean`, the definition of `hello` is available in `main`.

To build the package, run the command `lake build`. After a number of build commands scroll by, the resulting binary has been placed in `.lake/build/bin`. Running `./.lake/build/bin/greeting` results in `Hello, world!`. Instead of running the binary directly, the command `lake exe` can be used to build the binary if necessary and then run it. Running `lake exe greeting` also results in `Hello, world!`.

== Lakefiles <lakefiles>

A `lakefile.toml` describes a _package_, which is a coherent collection of Lean code for distribution, analogous to an `npm` or `nuget` package or a Rust crate. A package may contain any number of libraries or executables. The #link("https://lean-lang.org/doc/reference/latest/find/?domain=Verso.Genre.Manual.section&name=lake-config-toml")[documentation for Lake] describes the available options in a Lake configuration. The generated `lakefile.toml` contains the following:

#example-file("lakefile.toml")[
```lean
name = "greeting"
version = "0.1.0"
defaultTargets = ["greeting"]

[[lean_lib]]
name = "Greeting"

[[lean_exe]]
name = "greeting"
root = "Main"
```
]

This initial Lake configuration consists of three items:

- _package_ settings, at the top of the file,
- a _library_ declaration, named `Greeting`, and
- an _executable_, named `greeting`.

Each Lake configuration file will contain exactly one package, but any number of dependencies, libraries, or executables. By convention, package and executable names begin with a lowercase letter, while libraries begin with an uppercase letter. Dependencies are declarations of other Lean packages (either locally or from remote Git repositories) The items in the Lake configuration file allow things like source file locations, module hierarchies, and compiler flags to be configured. Generally speaking, however, the defaults are reasonable. Lake configuration files written in the Lean format may additionally contain _external libraries_, which are libraries not written in Lean to be statically linked with the resulting executable, _custom targets_, which are build targets that don't fit naturally into the library/executable taxonomy, and _scripts_, which are essentially `IO` actions (similar to `main`), but that additionally have access to metadata about the package configuration.

Libraries, executables, and custom targets are all called _targets_. By default, `lake build` builds those targets that are specified in the `defaultTargets` list. To build a target that is not a default target, specify the target's name as an argument after `lake build`.

== Libraries and Imports <libraries-and-imports>

A Lean library consists of a hierarchically organized collection of source files from which names can be imported, called _modules_. By default, a library has a single root file that matches its name. In this case, the root file for the library `Greeting` is `Greeting.lean`. The first line of `Main.lean`, which is `import Greeting`, makes the contents of `Greeting.lean` available in `Main.lean`.

Additional module files may be added to the library by creating a directory called `Greeting` and placing them inside. These names can be imported by replacing the directory separator with a dot. For instance, creating the file `Greeting/Smile.lean` with the contents:

#example-file("Greeting/Smile.lean")[
```lean
def Expression.happy : String := "a big smile"
```
]

means that `Main.lean` can use the definition as follows:

#example-file("Main.lean")[
```lean
import Greeting
import Greeting.Smile

open Expression

def main : IO Unit :=
  IO.println s!"Hello, {hello}, with {happy}!"
```
]

The module name hierarchy is decoupled from the namespace hierarchy. In Lean, modules are units of code distribution, while namespaces are units of code organization. That is, names defined in the module `Greeting.Smile` are not automatically in a corresponding namespace `Greeting.Smile`. In particular, `happy` is in the `Expression` namespace. Modules may place names into any namespace they like, and the code that imports them may `open` the namespace or not. `import` is used to make the contents of a source file available, while `open` makes names from a namespace available in the current context without prefixes.

The line `open Expression` makes the name `Expression.happy` accessible as `happy` in `main`. Namespaces may also be opened _selectively_, making only some of their names available without explicit prefixes. This is done by writing the desired names in parentheses. For example, `Nat.toFloat` converts a natural number to a `Float`. It can be made available as `toFloat` using `open Nat (toFloat)`.
