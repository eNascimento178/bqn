# About

BQN has no separate boolean type.
Comparisons give `1` for true and `0` for false.

```bqn
   3 < 5
1
   3 = 5
0
   3 ≠ 5
1
   1‿5‿3 ≥ 3
⟨ 0 1 1 ⟩
```

## Logic

`∧` is and, `∨` is or, and `¬` is not.

```bqn
   1 ∧ 0
0
   1 ∨ 0
1
   ¬ 1‿0‿1
⟨ 0 1 0 ⟩
```

## Counting

Since the results are numbers, adding them counts how many are true.

```bqn
   +´ 1‿5‿3‿8 > 2
3
```

## All and any

Fold with `∧` to ask if all are true, and with `∨` to ask if any is.

```bqn
   ∧´ 1‿5‿3‿8 > 2
0
   ∨´ 1‿5‿3‿8 > 2
1
```

## Equal or match

`=` compares element by element.
`≡` compares two values as a whole, and always gives a single `1` or `0`.
`≢` is its opposite.

```bqn
   "cat" = "car"
⟨ 1 1 0 ⟩
   "cat" ≡ "car"
0
   "cat" ≢ "car"
1
```

Use `≡` when you want one answer.
`=` fails if the lengths are different, and `≡` does not:

```bqn
   "cat" = "cart"
Error: 𝕨=𝕩: Expected equal shape prefix (⟨3⟩ ≡ ≢𝕨, ⟨4⟩ ≡ ≢𝕩)
   "cat" ≡ "cart"
0
```

## Sorting with the same symbols

With one argument, `∧` sorts up and `∨` sorts down.

```bqn
   ∧ 3‿1‿2
⟨ 1 2 3 ⟩
   ∨ 3‿1‿2
⟨ 3 2 1 ⟩
```

## Arithmetic instead of a choice

A boolean can take part in a calculation.
This gives a discount of 5 only for prices of 20 or more:

```bqn
   {𝕩 - 5 × 𝕩 ≥ 20} 10‿20‿30
⟨ 10 15 25 ⟩
```
