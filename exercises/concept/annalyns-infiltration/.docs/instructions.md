# Instructions

In a video game, Annalyn wants to free her best friend from a camp in the forest.
Two kidnappers guard it: a knight and an archer.
The game shows only the actions that are possible.
Someone who is awake is `1`, and someone who sleeps is `0`.

## 1. Check if a fast attack is possible

The knight needs time to put on the armor, so a fast attack works while the knight sleeps.

Write the function `Can_fast_attack knight`:

- `knight`: whether the knight is awake

The result says whether a fast attack is possible (`1` or `0`).

```bqn
   Can_fast_attack 1
0
```

## 2. Check if spying is useful

There is something to hear if at least one of the kidnappers is awake.

Write the function `knight Can_spy archer`:

- `knight`: whether the knight is awake
- `archer`: whether the archer is awake

The result says whether spying is useful (`1` or `0`).

```bqn
   0 Can_spy 0
0
```

## 3. Check if Annalyn can signal the prisoner

The prisoner has to be awake to hear the signal, and the archer has to sleep, because archers know the signals too.

Write the function `archer Can_signal_prisoner prisoner`:

- `archer`: whether the archer is awake
- `prisoner`: whether the prisoner is awake

The result says whether the signal is possible (`1` or `0`).

```bqn
   0 Can_signal_prisoner 1
1
```

## 4. Count the guards that are awake

On the next level, the camp has many guards.

Write the function `Count_awake guards`:

- `guards`: a list that says for each guard whether they are awake

The result is the number of guards that are awake.

```bqn
   Count_awake 1‿0‿0‿1
2
```

## 5. Check if the way is free

Annalyn can walk through the camp when every guard sleeps.

Write the function `Way_is_free guards`:

- `guards`: a list that says for each guard whether they are awake

The result says whether every guard sleeps (`1` or `0`).

```bqn
   Way_is_free 0‿1‿0
0
```
