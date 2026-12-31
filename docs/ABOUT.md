# About

[BQN][bqn-link] is an array programming language, in the tradition of APL, designed by Marshall Lochbaum and first released in 2020.
Its name is three letters that happen to match "Big Questions Notation", and you may pronounce it "bacon".

In BQN, a program works on whole arrays at once.
Each built-in function is one symbol, such as `+´` for a sum or `⍷` for the unique elements of a list, so a short line can say a lot.
Here is the average of a list:

```bqn
Avg ← +´ ÷ ≠
Avg 3‿1‿4‿1‿5    # 2.8
```

BQN keeps the great ideas of APL and puts them on firmer footing:

- Infix notation has no precedence rules to remember: expressions are read from right to left.
- Arrays have any number of dimensions, and the built-in operations handle them all.
- Functions are first-class values, and modifiers combine them into new functions.
- Trains and combinators let you write functions without naming their arguments.
- Blocks in `{}` are lightweight anonymous functions, and namespaces keep larger programs organized.

The track teaches you to think in arrays: to replace loops with operations on whole lists and tables.

[bqn-link]: https://mlochbaum.github.io/BQN/index.html
