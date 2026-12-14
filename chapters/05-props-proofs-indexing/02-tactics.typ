#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Tactics")

#metadata(none) <tactics>

Proofs are normally written using _tactics_, rather than by providing evidence directly. Tactics are small programs that construct evidence for a proposition. These programs run in a _proof state_ that tracks the statement that is to be proved (called the _goal_) along with the assumptions that are available to prove it. Running a tactic on a goal results in a new proof state that contains new goals. The proof is complete when all goals have been proven.

To write a proof with tactics, begin the definition with `by`. Writing `by` puts Lean into tactic mode until the end of the next indented block. While in tactic mode, Lean provides ongoing feedback about the current proof state. Written with tactics, `onePlusOneIsTwo` is still quite short:

```lean
theorem onePlusOneIsTwo : 1 + 1 = 2 := by
  decide
```

The `decide` tactic invokes a _decision procedure_, which is a program that can check whether a statement is true or false, returning a suitable proof in either case. It is primarily used when working with concrete values like `1` and `2`. The other important tactics in this book are `simp`, short for “simplify,” and `grind`, which can automatically prove many theorems.

Tactics are useful for a number of reasons:

+ Many proofs are complicated and tedious when written out down to the smallest detail, and tactics can automate these uninteresting parts.
+ Proofs written with tactics are easier to maintain over time, because flexible automation can paper over small changes to definitions.
+ Because a single tactic can prove many different theorems, Lean can use tactics behind the scenes to free users from writing proofs by hand. For instance, an array lookup requires a proof that the index is in bounds, and a tactic can typically construct that proof without the user needing to worry about it.

Behind the scenes, indexing notation uses a tactic to prove that the user's lookup operation is safe. This tactic takes many facts about arithmetic into account, combining them with any locally-known facts to attempt to prove that the index is in bounds.

The `simp` tactic is a workhorse of Lean proofs. It rewrites the goal to as simple a form as possible. In many cases, this rewriting simplifies the statement so much that it can be automatically proved. Behind the scenes, a detailed formal proof is constructed, but using `simp` hides this complexity.

Like `decide`, the `grind` tactic is used to finish proofs. It uses a collection of techniques from SMT solvers that can prove a wide variety of theorems. Unlike `simp`, `grind` can never make progress towards a proof without completing it entirely; it either succeeds fully or fails. The `grind` tactic is very powerful, customizable, and extensible; due to this power and flexibility, its output when it fails to prove a theorem contains a lot of information that can help trained Lean users diagnose the reason for the failure. This can be overwhelming in the beginning, so this chapter uses only `decide` and `simp`.
