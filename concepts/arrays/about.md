# About

A list is written with `‿` between the elements, or between `⟨` and `⟩`.

```bqn
   1‿2‿3
⟨ 1 2 3 ⟩
   ⟨1, 2, 3⟩
⟨ 1 2 3 ⟩
   ⟨5⟩
⟨ 5 ⟩
   ⟨⟩
⟨⟩
```

An element can be any value, also another list.

```bqn
   ⟨1‿2, "abc", 5⟩
⟨ ⟨ 1 2 ⟩ "abc" 5 ⟩
```

## Making lists

`↕` gives the whole numbers below its argument, and `⥊` repeats elements up to a length.

```bqn
   ↕ 5
⟨ 0 1 2 3 4 ⟩
   1 + ↕ 5
⟨ 1 2 3 4 5 ⟩
   5 ⥊ 1‿0
⟨ 1 0 1 0 1 ⟩
```

## Length

`≠` with one argument is the length.

```bqn
   ≠ 4‿5‿6
3
```

## Joining, taking and dropping

`∾` joins two lists, `↑` takes elements from the start and `↓` drops them.
A negative number counts from the end.

```bqn
   1‿2 ∾ 3‿4‿5
⟨ 1 2 3 4 5 ⟩
   2 ↑ 1‿2‿3‿4
⟨ 1 2 ⟩
   2 ↓ 1‿2‿3‿4
⟨ 3 4 ⟩
   ¯1 ↑ 1‿2‿3‿4
⟨ 4 ⟩
   ⌽ 1‿2‿3‿4
⟨ 4 3 2 1 ⟩
```

`⌽` reverses.

## Tables

An array can have more than one axis.
`⥊` with a shape on the left makes a table, and `≢` gives the shape of any array.

```bqn
   2‿3 ⥊ ↕6
┌─
╵ 0 1 2
  3 4 5
        ┘
   ≢ 2‿3 ⥊ ↕6
⟨ 2 3 ⟩
   ⍉ 2‿3 ⥊ ↕6
┌─
╵ 0 3
  1 4
  2 5
      ┘
```

`⍉` swaps the axes.

A list of lists is **not** a table: it is a list whose elements are lists.
`>` merges a list of equal-length lists into a table.

```bqn
   ≢ ⟨1‿2, 3‿4⟩
⟨ 2 ⟩
   > ⟨1‿2, 3‿4⟩
┌─
╵ 1 2
  3 4
      ┘
   ≢ > ⟨1‿2, 3‿4⟩
⟨ 2 2 ⟩
```

## Taking more than there is

`↑` fills the missing places: with `0` for numbers and with a space for characters.

```bqn
   5 ↑ 1‿2‿3
⟨ 1 2 3 0 0 ⟩
```

## Shifting

`»` moves the elements one place to the right, and `«` to the left.
The length does not change, so a fill appears at one end and an element is lost at the other.
That makes it easy to compare each element with its neighbour.

```bqn
   » 3‿4‿6‿6
⟨ 0 3 4 6 ⟩
   3‿4‿6‿6 - » 3‿4‿6‿6
⟨ 3 1 2 0 ⟩
```
