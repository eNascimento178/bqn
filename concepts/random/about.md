# About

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

## Choosing from a list

A random index picks a random element:

```bqn
   colors ← "red"‿"green"‿"blue"
   ⊑ (<(•rand.Range ≠colors) ⊑ colors) ∊ colors
1
```

## Without repetition

`k •rand.Deal n` gives `k` different numbers from `↕n`, in random order.
With `k` equal to `n` it mixes up the whole range.

```bqn
   ∧ 5 •rand.Deal 5
⟨ 0 1 2 3 4 ⟩
   ∧´ ∊ 3 •rand.Deal 10
1
```

## Numbers between 0 and 1

`•rand.Range 0` gives a number that is at least 0 and less than 1.

```bqn
   r ← •rand.Range 0
   (0 ≤ r) ∧ r < 1
1
```

## The same numbers every time

`•MakeRand` makes a generator from a seed.
Two generators with the same seed give the same numbers, which helps when a program must be checked.

```bqn
   a ← •MakeRand 42
   b ← •MakeRand 42
   (10 a.Range 100) ≡ 10 b.Range 100
1
```
