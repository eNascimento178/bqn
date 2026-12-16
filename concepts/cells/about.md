# About

The rows of a table are its _cells_.
Functions such as `≠`, `⌽` and `⊏` work on a table as a list of rows.

```bqn
   table ← 2‿3 ⥊ ↕6
   ≠ table
2
   ⌽ table
┌─
╵ 3 4 5
  0 1 2
        ┘
```

`˘`, called _cells_, applies a function to each row instead.

```bqn
   ⌽˘ table
┌─
╵ 2 1 0
  5 4 3
        ┘
   +´˘ table
⟨ 3 12 ⟩
```

## Columns

`˝` folds the rows together, which gives one result per column.
The same is done by `⍉` followed by `˘`.

```bqn
   +˝ table
⟨ 3 5 7 ⟩
   +´˘ ⍉ table
⟨ 3 5 7 ⟩
```

## Rank

`˘` is a special case of `⎉`, called _rank_, where the number of axes the function works on is given on the right.

```bqn
   (+´⎉1) table
⟨ 3 12 ⟩
```

## Windows

`↕` with a number on the left gives every window of that length, as the rows of a table.

```bqn
   3 ↕ "abcde"
┌─
╵"abc
  bcd
  cde"
      ┘
   +´˘ 2 ↕ 1‿4‿9‿16
⟨ 5 13 25 ⟩
```

With one number per axis it gives every block of a table, which is useful for grids.

```bqn
   ≢ 3‿3 ↕ 5‿5 ⥊ 0
⟨ 3 3 3 3 ⟩
```

## A grid with a border

`↑` can add a border of fills, so that every cell has neighbours on all sides.

```bqn
   grid ← 2‿2 ⥊ 1
   ¯4‿¯4 ↑ 3‿3 ↑ grid
┌─
╵ 0 0 0 0
  0 1 1 0
  0 1 1 0
  0 0 0 0
          ┘
```
