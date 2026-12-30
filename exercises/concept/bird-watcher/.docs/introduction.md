# Introduction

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
