#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Messages You May Meet")

#metadata(none) <props-proofs-indexing-messages>

In addition to proving that a statement is true, the `decide` tactic can also prove that it is false. When asked to prove that a one-element list has more than two elements, it returns an error that indicates that the statement is indeed false:

```lean
#eval third ["rabbit"] (by decide)
```

#lean-output("error")[
```text
Tactic `decide` proved that the proposition
  ["rabbit"].length > 2
is false
```
]

The `simp` and `decide` tactics do not automatically unfold definitions with `def`. Attempting to prove `OnePlusOneIsTwo` using `simp` fails:

```lean
theorem onePlusOneIsStillTwo : OnePlusOneIsTwo := by simp
```

The error messages simply states that it could do nothing, because without unfolding `OnePlusOneIsTwo`, no progress can be made:

#lean-output("error")[
```text
`simp` made no progress
```
]

Using `decide` also fails:

```lean
theorem onePlusOneIsStillTwo : OnePlusOneIsTwo := by decide
```

This is also due to it not unfolding `OnePlusOneIsTwo`:

#lean-output("error")[
```text
failed to synthesize
  Decidable OnePlusOneIsTwo

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
```
]

Defining `OnePlusOneIsTwo` with #cross-link("/chapters/03-getting-to-know/03-functions-and-definitions.typ")[`abbrev` fixes the problem] by marking the definition for unfolding.

In addition to the error that occurs when Lean is unable to find compile-time evidence that an indexing operation is safe, polymorphic functions that use unsafe indexing may produce the following message:

```lean
def unsafeThird (xs : List α) : α := xs[2]!
```

#lean-output("error")[
```text
failed to synthesize instance of type class
  Inhabited α

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```
]

This is due to a technical restriction that is part of keeping Lean usable as both a logic for proving theorems and a programming language. In particular, only programs whose types contain at least one value are allowed to crash. This is because a proposition in Lean is a kind of type that classifies evidence of its truth. False propositions have no such evidence. If a program with an empty type could crash, then that crashing program could be used as a kind of fake evidence for a false proposition.

Internally, Lean contains a table of types that are known to have at least one value. This error is saying that some arbitrary type `α` is not necessarily in that table. The next chapter describes how to add to this table, and how to successfully write functions like `unsafeThird`.

Adding whitespace between a list and the brackets used for lookup can cause another message:

```lean
#eval woodlandCritters [1]
```

#lean-output("error")[
```text
Function expected at
  woodlandCritters
but this term has type
  List String

Note: Expected a function because this term is being applied to the argument
  [1]
```
]

Adding a space causes Lean to treat the expression as a function application, and the index as a list that contains a single number. This error message results from having Lean attempt to treat `woodlandCritters` as a function.

== Exercises <props-proofs-indexing-exercises>

- Prove the following theorems using `rfl`: `2 + 3 = 5`, `15 - 8 = 7`, `"Hello, ".append "world" = "Hello, world"`. What happens if `rfl` is used to prove `5 < 18`? Why?
- Prove the following theorems using `by decide`: `2 + 3 = 5`, `15 - 8 = 7`, `"Hello, ".append "world" = "Hello, world"`, `5 < 18`.
- Write a function that looks up the fifth entry in a list. Pass the evidence that this lookup is safe as an argument to the function.
