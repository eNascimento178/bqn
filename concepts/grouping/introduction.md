# Introduction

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
