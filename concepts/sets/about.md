# About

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

## Are all elements different?

With one argument, `∊` marks the first time each value appears.
All of them are first times when there are no duplicates:

```bqn
   ∊ "letter"
⟨ 1 1 1 0 0 1 ⟩
   ∧´ ∊ "letter"
0
   ∧´ ∊ "lumber"
1
```

`≠⍷` counts the different values.

```bqn
   ≠ ⍷ "letter"
4
```

## Sets of strings

`∊` looks at the elements of its left argument, so a single string must be enclosed with `<` to be looked up as one value.
The result is then an array with one element, which `⊑` takes out:

```bqn
   words ← "cat"‿"dog"‿"cow"
   ⊑ (<"dog") ∊ words
1
   "dog" ∊ words
⟨ 0 0 0 ⟩
   "dog"‿"emu" ∊ words
⟨ 1 0 ⟩
```

## Finding a list inside another

With two arguments, `⍷`, called _find_, marks every place where the left list starts in the right one.

```bqn
   "ab" ⍷ "cabab"
⟨ 0 1 0 1 ⟩
   ∨´ 2‿3 ⍷ 1‿2‿3‿4
1
```

When the left list is longer, there are no places at all:

```bqn
   "abc" ⍷ "ab"
⟨⟩
```
