# Instructions

You are writing a program for drawings.
The positions on the screen are numbers, with 0 in the middle, and small functions move them.
You need tools that work with any of these functions, so most of them are 1-modifiers.

## 1. Compare two positions

Two positions can be on different sides, but equally far from the middle.

Write the function `first Same_distance second`:

- `first`: a position
- `second`: a position

The result says whether both are equally far from 0 (`1` or `0`).

```bqn
   4 Same_distance ¯4
1
```

## 2. Move three times

Write the 1-modifier `F _thrice position`:

- `F`: a function that moves a position
- `position`: the position

The result is the position after the function was applied three times.

```bqn
   2⊸× _thrice 5
40
```

## 3. Measure a move

Write the 1-modifier `F _shift position`:

- `F`: a function that moves a position
- `position`: the position

The result is how much larger the new position is than the old one.

```bqn
   2⊸× _shift 5
5
```

## 4. Choose the points that stay

Write the 1-modifier `F _staying positions`:

- `F`: a function that moves a position
- `positions`: a list of positions

The result is the positions that the function doesn't change.

```bqn
   | _staying ¯2‿3‿0
⟨ 3 0 ⟩
```
