# Instructions

Your friend Chandler is going to visit places all over the world, and needs a program to calculate with other currencies.

## 1. Exchange money

The rate says how much one unit of the other currency costs.

Write the function `budget Exchange_money rate`:

- `budget`: the money that Chandler wants to exchange
- `rate`: the price of one unit of the other currency

The result is the money in the other currency.

```bqn
   100 Exchange_money 8
12.5
```

## 2. Count the bills

The booth only gives bills of one value, so you get a whole number of them.

Write the function `amount Number_of_bills bill`:

- `amount`: the money
- `bill`: the value of one bill

The result is the number of whole bills that fit into the amount.

```bqn
   127 Number_of_bills 20
6
```

## 3. Calculate the leftover

What does the booth keep, because it is less than one bill?

Write the function `amount Leftover bill`:

- `amount`: the money
- `bill`: the value of one bill

The result is the money that is less than one bill.

```bqn
   127 Leftover 20
7
```

## 4. Write the price tags

A shop shows its prices in another currency too, without decimals. It always rounds up.

Write the function `rate Price_tags prices`:

- `rate`: what one unit of money is worth in the other currency
- `prices`: a list of prices

The result is the new price of each thing.

```bqn
   1.5 Price_tags 4‿2‿3
⟨ 6 3 5 ⟩
```
