#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "The Induction Tactic")

#metadata(none) <induction-tactic>

Writing proofs by induction as recursive functions that use helpers such as `congrArg` does not always do a good job of expressing the intentions behind the proof. While recursive functions indeed have the structure of induction, they should probably be viewed as an _encoding_ of a proof. Furthermore, Lean's tactic system provides a number of opportunities to automate the construction of a proof that are not available when writing the recursive function explicitly. Lean provides an induction _tactic_ that can carry out an entire proof by induction in a single tactic block. Behind the scenes, Lean constructs the recursive function that corresponds the use of induction.

To prove `plusR_zero_left` with the `induction` tactic, begin by writing its signature (using `theorem`, because this really is a proof). Then, use `by induction k` as the body of the definition:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k
```

The resulting message states that there are two goals:

#lean-output("error")[
```text
unsolved goals
case zero
⊢ 0 = Nat.plusR 0 0

case succ
n✝ : Nat
a✝ : n✝ = Nat.plusR 0 n✝
⊢ n✝ + 1 = Nat.plusR 0 (n✝ + 1)
```
]

A tactic block is a program that is run while the Lean type checker processes a file, somewhat like a much more powerful C preprocessor macro. The tactics generate the actual program.

In the tactic language, there can be a number of goals. Each goal consists of a type together with some assumptions. These are analogous to using underscores as placeholders—the type in the goal represents what is to be proved, and the assumptions represent what is in-scope and can be used. In the case of the goal `case zero`, there are no assumptions and the type is `Nat.zero = Nat.plusR 0 Nat.zero`—this is the theorem statement with `0` instead of `k`. In the goal `case succ`, there are two assumptions, named `n✝` and `n_ih✝`. Behind the scenes, the `induction` tactic creates a dependent pattern match that refines the overall type, and `n✝` represents the argument to `Nat.succ` in the pattern. The assumption `n_ih✝` represents the result of calling the generated function recursively on `n✝`. Its type is the overall type of the theorem, just with `n✝` instead of `k`. The type to be fulfilled as part of the goal `case succ` is the overall theorem statement, with `Nat.succ n✝` instead of `k`.

The two goals that result from the use of the `induction` tactic correspond to the base case and the induction step in the description of mathematical induction. The base case is `case zero`. In `case succ`, `n_ih✝` corresponds to the induction hypothesis, while the whole of `case succ` is the induction step.

The next step in writing the proof is to focus on each of the two goals in turn. Just as `pure ()` can be used in a `do` block to indicate “do nothing”, the tactic language has a statement `skip` that also does nothing. This can be used when Lean's syntax requires a tactic, but it's not yet clear which one should be used. Adding `with` to the end of the `induction` statement provides a syntax that is similar to pattern matching:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => skip
  | succ n ih => skip
```

Each of the two `skip` statements has a message associated with it. The first shows the base case:

#lean-output("error")[
```text
unsolved goals
case zero
⊢ 0 = Nat.plusR 0 0
```
]

The second shows the induction step:

#lean-output("error")[
```text
unsolved goals
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ n + 1 = Nat.plusR 0 (n + 1)
```
]

In the induction step, the inaccessible names with daggers have been replaced with the names provided after `succ`, namely `n` and `ih`.

The cases after `induction`` ...``with` are not patterns: they consist of the name of a goal followed by zero or more names. The names are used for assumptions introduced in the goal; it is an error to provide more names than the goal introduces:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => skip
  | succ n ih lots of names => skip
```

#lean-output("error")[
```text
Too many variable names provided at alternative `succ`: 5 provided, but 2 expected
```
]

Focusing on the base case, the `rfl` tactic works just as well inside of the `induction` tactic as it does in a recursive function:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih => skip
```

In the recursive function version of the proof, a type annotation made the expected type something that was easier to understand. In the tactic language, there are a number of specific ways to transform a goal to make it easier to solve. The `unfold` tactic replaces a defined name with its definition:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    unfold Nat.plusR
```

Now, the right-hand side of the equality in the goal has become `Nat.plusR 0 n + 1` instead of `Nat.plusR 0 (Nat.succ n)`:

#lean-output("error")[
```text
unsolved goals
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ n + 1 = Nat.plusR 0 n + 1
```
]

Instead of appealing to functions like `congrArg` and operators like `▸`, there are tactics that allow equality proofs to be used to transform proof goals. One of the most important is `rw`, which takes a list of equality proofs and replaces the left side with the right side in the goal. This almost does the right thing in `plusR_zero_left`:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    unfold Nat.plusR
    rw [ih]
```

However, the direction of the rewrite was incorrect. Replacing `n` with `Nat.plusR 0 n` made the goal more complicated rather than less complicated:

#lean-output("error")[
```text
unsolved goals
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ Nat.plusR 0 n + 1 = Nat.plusR 0 (Nat.plusR 0 n) + 1
```
]

This can be remedied by placing a left arrow before `ih` in the call to `rw`, which instructs it to replace the right-hand side of the equality with the left-hand side:

```lean
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    unfold Nat.plusR
    rw [←ih]
```

This rewrite makes both sides of the equation identical, and Lean takes care of the `rfl` on its own. The proof is complete.
