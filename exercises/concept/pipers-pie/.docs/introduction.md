# Introduction

A function can call itself: inside a block, `𝕊` is the block.
Each recursion needs a case that stops it, usually the first body, chosen with `?` or with a header.

```bqn
   Length ← {0 = ≠𝕩 ? 0 ; 1 + 𝕊 1↓𝕩}
   Length "abc"
3
```

## Case headers

A header with a constant, or with `⟨⟩`, applies only to that value, and it is often the end of the recursion.

```bqn
   Gcd ← {𝕨 𝕊 0: 𝕨 ; 𝕩 𝕊 𝕩|𝕨}
   12 Gcd 18
6
   Sum ← {𝕊 ⟨⟩: 0 ; (⊑𝕩) + 𝕊 1↓𝕩}
   Sum 1‿2‿3
6
```

## Calling by name

`𝕊` is always the innermost block.
To call the outer function from a block inside it, such as one given to `¨`, use its name.

```bqn
   Flatten ← {1 = •Type 𝕩 ? ⋈𝕩 ; ∾ ⟨⟨⟩⟩ ∾ Flatten¨ 𝕩}
   Flatten ⟨1, ⟨2, ⟨3⟩⟩, 4⟩
⟨ 1 2 3 4 ⟩
```

`•Type` is 0 for an array and 1 for a number.
The `⟨⟨⟩⟩` makes sure that `∾` has a list to join even when `𝕩` is empty.
