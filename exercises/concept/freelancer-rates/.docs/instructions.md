# Instructions

A freelancer works for an hourly rate, and needs functions to calculate the price of a project.
A day has 8 billable hours, and a month has 22 billable days.

## 1. Calculate the price of a day

Write the function `Daily_rate hourly`:

- `hourly`: the price of an hour

The result is the price of a day.

```bqn
   Daily_rate 60
480
```

## 2. Apply a discount

Write the function `percent With_discount price`:

- `percent`: the discount, in percent
- `price`: the price

The result is the price after the discount.

```bqn
   10 With_discount 200
180
```

## 3. Calculate the price of a month

For a whole month, there is a discount.

Write the function `percent Monthly_rate hourly`:

- `percent`: the discount, in percent
- `hourly`: the price of an hour

The result is the price of a month after the discount.

```bqn
   0 Monthly_rate 10
1760
```

## 4. Give a price range

The freelancer never knows exactly how long a project takes.

Write the function `hourly Price_range shortest‿longest`:

- `hourly`: the price of an hour
- `shortest‿longest`: a list with two numbers of days

The result is a list with two prices: for the shortest time, and for the longest.

```bqn
   10 Price_range 4‿6
⟨ 320 480 ⟩
```
