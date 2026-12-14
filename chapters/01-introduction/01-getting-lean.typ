#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Getting Lean")

#metadata(none) <getting-lean>

Before writing and running programs written in Lean, you'll need to set up Lean on your own computer. The Lean tooling consists of the following:

- `elan` manages the Lean compiler toolchains, similarly to `rustup` or `ghcup`.
- `lake` builds Lean packages and their dependencies, similarly to `cargo`, `make`, or Gradle.
- `lean` type checks and compiles individual Lean files as well as providing information to programmer tools about files that are currently being written. Normally, `lean` is invoked by other tools rather than directly by users.
- Plugins for editors, such as Visual Studio Code or Emacs, that communicate with `lean` and present its information conveniently.

Please refer to the #link("https://lean-lang.org/lean4/doc/quickstart.html")[Lean manual] for up-to-date instructions for installing Lean.
