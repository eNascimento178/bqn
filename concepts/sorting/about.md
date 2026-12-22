# About

With one argument, `∧` sorts up and `∨` sorts down.
They sort numbers, characters, and also lists such as strings.

```bqn
   ∧ 3‿1‿2
⟨ 1 2 3 ⟩
   ∨ "banana"
"nnbaaa"
   ∧ "pear"‿"apple"‿"fig"
⟨ "apple" "fig" "pear" ⟩
```

## How lists are ordered

Lists are compared like words in a dictionary: element by element, and a shorter list comes first when it is the start of a longer one.
Numbers come before characters.

```bqn
   ∧ ⟨2‿1, 1‿5, 1‿2‿0, 1‿2⟩
⟨ ⟨ 1 2 ⟩ ⟨ 1 2 0 ⟩ ⟨ 1 5 ⟩ ⟨ 2 1 ⟩ ⟩
   ∧ 'b'‿2‿'a'‿1
⟨ 1 2 'a' 'b' ⟩
```

So a list of pairs is sorted by the first element, and then by the second:

```bqn
   ∧ ⟨"bob"‿2, "ann"‿5, "bob"‿1⟩
⟨ ⟨ "ann" 5 ⟩ ⟨ "bob" 1 ⟩ ⟨ "bob" 2 ⟩ ⟩
```

## Grade

`⍋`, called _grade up_, gives the indices that would sort a list, and `⍒` is _grade down_.
Selecting with them sorts the list.

```bqn
   ⍋ 30‿10‿20
⟨ 1 2 0 ⟩
   (⍋ 30‿10‿20) ⊏ 30‿10‿20
⟨ 10 20 30 ⟩
   ⍒ 30‿10‿20
⟨ 0 2 1 ⟩
```

## Sorting by a key

The indices from one list can select from another one.
This sorts the names by age:

```bqn
   names ← "ann"‿"bob"‿"cy"
   ages ← 31‿25‿40
   (⍋ ages) ⊏ names
⟨ "bob" "ann" "cy" ⟩
```

The key can be anything that `∧` can sort, so a list of keys sorts by several things at once.
Here the most points come first, and equal points are sorted by name:

```bqn
   teams ← ⟨"cats"‿3, "ants"‿6, "bees"‿3⟩
   (⍋ {⟨-1⊑𝕩, ⊑𝕩⟩}¨ teams) ⊏ teams
⟨ ⟨ "ants" 6 ⟩ ⟨ "bees" 3 ⟩ ⟨ "cats" 3 ⟩ ⟩
```

Grade is _stable_: elements with equal keys keep their order.

```bqn
   words ← "bb"‿"a"‿"cc"‿"d"
   (⍋ ≠¨ words) ⊏ words
⟨ "a" "d" "bb" "cc" ⟩
```

## The largest ones

`⊑∨` is the largest element, and `3↑∨` the three largest.
`(⊑⍋k)⊑x` is the element of `x` with the smallest key.

```bqn
   ⊑∨ 4‿9‿2‿7
9
   3 ↑ ∨ 4‿9‿2‿7
⟨ 9 7 4 ⟩
   (⊑⍋ ≠¨ words) ⊑ words
"a"
```

## Grading twice

`⍋⍋` gives the place of each element in the sorted list.

```bqn
   ⍋⍋ 30‿10‿20
⟨ 2 0 1 ⟩
```

Selecting with `⍋p` undoes a selection with `p`, so a list that was mixed up in a known order can be put back:

```bqn
   p ← 2‿0‿3‿1
   mixed ← p ⊏ "abcd"
   mixed
"cadb"
   (⍋ p) ⊏ mixed
"abcd"
```

## Where a value fits

With two arguments, `⍋` tells for each value on the right how many elements of the sorted list on the left are not larger.

```bqn
   10‿20‿30 ⍋ 5‿20‿25‿99
⟨ 0 2 2 3 ⟩
```
