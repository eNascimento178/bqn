# About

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

## Catching an error

`F⎊G` calls `F`, and calls `G` with the same arguments if `F` fails.

```bqn
   Safe ← Root ⎊ {𝕊 ·: "no root"}
   Safe 16
4
   Safe ¯16
"no root"
```

The right operand can also be a value:

```bqn
   Root⎊0 ¯16
0
```

`0∘F⎊1` gives `0` if the call works and `1` if it fails.

```bqn
   0∘Root⎊1 ¯16
1
   0∘Root⎊1 16
0
```

## The message

`•CurrentError` gives the message of the error being handled.

```bqn
   Root⎊{𝕊 ·: •CurrentError @} ¯16
"positive numbers only"
```

This is how the tests of this track check an error: they catch it with `⎊` and compare `•CurrentError` with the message that the instructions give.
So when an exercise names a message, raise the error yourself with `!`, even where a primitive would fail anyway: its message is not the one the tests expect.
