# Instructions

In your laboratory, the number of bacteria in a dish doubles every hour.
The dish is full when there are more bacteria than a limit.

## 1. Fill the dish

Write the function `limit First_above bacteria`:

- `limit`: the limit
- `bacteria`: the number of bacteria now

The result is the first number of bacteria that is above the limit.

```bqn
   100 First_above 5
160
```

## 2. Count the hours

Write the function `limit Hours_to_fill bacteria`:

- `limit`: the limit
- `bacteria`: the number of bacteria now

The result is the number of hours until there are more bacteria than the limit.

```bqn
   100 Hours_to_fill 5
5
```

## 3. Write a log

Write the function `limit Growth_log bacteria`:

- `limit`: the limit
- `bacteria`: the number of bacteria now

The result is a list with the number of bacteria at the start and after each hour, until the dish is full.

```bqn
   100 Growth_log 5
⟨ 5 10 20 40 80 160 ⟩
```
