# Instructions

You are going to cook a lasagna from your favorite cookbook, and you write a small program to help you with the times.

## 1. Store the expected baking time

The cookbook says that the lasagna has to be in the oven for 40 minutes.

Give the name `expected_bake_time` to the number of minutes.

```bqn
   expected_bake_time
40
```

## 2. Calculate the time that is left

The lasagna is already in the oven. How many minutes does it still need?

Write the function `Remaining_time elapsed`:

- `elapsed`: the minutes that the lasagna has been in the oven

The result is the number of minutes that are left.

```bqn
   Remaining_time 30
10
```

## 3. Calculate the preparation time

Each layer takes 2 minutes to prepare.

Write the function `Preparation_time layers`:

- `layers`: the number of layers

The result is the number of minutes.

```bqn
   Preparation_time 3
6
```

## 4. Calculate the total working time

You want to know how long you have been cooking: the preparation, and the time in the oven until now.

Write the function `layers Total_time elapsed`:

- `layers`: the number of layers
- `elapsed`: the minutes that the lasagna has been in the oven

The result is the number of minutes.

```bqn
   3 Total_time 20
26
```
