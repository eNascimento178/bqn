# Introduction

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
