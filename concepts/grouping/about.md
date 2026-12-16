# About

`⊔`, called _group_, collects the elements on its right into lists.
The left argument gives, for each element, the index of its group.

```bqn
   0‿1‿0‿2 ⊔ "abcd"
⟨ "ac" "b" "d" ⟩
```

Use `⊐` to turn any values into group indices, in the order of first appearance:

```bqn
   (⊐ "banana") ⊔ ↕6
⟨ ⟨ 0 ⟩ ⟨ 1 3 5 ⟩ ⟨ 2 4 ⟩ ⟩
   ≠¨ (⊐ "banana") ⊔ ↕6
⟨ 1 3 2 ⟩
```

The last line counts each letter.

An index of `¯1` leaves the element out.

```bqn
   0‿¯1‿0‿1 ⊔ "abcd"
⟨ "ac" "d" ⟩
```

## Splitting into runs

A scan that counts the places where a new group starts gives the group indices.
Here each group is a run of equal letters:

```bqn
   word ← "aaabcc"
   word ≠ @ » word
⟨ 1 0 0 1 1 0 ⟩
   +` word ≠ @ » word
⟨ 1 1 1 2 3 3 ⟩
   (¯1 + +` word ≠ @ » word) ⊔ word
⟨ "aaa" "b" "cc" ⟩
```

## Splitting at a separator

Counting the separators numbers the words, and an index of `¯1` drops the separators themselves:

```bqn
   text ← "one two three"
   sep ← text = ' '
   +`sep
⟨ 0 0 0 1 1 1 1 2 2 2 2 2 2 ⟩
   (¯1 + (¬sep) × 1 + +`sep) ⊔ text
⟨ "one" "two" "three" ⟩
```

## Ordering by a key

`⍋`, called _grade_, gives the indices that would sort an array.
Selecting with them sorts one array by the values of another.

```bqn
   ⍋ 3‿1‿2
⟨ 1 2 0 ⟩
   (⍋ 3‿1‿2) ⊏ "abc"
"bca"
```

`⍒` grades from the largest to the smallest.
