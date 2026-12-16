# About

A sequence of functions in parentheses, with no argument to act on, is a **train**, and it is itself a function.
Code written this way is called **tacit**.

## Three functions

The outer two are applied to the argument, and the middle one combines their results.

`(F G H) 𝕩` means `(F 𝕩) G (H 𝕩)`

The average is the sum divided by the length:

```bqn
   Average ← +´ ÷ ≠
   Average 1‿2‿3‿4
2.5
```

## Two functions

The right one is applied first, then the left one.

`(F G) 𝕩` means `F (G 𝕩)`

```bqn
   Largest ← ⊑ ∨
   Largest 3‿9‿4
9
```

## The argument itself

`⊢` gives its right argument unchanged, and `⊣` its left one.

```bqn
   IsWhole ← ⌊ = ⊢
   IsWhole 3‿3.5‿4
⟨ 1 0 1 ⟩
```

## Two arguments

With two arguments, the outer functions get both.

```bqn
   10 (+ × -) 3
91
```

## Constants

The first position of a train can be a value.

```bqn
   (1 + ⊢) 5
6
```

## Longer trains

A train is read from the right, in groups of three: `(F G H I J)` is `F G (H I J)`.

```bqn
   Range ← ⌈´ - ⌊´
   Range 3‿9‿4
6
```

## Hooks

J and APL programmers know other ways to combine two functions, and in BQN they are written with a modifier.
`F⊸G 𝕩` means `(F 𝕩) G 𝕩`, and `F⟜G 𝕩` means `𝕩 F (G 𝕩)`.

```bqn
   ⍋⊸⊏ "banana"
"aaabnn"
   -⟜» 1‿4‿9‿16
⟨ 1 3 5 7 ⟩
```

## When to stop

A block with `𝕩` does the same job, and is often easier to read when an argument is used in several places.
