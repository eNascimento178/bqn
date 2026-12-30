# Introduction

BQN has no `if` keyword.
Instead, the body of a block can start with a condition followed by `?`.
If it gives `0`, BQN goes on to the next body, after `;`.

```bqn
   Size ← {𝕩 < 10 ? "small" ; 𝕩 < 100 ? "medium" ; "large"}
   Size 5
"small"
   Size 50
"medium"
   Size 500
"large"
```

## Choose

`◶` picks one function from a list.
Its left operand gives the index, so a condition picks the function at index 0 when it is false and 1 when it is true.
Here `2⊸|` is the function `|` with 2 as its left argument, and `÷⟜2` is `÷` with 2 as its right one.

```bqn
   Half ← 2⊸| ◶ ⟨÷⟜2, "odd"⟩
   Half 10
5
   Half 7
"odd"
```

## Repeat

`⍟` applies a function a number of times.

```bqn
   (2⊸×⍟3) 1
8
```

With a condition as the number, 0 or 1, it means "only if":

```bqn
   Positive ← -⍟(0⊸>)
   Positive ¯3
3
   Positive 3
3
```
