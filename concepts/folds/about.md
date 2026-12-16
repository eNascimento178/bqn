# About

The modifier `´`, called _fold_, puts a function between the elements of a list.

```bqn
   +´ 1‿2‿3‿4
10
   ×´ 1‿2‿3‿4
24
   ⌈´ 3‿9‿4
9
```

## Scan

`` ` ``, called _scan_, keeps the result of every step.

```bqn
   +` 1‿2‿3‿4
⟨ 1 3 6 10 ⟩
   ⌈` 3‿1‿4‿1‿5
⟨ 3 3 4 4 5 ⟩
   ⌈` 0‿0‿1‿0‿1
⟨ 0 0 1 1 1 ⟩
```

The last line shows a common use: everything from the first `1` on.

## Starting value

A left argument is used as the starting value.

```bqn
   10 +´ 1‿2‿3
16
```

## Empty lists

The fold of an empty list is the value that changes nothing: 0 for `+`, 1 for `×`, and `¯∞` for `⌈`.

```bqn
   +´ ⟨⟩
0
   ×´ ⟨⟩
1
```

A function without such a value, such as your own block, needs a starting value.

## Fold goes from right to left

Like everything in BQN, fold works from the right, but scan goes from the left.
For `+` it makes no difference, but for `-` it does: `1-(2-(3-4))`.

```bqn
   -´ 1‿2‿3‿4
¯2
   -` 1‿2‿3‿4
⟨ 1 ¯1 ¯4 ¯8 ⟩
```

In the block of a fold, `𝕩` is the result so far and `𝕨` the next element.

```bqn
   {𝕨 + 10 × 𝕩}´ ⌽ 4‿0‿7
407
```

## Folding a table

`˝` folds along the first axis of an array, so a table gives the totals of its columns.

```bqn
   +˝ 2‿3 ⥊ ↕6
⟨ 3 5 7 ⟩
```
