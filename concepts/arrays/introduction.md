# Introduction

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
