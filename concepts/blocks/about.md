# About

Code between `{` and `}` is a **block**.
A block that mentions `𝕩` or `𝕨` is a function.

```bqn
   Area ← {𝕨 × 𝕩}
   3 Area 4
12
```

A block can have several statements, on separate lines or separated by `⋄`.
The result is the value of the last one, and names defined inside are local.

```bqn
   Average ← {sum ← +´𝕩 ⋄ sum ÷ ≠𝕩}
   Average 2‿4‿9
5
```

## Headers

A header names the arguments. It ends with `:`, and `𝕊` stands for the function itself.

```bqn
   Area ↩ {width 𝕊 height: width × height}
   3 Area 4
12
```

A header can also take a list apart:

```bqn
   Swap ← {𝕊 a‿b: b‿a}
   Swap 1‿2
⟨ 2 1 ⟩
```

## Recursion

Inside a block, `𝕊` calls the block again.
A block can have several bodies, separated by `;`, and a header with a constant applies only to that argument.

```bqn
   Factorial ← {𝕊 0: 1; 𝕩 × 𝕊 𝕩-1}
   Factorial 5
120
```

## Blocks that run at once

A block with no `𝕨`, `𝕩`, `𝕊` or header is **not** a function.
It runs immediately, and its result takes its place.

```bqn
   1 + {a ← 2 ⋄ a × 10}
21
```

To get a function that ignores its argument, use a header: `·` is an argument with no name.

```bqn
   Dice ← {𝕊 ·: 4}
   Dice @
4
```

## The left argument may be missing

When a function is called with one argument, `𝕨` is _nothing_, written `·`.
`⊘` chooses between two functions: the left one for a call with one argument, and the right one for a call with two.

```bqn
   Greet ← {"Hello, "∾𝕩} ⊘ {𝕨∾", "∾𝕩}
   Greet "Ann"
"Hello, Ann"
   "Good morning" Greet "Ann"
"Good morning, Ann"
```

For a default value, write `𝕨⊣value`: it gives `𝕨` when there is one, and the value otherwise.

```bqn
   Power ← {𝕩 ⋆ 𝕨⊣2}
   Power 5
25
   3 Power 5
125
```

## Local state

`↩` changes a name from an outer block, so a function can keep state:

```bqn
   count ← 0
   Next ← {𝕊 ·: count ↩ count + 1}
   Next @
1
   Next @
2
```
