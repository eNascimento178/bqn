# Instructions

You own some ice cream stands, and you have a table of the ice creams that they sell.
Each row is a stand, and each column is a day.

## 1. Count the stands

Write the function `Stand_count sales`:

- `sales`: the table

The result is the number of rows.

```bqn
   Stand_count 2‿3 ⥊ 3‿5‿2‿4‿1‿6
2
```

## 2. Add up each stand

Write the function `Stand_totals sales`:

- `sales`: the table

The result is the total of each row.

```bqn
   Stand_totals 2‿3 ⥊ 3‿5‿2‿4‿1‿6
⟨ 10 11 ⟩
```

## 3. Find the best day of each stand

Write the function `Best_sales sales`:

- `sales`: the table

The result is the largest number of each row.

```bqn
   Best_sales 2‿3 ⥊ 3‿5‿2‿4‿1‿6
⟨ 5 6 ⟩
```

## 4. Add up each day

Write the function `Day_totals sales`:

- `sales`: the table

The result is the total of each column.

```bqn
   Day_totals 2‿3 ⥊ 3‿5‿2‿4‿1‿6
⟨ 7 6 8 ⟩
```
