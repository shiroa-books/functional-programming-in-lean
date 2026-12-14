#import "@preview/shiroa:0.4.0": *

#show: book

#book-meta(
  title: "Functional Programming in Lean",
  authors: ("David Thrane Christiansen",),
  repository: "https://github.com/leanprover/fp-lean",
  summary: [
    - #prefix-chapter("chapters/00-preface.typ")[Preface]
    = Introduction
    - #prefix-chapter("chapters/01-introduction.typ")[Introduction]
    - #prefix-chapter("chapters/01-introduction/01-getting-lean.typ")[Getting Lean]
    - #prefix-chapter("chapters/01-introduction/02-typographical-conventions.typ")[Typographical Conventions]
    - #prefix-chapter("chapters/01-introduction/03-unicode.typ")[Unicode]
    - #prefix-chapter("chapters/01-introduction/04-release-history.typ")[Release history]
    - #prefix-chapter("chapters/01-introduction/05-about-the-author.typ")[About the Author]
    - #prefix-chapter("chapters/01-introduction/06-license.typ")[License]
    = Acknowledgments
    - #prefix-chapter("chapters/02-acknowledgments.typ")[Acknowledgments]
    = 1. Getting to Know Lean
    - #chapter("chapters/03-getting-to-know.typ")[1. Getting to Know Lean]
    - #chapter("chapters/03-getting-to-know/01-evaluating.typ")[1.1. Evaluating Expressions]
    - #chapter("chapters/03-getting-to-know/02-getting-to-know-types.typ")[1.2. Types]
    - #chapter("chapters/03-getting-to-know/03-functions-and-definitions.typ")[1.3. Functions and Definitions]
    - #chapter("chapters/03-getting-to-know/04-structures.typ")[1.4. Structures]
    - #chapter("chapters/03-getting-to-know/05-datatypes-and-patterns.typ")[1.5. Datatypes and Patterns]
    - #chapter("chapters/03-getting-to-know/06-polymorphism.typ")[1.6. Polymorphism]
    - #chapter("chapters/03-getting-to-know/07-chars-strings-slices.typ")[1.7. Characters, Strings, and Slices]
    - #chapter("chapters/03-getting-to-know/08-getting-to-know-conveniences.typ")[1.8. Additional Conveniences]
    - #chapter("chapters/03-getting-to-know/09-getting-to-know-summary.typ")[1.9. Summary]
    = 2. Hello, World!
    - #chapter("chapters/04-hello-world.typ")[2. Hello, World!]
    - #chapter("chapters/04-hello-world/01-running-a-program.typ")[2.1. Running a Program]
    - #chapter("chapters/04-hello-world/02-step-by-step.typ")[2.2. Step By Step]
    - #chapter("chapters/04-hello-world/03-starting-a-project.typ")[2.3. Starting a Project]
    - #chapter("chapters/04-hello-world/04-example-cat.typ")[2.4. Worked Example:  cat]
    - #chapter("chapters/04-hello-world/05-hello-world-conveniences.typ")[2.5. Additional Conveniences]
    - #chapter("chapters/04-hello-world/06-hello-world-summary.typ")[2.6. Summary]
    = Interlude: Propositions, Proofs, and Indexing
    - #prefix-chapter("chapters/05-props-proofs-indexing.typ")[Interlude: Propositions, Proofs, and Indexing]
    - #prefix-chapter("chapters/05-props-proofs-indexing/01-propositions-and-proofs.typ")[Propositions and Proofs]
    - #prefix-chapter("chapters/05-props-proofs-indexing/02-tactics.typ")[Tactics]
    - #prefix-chapter("chapters/05-props-proofs-indexing/03-connectives.typ")[Connectives]
    - #prefix-chapter("chapters/05-props-proofs-indexing/04-evidence-passing.typ")[Evidence as Arguments]
    - #prefix-chapter("chapters/05-props-proofs-indexing/05-indexing-without-evidence.typ")[Indexing Without Evidence]
    - #prefix-chapter("chapters/05-props-proofs-indexing/06-props-proofs-indexing-messages.typ")[Messages You May Meet]
    = 3. Overloading and Type Classes
    - #chapter("chapters/06-type-classes.typ")[3. Overloading and Type Classes]
    - #chapter("chapters/06-type-classes/01-positive-numbers.typ")[3.1. Positive Numbers]
    - #chapter("chapters/06-type-classes/02-tc-polymorphism.typ")[3.2. Type Classes and Polymorphism]
    - #chapter("chapters/06-type-classes/03-out-params.typ")[3.3. Controlling Instance Search]
    - #chapter("chapters/06-type-classes/04-arrays-and-indexing.typ")[3.4. Arrays and Indexing]
    - #chapter("chapters/06-type-classes/05-standard-classes.typ")[3.5. Standard Classes]
    - #chapter("chapters/06-type-classes/06-coercions.typ")[3.6. Coercions]
    - #chapter("chapters/06-type-classes/07-type-class-conveniences.typ")[3.7. Additional Conveniences]
    - #chapter("chapters/06-type-classes/08-type-classes-summary.typ")[3.8. Summary]
    = 4. Monads
    - #chapter("chapters/07-monads.typ")[4. Monads]
    - #chapter("chapters/07-monads/01-monad-api-examples.typ")[4.1. One API, Many Applications]
    - #chapter("chapters/07-monads/02-monad-type-class.typ")[4.2. The Monad Type Class]
    - #chapter("chapters/07-monads/03-monads-arithmetic-example.typ")[4.3. Example: Arithmetic in Monads]
    - #chapter("chapters/07-monads/04-monad-do-notation.typ")[4.4. do -Notation for Monads]
    - #chapter("chapters/07-monads/05-io-monad.typ")[4.5. The IO Monad]
    - #chapter("chapters/07-monads/06-monads-conveniences.typ")[4.6. Additional Conveniences]
    - #chapter("chapters/07-monads/07-monads-summary.typ")[4.7. Summary]
    = 5. Functors, Applicative Functors, and Monads
    - #chapter("chapters/08-functors-applicative-functors-and-monads.typ")[5. Functors, Applicative Functors, and Monads]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/01-structure-inheritance.typ")[5.1. Structures and Inheritance]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/02-applicative.typ")[5.2. Applicative Functors]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/03-applicative-laws.typ")[5.3. The Applicative Contract]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/04-alternative.typ")[5.4. Alternatives]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/05-universe-levels.typ")[5.5. Universes]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/06-complete-definitions.typ")[5.6. The Complete Definitions]
    - #chapter("chapters/08-functors-applicative-functors-and-monads/07-structure-applicative-monad-summary.typ")[5.7. Summary]
    = 6. Monad Transformers
    - #chapter("chapters/09-monad-transformers.typ")[6. Monad Transformers]
    - #chapter("chapters/09-monad-transformers/01-io-reader.typ")[6.1. Combining IO and Reader]
    - #chapter("chapters/09-monad-transformers/02-a-monad-construction-kit.typ")[6.2. A Monad Construction Kit]
    - #chapter("chapters/09-monad-transformers/03-monad-transformer-order.typ")[6.3. Ordering Monad Transformers]
    - #chapter("chapters/09-monad-transformers/04-more-do-features.typ")[6.4. More do Features]
    - #chapter("chapters/09-monad-transformers/05-monad-transformer-conveniences.typ")[6.5. Additional Conveniences]
    - #chapter("chapters/09-monad-transformers/06-monad-transformer-summary.typ")[6.6. Summary]
    = 7. Programming with Dependent Types
    - #chapter("chapters/10-dependent-types.typ")[7. Programming with Dependent Types]
    - #chapter("chapters/10-dependent-types/01-indexed-families.typ")[7.1. Indexed Families]
    - #chapter("chapters/10-dependent-types/02-universe-pattern.typ")[7.2. The Universe Design Pattern]
    - #chapter("chapters/10-dependent-types/03-typed-queries.typ")[7.3. Worked Example: Typed Queries]
    - #chapter("chapters/10-dependent-types/04-indices-parameters-universe-levels.typ")[7.4. Indices, Parameters, and Universe Levels]
    - #chapter("chapters/10-dependent-types/05-dependent-type-pitfalls.typ")[7.5. Pitfalls of Programming with Dependent Types]
    - #chapter("chapters/10-dependent-types/06-dependent-types-summary.typ")[7.6. Summary]
    = Interlude: Tactics, Induction, and Proofs
    - #prefix-chapter("chapters/11-tactics-induction-proofs.typ")[Interlude: Tactics, Induction, and Proofs]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/01-proofs-and-uis.typ")[A Note on Proofs and User Interfaces]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/02-recursion-vs-induction.typ")[Recursion and Induction]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/03-induction-tactic.typ")[The Induction Tactic]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/04-tactic-golf.typ")[Tactic Golf]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/05-induction-other-types.typ")[Induction on Other Datatypes]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/06-grind.typ")[The  grind  Tactic]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/07-tactics-induction-proofs-exercises.typ")[Exercises]
    = 8. Programming, Proving, and Performance
    - #chapter("chapters/12-programming-proving-and-performance.typ")[8. Programming, Proving, and Performance]
    - #chapter("chapters/12-programming-proving-and-performance/01-tail-recursion.typ")[8.1. Tail Recursion]
    - #chapter("chapters/12-programming-proving-and-performance/02-proving-tail-rec-equiv.typ")[8.2. Proving Equivalence]
    - #chapter("chapters/12-programming-proving-and-performance/03-array-termination.typ")[8.3. Arrays and Termination]
    - #chapter("chapters/12-programming-proving-and-performance/04-more-inequalities.typ")[8.4. More Inequalities]
    - #chapter("chapters/12-programming-proving-and-performance/05-fin.typ")[8.5. Bounded Numbers]
    - #chapter("chapters/12-programming-proving-and-performance/06-insertion-sort-mutation.typ")[8.6. Insertion Sort and Array Mutation]
    - #chapter("chapters/12-programming-proving-and-performance/07-runtime-special-types.typ")[8.7. Special Types]
    - #chapter("chapters/12-programming-proving-and-performance/08-programs-proofs-summary.typ")[8.8. Summary]
    = 9. Next Steps
    - #chapter("chapters/13-next-steps.typ")[9. Next Steps]
    - #chapter("chapters/13-next-steps/01-learning-lean.typ")[9.1. Learning Lean]
    - #chapter("chapters/13-next-steps/02-mathematics-in-lean.typ")[9.2. Mathematics in Lean]
    - #chapter("chapters/13-next-steps/03-using-dependent-types-in-computer-science.typ")[9.3. Using Dependent Types in Computer Science]
    - #chapter("chapters/13-next-steps/04-programming-with-dependent-types.typ")[9.4. Programming with Dependent Types]
    - #chapter("chapters/13-next-steps/05-understanding-dependent-types.typ")[9.5. Understanding Dependent Types]
  ],
)

// re-export page template and helpers
#import "/templates/page.typ": project
#import "/templates/helpers.typ": lean-output, example-file, callout
#let book-page = project
#let cross-link = cross-link
