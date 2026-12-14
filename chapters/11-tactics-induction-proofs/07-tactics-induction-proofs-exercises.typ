#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Exercises")

#metadata(none) <tactics-induction-proofs-exercises>

- Prove `plusR_succ_left` using the `induction`` ...``with` tactic.
- Rewrite the proof of `plusR_succ_left` to use `<;>` in a single line.
- Prove that appending lists is associative using induction on lists:

  ```lean
  theorem List.append_assoc (xs ys zs : List α) :
      xs ++ (ys ++ zs) = (xs ++ ys) ++ zs
  ```
