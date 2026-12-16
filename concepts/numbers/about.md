# About

All numbers in BQN are of one type: double-precision floating point.
Whole numbers are exact up to 2⋆53.

```bqn
   3 + 0.5
3.5
   ¯2 × 1.5e3
¯3000
   2 ⋆ 10
1024
   √ 16
4
   3 √ 27
3
```

`⋆` is power and `√` is root.
With one argument, `⋆` raises e to a power and `√` is the square root.

## Rounding and remainder

`⌊` rounds down and `⌈` rounds up.
With two arguments they are the minimum and the maximum.

```bqn
   ⌊ 3.7
3
   ⌈ 3.2
4
   3 ⌊ 5
3
   3 ⌈ 5
5
```

`|` is the remainder, with the divisor on the **left**.
With one argument it is the absolute value.

```bqn
   3 | 17
2
   | ¯8
8
```

## Arithmetic on arrays

Arithmetic functions apply to every element.

```bqn
   1‿2‿3 + 10
⟨ 11 12 13 ⟩
   1‿2‿3 × 4‿5‿6
⟨ 4 10 18 ⟩
   10 | 123‿45‿6
⟨ 3 5 6 ⟩
```

## Whole division

There is no primitive for it: divide, then round down.

```bqn
   ⌊ 17 ÷ 5
3
   17 (⌊÷) 5
3
```

## The sign of a remainder

The result of `|` has the sign of the divisor, so with a positive divisor it is never negative.

```bqn
   5 | ¯3
2
```

## Digits

A useful trick to split a number into digits is to format it as characters and subtract the character `'0'`:

```bqn
   (•Fmt 407) - '0'
⟨ 4 0 7 ⟩
```

## Infinity

`∞` is a number, and so is `¯∞`.
The maximum of an empty list is `¯∞`, because any number is larger than that.

```bqn
   ⌈´ ⟨⟩
¯∞
   1 ÷ 0
∞
```
