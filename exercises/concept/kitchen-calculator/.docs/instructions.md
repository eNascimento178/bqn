# Instructions

You are writing a small calculator for your kitchen. All its amounts are in milliliters.
Each function can be a train, with no braces and no `𝕩`. Try to write all of them this way.

## 1. Compare the ingredients

Write the function `Spread amounts`:

- `amounts`: the milliliters of each ingredient

The result is the difference between the largest amount and the smallest.

```bqn
   Spread 5‿4‿7
3
```

## 2. Choose a jug

The markings on a jug are whole numbers, so the total has to be rounded up.

Write the function `Jug_size amounts`:

- `amounts`: the milliliters of each ingredient

The result is the total of the amounts, rounded up.

```bqn
   Jug_size 5‿7.5
13
```

## 3. Find the inexact amounts

The jug is not exact enough for amounts that are not whole.

Write the function `Not_whole amounts`:

- `amounts`: the milliliters of each ingredient

The result is for each amount, whether it is not a whole number (`1` or `0`).

```bqn
   Not_whole 5‿7.5‿10
⟨ 0 1 0 ⟩
```

## 4. Find the share of each ingredient

Write the function `Shares amounts`:

- `amounts`: the milliliters of each ingredient

The result is for each ingredient, its part of the total, as a number between 0 and 1.

```bqn
   Shares 50‿150
⟨ 0.25 0.75 ⟩
```
