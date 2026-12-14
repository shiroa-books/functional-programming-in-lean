#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Recursion and Induction")

#metadata(none) <recursion-vs-induction>

The functions `plusR_succ_left` and `plusR_zero_left` from the preceding chapter can be seen from two perspectives. On the one hand, they are recursive functions that build up evidence for a proposition, just as other recursive functions might construct a list, a string, or any other data structure. On the other, they also correspond to proofs by _mathematical induction_.

Mathematical induction is a proof technique where a statement is proven for _all_ natural numbers in two steps:

+ The statement is shown to hold for $0$. This is called the _base case_.
+ Under the assumption that the statement holds for some arbitrarily chosen number $n$, it is shown to hold for $n + 1$. This is called the _induction step_. The assumption that the statement holds for $n$ is called the _induction hypothesis_.

Because it's impossible to check the statement for _every_ natural number, induction provides a means of writing a proof that could, in principle, be expanded to any particular natural number. For example, if a concrete proof were desired for the number 3, then it could be constructed by using first the base case and then the induction step three times, to show the statement for 0, 1, 2, and finally 3. Thus, it proves the statement for all natural numbers.
