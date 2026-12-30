# Instructions

Piper sells pies at a market, and arranges them in a new way each day.
Solve each task with a function that calls itself.

## 1. Count the pairs

For one arrangement, Piper needs only every second number: `n × (n-2) × (n-4) × …`, down to 1 or 2. For 0 and 1, the result is 1.

Write the function `Double_factorial pies`:

- `pies`: the number of pies

The result is the product.

```bqn
   Double_factorial 6
48
```

## 2. Build a pyramid

The pies are in square layers: 1 pie on top, then 4, then 9 and so on.

Write the function `Pyramid layers`:

- `layers`: the number of layers

The result is the number of pies in the whole pyramid.

```bqn
   Pyramid 3
14
```

## 3. Count the pies in the boxes

Piper brings the pies in boxes. A box is a list, and each of its elements is a number of pies or another box.

Write the function `Count_pies box`:

- `box`: the box, or a number of pies

The result is the number of pies in the box, with all the boxes in it.

```bqn
   Count_pies ⟨1, ⟨2, 3⟩⟩
6
```
