#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Typographical Conventions")

#metadata(none) <typographical-conventions>

Code examples that are provided to Lean as _input_ are formatted like this:

```lean
def add1 (n : Nat) : Nat := n + 1
```

```lean
#eval add1 7
```

The last line above (beginning with `#eval`) is a command that instructs Lean to calculate an answer. Lean's replies are formatted like this:

#lean-output("info")[
```text
8
```
]

Error messages returned by Lean are formatted like this:

#lean-output("error")[
```text
Application type mismatch: The argument
  "seven"
has type
  String
but is expected to have type
  Nat
in the application
  add1 "seven"
```
]

Warnings are formatted like this:

#lean-output("warning")[
```text
declaration uses `sorry`
```
]
