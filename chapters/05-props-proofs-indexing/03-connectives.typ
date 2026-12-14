#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Connectives")

#metadata(none) <connectives>

The basic building blocks of logic, such as “and”, “or”, “true”, “false”, and “not”, are called _logical connectives_. Each connective defines what counts as evidence of its truth. For example, to prove a statement “_A_ and _B_”, one must prove both _A_ and _B_. This means that evidence for “_A_ and _B_” is a pair that contains both evidence for _A_ and evidence for _B_. Similarly, evidence for “_A_ or _B_” consists of either evidence for _A_ or evidence for _B_.

In particular, most of these connectives are defined like datatypes, and they have constructors. If `A` and `B` are propositions, then “`A` and `B`” (written `A ∧ B`) is a proposition. Evidence for `A ∧ B` consists of the constructor `And.intro`, which has the type `A → B → A ∧ B`. Replacing `A` and `B` with concrete propositions, it is possible to prove `1 + 1 = 2 ∧ "Str".append "ing" = "String"` with `And.intro rfl rfl`. Of course, `decide` is also powerful enough to find this proof:

```lean
theorem addAndAppend : 1 + 1 = 2 ∧ "Str".append "ing" = "String" := by
  decide
```

Similarly, “`A` or `B`” (written `A ∨ B`) has two constructors, because a proof of “`A` or `B`” requires only that one of the two underlying propositions be true. There are two constructors: `Or.inl`, with type `A → A ∨ B`, and `Or.inr`, with type `B → A ∨ B`.

Implication (if `A` then `B`) is represented using functions. In particular, a function that transforms evidence for `A` into evidence for `B` is itself evidence that `A` implies `B`. This is different from the usual description of implication, in which `A → B` is shorthand for `¬A ∨ B`, but the two formulations are equivalent.

Because evidence for an “and” is a constructor, it can be used with pattern matching. For instance, a proof that `A` and `B` implies `A` or `B` is a function that pulls the evidence of `A` (or of `B`) out of the evidence for `A` and `B`, and then uses this evidence to produce evidence of `A` or `B`:

```lean
theorem andImpliesOr : A ∧ B → A ∨ B :=
  fun andEvidence =>
    match andEvidence with
    | And.intro a b => Or.inl a
```

#table(
  columns: 3,
  table.header([Connective], [Lean Syntax], [Evidence]),
  [True],
  [`True`],
  [`True.intro : True`],
  [False],
  [`False`],
  [No evidence],
  [`A` and `B`],
  [`A ∧ B`],
  [`And.intro : A → B → A ∧ B`],
  [`A` or `B`],
  [`A ∨ B`],
  [Either `Or.inl : A → A ∨ B` or `Or.inr : B → A ∨ B`],
  [`A` implies `B`],
  [`A → B`],
  [A function that transforms evidence of `A` into evidence of `B`],
  [not `A`],
  [`¬A`],
  [A function that would transform evidence of `A` into evidence of `False`],
)

The `decide` tactic can prove theorems that use these connectives. For example:

```lean
theorem onePlusOneOrLessThan : 1 + 1 = 2 ∨ 3 < 5 := by decide
theorem notTwoEqualFive : ¬(1 + 1 = 5) := by decide
theorem trueIsTrue : True := by decide
theorem trueOrFalse : True ∨ False := by decide
theorem falseImpliesTrue : False → True := by decide
```
