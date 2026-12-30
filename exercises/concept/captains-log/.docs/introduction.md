# Introduction

`•rand.Range n` gives a random whole number from `0` to `n-1`.
With a left argument, it gives a list of that many.
The results change from one call to the next, so the examples here show what is always true about them.

```bqn
   roll ← 1 + •rand.Range 6
   (1 ≤ roll) ∧ roll ≤ 6
1
   ≠ 10 •rand.Range 6
10
```

## Functions that take no argument

A function that only makes a random value needs no argument.
A header with `·` ignores it, and the call passes anything, usually `@`.

```bqn
   Roll ← {𝕊 ·: 1 + •rand.Range 6}
   ≠ Roll¨ ↕5
5
```

`Roll¨` calls the function once for each element, so the five rolls are independent.
`5⥊Roll @` instead calls it once, and repeats the same roll:

```bqn
   ≠ ⍷ 5 ⥊ Roll @
1
```
