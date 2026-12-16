# Introduction

`!`, called _assert_, does nothing when its right argument is `1`, and stops the program otherwise.
The left argument is the message.

```bqn
   "positive numbers only" ! 3 > 0
1
   "positive numbers only" ! ¯3 > 0
Error: positive numbers only
```

A function usually checks its argument first:

```bqn
   Root ← {"positive numbers only" ! 𝕩 ≥ 0 ⋄ √𝕩}
   Root 16
4
   Root ¯16
Error: positive numbers only
```

## Let primitives fail

Many primitives already fail when the arguments make no sense, so a check is not always needed.

```bqn
   1‿2‿3 + 1‿2
Error: Mapping: Expected equal shape prefix (⟨3⟩ ≡ ≢𝕨, ⟨2⟩ ≡ ≢𝕩)
   5 ⊑ "abc"
Error: 𝕨⊑𝕩: indexing out-of-bounds (𝕨≡5, 3≡≠𝕩)
```
