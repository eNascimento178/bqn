# Introduction

`∊` tells, for each element on its left, whether it is in the list on its right.

```bqn
   "hello" ∊ "aeiou"
⟨ 0 1 0 0 1 ⟩
```

`⊐` gives the index of each element on its **right** in the list on its left.

```bqn
   "abc" ⊐ "cab"
⟨ 2 0 1 ⟩
```

An element that is not there gets the length of the list, one more than the last index.

```bqn
   "abc" ⊐ "cxb"
⟨ 2 3 1 ⟩
```

## Translating

Together with `⊏`, this translates one set of values into another:

```bqn
   ("abc" ⊐ "cab") ⊏ 10‿20‿30
⟨ 30 10 20 ⟩
```
