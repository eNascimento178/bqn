# Introduction

BQN has no set type: a list can be used as one.
`⍷`, called _deduplicate_, keeps the first copy of each value, and `∊`, called _member of_, tells whether each element of the left list is in the right one.

```bqn
   ⍷ 3‿1‿3‿2‿1
⟨ 3 1 2 ⟩
   1‿4 ∊ 3‿1‿2
⟨ 1 0 ⟩
```

## Set operations

Intersection and difference keep the elements of one list that are, or are not, in the other.
Union joins the lists and removes duplicates.

```bqn
   a ← 1‿2‿3‿4
   b ← 3‿4‿5
   (a ∊ b) / a
⟨ 3 4 ⟩
   (¬a ∊ b) / a
⟨ 1 2 ⟩
   ⍷ a ∾ b
⟨ 1 2 3 4 5 ⟩
```

Folds of `∊` answer questions about whole sets:

```bqn
   ∧´ b ∊ a
0
   ∧´ 3‿4 ∊ a
1
   ∨´ 5‿6 ∊ a
0
```

The order of a list doesn't matter for a set, so two sets are equal when they match after sorting and removing duplicates:

```bqn
   3‿1‿1‿2 ≡○(∧⍷) 1‿2‿3
1
```
