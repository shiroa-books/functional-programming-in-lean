#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Indexing Without Evidence")

#metadata(none) <indexing-without-evidence>

In cases where it's not practical to prove that an indexing operation is in bounds, there are other alternatives. Adding a question mark results in an `Option`, where the result is `some` if the index is in bounds, and `none` otherwise. For example:

```lean
def thirdOption (xs : List α) : Option α := xs[2]?
```

```lean
#eval thirdOption woodlandCritters
```

#lean-output("info")[
```text
some "snail"
```
]

```lean
#eval thirdOption ["only", "two"]
```

#lean-output("info")[
```text
none
```
]

There is also a version that crashes the program when the index is out of bounds, rather than returning an `Option`:

```lean
#eval woodlandCritters[1]!
```

#lean-output("info")[
```text
"deer"
```
]
