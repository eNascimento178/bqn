# About

BQN has no primitive that splits a number into digits, but whole division and remainder do it for any base.
Dividing by a power of the base and taking the remainder gives one digit for each power:

```bqn
   10 | ⌊ 1234 ÷ 10 ⋆ 3‿2‿1‿0
⟨ 1 2 3 4 ⟩
   2 | ⌊ 13 ÷ 2 ⋆ ↕4
⟨ 1 0 1 1 ⟩
```

The second result starts with the lowest bit, because `↕4` starts with the power 0.

## As many digits as needed

When the number of digits isn't known, a recursion divides until the number is smaller than the base:

```bqn
   Digits ← {𝕩 < 𝕨 ? ⋈𝕩 ; (𝕨 𝕊 ⌊𝕩÷𝕨) ∾ 𝕨|𝕩}
   2 Digits 13
⟨ 1 1 0 1 ⟩
   16 Digits 255
⟨ 15 15 ⟩
   10 Digits 0
⟨ 0 ⟩
```

## Back to a number

Each digit is multiplied by its power of the base:

```bqn
   +´ 1‿1‿0‿1 × 2 ⋆ ⌽↕4
13
```

A fold does the same without the powers: it multiplies what it has so far by the base and adds the next digit.
`´` starts from the right, so the digits are reversed first.

```bqn
   0 {𝕨 + 10 × 𝕩}´ ⌽ 1‿2‿3
123
```

## Bits as booleans

The bits of a number are 1 and 0, so they can count or select things.

```bqn
   +´ 2 | ⌊ 13 ÷ 2 ⋆ ↕8
3
   (2 | ⌊ 13 ÷ 2 ⋆ ↕4) / "abcd"
"acd"
```

## Every subset

The numbers from 0 to `2⋆n` minus 1 have all the combinations of `n` bits.
A table of their bits has one row for each subset:

```bqn
   2 | ⌊ (↕4) ÷⌜ 2 ⋆ ↕2
┌─
╵ 0 0
  1 0
  0 1
  1 1
      ┘
   {𝕩 / "xy"}¨ <˘ 2 | ⌊ (↕4) ÷⌜ 2 ⋆ ↕2
⟨ ⟨⟩ "x" "y" "xy" ⟩
```

## Groups of digits

A larger base gives groups of digits: base 1000 splits a number into thousands.

```bqn
   1000 | ⌊ 1234567 ÷ 1e6‿1e3‿1
⟨ 1 234 567 ⟩
```

## Large numbers

Numbers are doubles, so whole numbers are exact only up to `2⋆53`.
Above that, the last digits are lost:

```bqn
   (2⋆53) = 1 + 2⋆53
1
```
