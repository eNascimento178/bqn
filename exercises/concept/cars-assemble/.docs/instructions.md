# Instructions

A factory makes cars on an assembly line.
Its speed goes from 0 (off) to 10. When the line is faster, there are more mistakes.

## 1. Find the success rate

| speed | cars without mistakes |
|---|---|
| 0 | 0% |
| 1 to 4 | 100% |
| 5 to 8 | 90% |
| 9 | 80% |
| 10 | 77% |

Write the function `Success_rate speed`:

- `speed`: the speed, from 0 to 10

The result is the percentage, as a number.

```bqn
   Success_rate 0
0
```

## 2. Describe the line

The display shows `off` at speed 0, `full speed` at speed 10, and `running` at any other speed.

Write the function `Line_status speed`:

- `speed`: the speed, from 0 to 10

The result is the text for the display.

```bqn
   Line_status 0
"off"
```

## 3. Limit an order

The factory never makes more than 500 cars for one order, and it can't make a negative number of cars.

Write the function `Cars_needed order`:

- `order`: the number of cars that someone orders

The result is the number of cars that the factory makes, or `¯1` if the order is negative.

```bqn
   Cars_needed 120
120
```
