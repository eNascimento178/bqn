# About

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

## Rows of different lengths

`>` needs rows of the same length.
`↑` pads the shorter ones with spaces first:

```bqn
   > "ab"‿"c"
Error: >𝕩: Incompatible element shapes (encountered shapes ⟨2⟩ and ⟨1⟩)
   lines ← "ab"‿"c"
   > (⌈´ ≠¨ lines) ↑¨ lines
┌─
╵"ab
  c "
     ┘
```

## Positions

`↕` with a shape gives the index of every position, as a table of pairs.
`⥊` makes a list of them, so `/` can keep the positions where a condition holds.

```bqn
   ↕ 2‿3
┌─
╵ ⟨ 0 0 ⟩ ⟨ 0 1 ⟩ ⟨ 0 2 ⟩
  ⟨ 1 0 ⟩ ⟨ 1 1 ⟩ ⟨ 1 2 ⟩
                          ┘
   (⥊ t ∊ "ae") / ⥊ ↕≢ t
⟨ ⟨ 0 0 ⟩ ⟨ 1 1 ⟩ ⟩
```

A pair picks one element with `⊑`, and `⊑¨` with the table enclosed picks several:

```bqn
   1‿2 ⊑ t
'f'
   ⟨0‿0, 1‿1⟩ ⊑¨ <t
"ae"
```

## Neighbours

`»` and `«` shift the rows of a table, and with `˘` they shift the columns.
Together they show, for each square, what is next to it:

```bqn
   b ← 3‿3 ⥊ 0‿0‿0‿0‿1‿0‿0‿0‿0
   (»b) ∨ («b) ∨ (»˘b) ∨ «˘b
┌─
╵ 0 1 0
  1 0 1
  0 1 0
        ┘
```

## A row or a column against the table

Arithmetic between a table and a list pairs each row with one element of the list.
So comparing a table with the maximum of each row marks the largest element of each row:

```bqn
   m ← 3‿3 ⥊ 9‿8‿7‿5‿3‿2‿6‿6‿7
   m = ⌈´˘ m
┌─
╵ 1 0 0
  1 0 0
  0 0 1
        ┘
```

For the columns, `⎉1` pairs each row with the whole list:

```bqn
   m =⎉1 ⌊˝ m
┌─
╵ 0 0 0
  1 1 1
  0 0 0
        ┘
```
