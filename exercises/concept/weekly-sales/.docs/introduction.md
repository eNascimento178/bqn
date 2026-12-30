# Introduction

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
