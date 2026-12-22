# Introduction

Many puzzles are about a board or a grid, and in BQN it is a table: an array with two axes.
`>`, called _merge_, makes a table from a list of lists of the same length, and `<˘` splits it into rows again.

```bqn
   t ← > "abc"‿"def"
   t
┌─
╵"abc
  def"
      ┘
   ≢ t
⟨ 2 3 ⟩
   <˘ t
⟨ "abc" "def" ⟩
```

## Reshape

`⥊` with a shape on the left makes a table from a list, and with one argument it makes a list from a table.

```bqn
   2‿3 ⥊ ↕6
┌─
╵ 0 1 2
  3 4 5
        ┘
   ⥊ t
"abcdef"
```

## Transpose

`⍉` swaps the rows and the columns, so `<˘⍉` gives the columns as lists.

```bqn
   ⍉ t
┌─
╵"ad
  be
  cf"
     ┘
   <˘ ⍉ t
⟨ "ad" "be" "cf" ⟩
```
