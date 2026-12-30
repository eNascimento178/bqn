# Introduction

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
