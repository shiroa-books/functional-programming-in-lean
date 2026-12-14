#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "1.2. Types")

#metadata(none) <getting-to-know-types>

Types classify programs based on the values that they can compute. Types serve a number of roles in a program:

+ They allow the compiler to make decisions about the in-memory representation of a value.
+ They help programmers to communicate their intent to others, serving as a lightweight specification for the inputs and outputs of a function. The compiler ensures that the program adheres to this specification.
+ They prevent various potential mistakes, such as adding a number to a string, and thus reduce the number of tests that are necessary for a program.
+ They help the Lean compiler automate the production of auxiliary code that can save boilerplate.

Lean's type system is unusually expressive. Types can encode strong specifications like “this sorting function returns a permutation of its input” and flexible specifications like “this function has different return types, depending on the value of its argument”. The type system can even be used as a full-blown logic for proving mathematical theorems. This cutting-edge expressive power doesn't make simpler types unnecessary, however, and understanding these simpler types is a prerequisite for using the more advanced features.

Every program in Lean must have a type. In particular, every expression must have a type before it can be evaluated. In the examples so far, Lean has been able to discover a type on its own, but it is sometimes necessary to provide one. This is done using the colon operator inside parentheses:

```lean
#eval (1 + 2 : Nat)
```

Here, `Nat` is the type of _natural numbers_, which are arbitrary-precision unsigned integers. In Lean, `Nat` is the default type for non-negative integer literals. This default type is not always the best choice. In C, unsigned integers underflow to the largest representable numbers when subtraction would otherwise yield a result less than zero. `Nat`, however, can represent arbitrarily-large unsigned numbers, so there is no largest number to underflow to. Thus, subtraction on `Nat` returns `zero` when the answer would have otherwise been negative. For instance,

```lean
#eval (1 - 2 : Nat)
```

evaluates to `0` rather than `-1`. To use a type that can represent the negative integers, provide it directly:

```lean
#eval (1 - 2 : Int)
```

With this type, the result is `-1`, as expected.

To check the type of an expression without evaluating it, use `#check` instead of `#eval`. For instance:

```lean
#check (1 - 2 : Int)
```

reports `1 - 2 : Int` without actually performing the subtraction.

When a program can't be given a type, an error is returned from both `#check` and `#eval`. For instance:

```lean
#check String.append ["hello", " "] "world"
```

outputs

#lean-output("error")[
```text
Application type mismatch: The argument
  ["hello", " "]
has type
  List String
but is expected to have type
  String
in the application
  String.append ["hello", " "]
```
]

because the first argument to `String.append` is expected to be a string, but a list of strings was provided instead.
