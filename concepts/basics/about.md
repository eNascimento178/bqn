# About

BQN is an array programming language designed by Marshall Lochbaum in 2020.
It is a modern relative of APL and J: short symbols called **primitives** work on whole arrays at once.

In the examples, lines indented by three spaces are typed by you, and the lines below them are BQN's reply.

## Comments

`#` starts a comment that runs to the end of the line.

## Functions

A function takes one argument, on its right, or two arguments, one on each side.
Most primitives have a meaning for each case, and the arguments decide which one applies.

```bqn
   10 - 4     # two arguments: subtract
6
   - 4        # one argument: negate
¯4
   8 ÷ 2
4
   ÷ 2        # reciprocal
0.5
```

A negative number starts with `¯`, because `-` is a function.

## Right to left

All functions have the same precedence.
Each function takes everything to its right as its right argument, so evaluation runs from right to left.
Use parentheses to change the order.

```bqn
   2 × 3 + 4
14
   (2 × 3) + 4
10
   10 - 5 - 2
7
```

## Names

`←` gives a name to a value, and `↩` changes the value of a name that exists.

```bqn
   price ← 20
   price × 3
60
   price ↩ 25
   price × 3
75
```

## Defining functions

Write the body of a function between `{` and `}`.
Inside it, `𝕩` is the right argument and `𝕨` is the left argument.

```bqn
   Double ← {2 × 𝕩}
   Double 5
10
   AddTwice ← {𝕨 + 2 × 𝕩}
   1 AddTwice 10
21
```

## Names have roles

The first letter of a name tells BQN how the name is used:

- `price`, a lowercase letter: a value, or _subject_;
- `Double`, an uppercase letter: a function;
- `_twice`, an underscore first: a 1-modifier;
- `_then_`, an underscore at both ends: a 2-modifier.

Apart from that, BQN ignores case and underscores in names, so `AddTwice`, `Add_twice` and `add_twice` all name the same thing.
Written as `add_twice`, the function is a value that can be put in a list; written as `Add_twice`, it can be called.

## Typing the symbols

In the [online REPL](https://mlochbaum.github.io/BQN/try.html) and in most editor plugins, type a backslash and then a key: `\-` is `÷`, `\=` is `×`, `\[` is `←`, `\'` is `↩` and `\?` is `⇐`.
The [keymap](https://mlochbaum.github.io/BQN/keymap.html) shows all of them.

## Exporting names

A file is a program, and `⇐` defines a name that other files can use.
This is how a solution makes its functions visible to the tests:

```bqn
Double ⇐ {2 × 𝕩}
```
