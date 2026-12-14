#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "The  grind  Tactic")

#metadata(none) <grind>

The `grind` tactic can automatically prove many theorems. Like `simp`, it accepts an optional list of additional facts to take into consideration or functions to unfold; unlike `simp`, it automatically takes local hypotheses into consideration. Additionally, `grind`'s support for reasoning about specific mathematical domains is far stronger than `simp`'s arithmetic support. The proof of `BinTree.mirror_count` can rewritten to use `grind`:

```lean
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t <;> grind [BinTree.mirror, BinTree.count]
```

Because the proofs in this book are fairly modest, most of them do not provide an opportunity for `grind` to show its full power. However, it is very convenient in some of the later proofs in the book.
