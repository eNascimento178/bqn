# Instructions

You like to watch the birds in your garden, and you write down how many of them visit each day.

## 1. Count all the birds

Write the function `Total_birds days`:

- `days`: the number of birds of each day

The result is the total.

```bqn
   Total_birds 2‿5‿0‿7‿4‿1
19
```

## 2. Find the largest number of birds

Write the function `Busiest_day days`:

- `days`: the number of birds of each day

The result is the largest number of birds on one day.

```bqn
   Busiest_day 2‿5‿0‿7‿4‿1
7
```

## 3. Follow the count

Write the function `Count_until_now days`:

- `days`: the number of birds of each day

The result is for each day, the number of birds until then.

```bqn
   Count_until_now 2‿5‿0‿7‿4‿1
⟨ 2 7 7 14 18 19 ⟩
```

## 4. Continue the count of last week

You already counted some birds before this week.

Write the function `before Count_on days`:

- `before`: the number of birds until now
- `days`: the number of birds of each day

The result is the total with the birds of this week.

```bqn
   20 Count_on 2‿5‿0
27
```
