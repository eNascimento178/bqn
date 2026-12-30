# Instructions

The marathon is over, and you prepare the results.
The times are in minutes, and all of them are different.

## 1. Order the times

Write the function `Fastest_first times`:

- `times`: the time of each runner

The result is the times, from the fastest to the slowest.

```bqn
   Fastest_first 180‿155‿201‿163
⟨ 155 163 180 201 ⟩
```

## 2. Order the times from the end

Write the function `Slowest_first times`:

- `times`: the time of each runner

The result is the times, from the slowest to the fastest.

```bqn
   Slowest_first 180‿155‿201‿163
⟨ 201 180 163 155 ⟩
```

## 3. Find the finishing order

The runners have the numbers 0, 1, 2 and so on: their positions in the list.

Write the function `Finishing_order times`:

- `times`: the time of each runner

The result is the numbers of the runners, from the fastest to the slowest.

```bqn
   Finishing_order 180‿155‿201‿163
⟨ 1 3 0 2 ⟩
```

## 4. Order the names

Write the function `times Names_in_order names`:

- `times`: the time of each runner
- `names`: the name of each runner

The result is the names, from the fastest runner to the slowest.

```bqn
   180‿155‿163 Names_in_order "Ana"‿"Ben"‿"Eva"
⟨ "Ben" "Eva" "Ana" ⟩
```
