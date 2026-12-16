# About

Arithmetic already applies to every element.
For other functions, use the modifier `¨`, called _each_.
It is written after the function.

```bqn
   ≠ ⟨"one", "three", "seven"⟩
3
   ≠¨ ⟨"one", "three", "seven"⟩
⟨ 3 5 5 ⟩
   ⌽¨ ⟨"abc", "de"⟩
⟨ "cba" "ed" ⟩
```

It also works with a block:

```bqn
   {𝕩 ∾ "!"}¨ ⟨"hey", "you"⟩
⟨ "hey!" "you!" ⟩
```

## Two lists

With two arguments, `¨` takes the elements in pairs.

```bqn
   "ab"‿"cd" ∾¨ "x"‿"yz"
⟨ "abx" "cdyz" ⟩
```

## All combinations

`⌜`, called _table_, applies the function to every combination of an element from the left and one from the right.

```bqn
   1‿2‿3 ×⌜ 1‿2‿3‿4
┌─
╵ 1 2 3  4
  2 4 6  8
  3 6 9 12
           ┘
   "abc" =⌜ "cab"
┌─
╵ 0 1 0
  0 0 1
  1 0 0
        ┘
```

## The same argument each time

To pass a whole value to every call, enclose it with `<`.
The enclosed value counts as a single element.

```bqn
   (<"un") ∾¨ "do"‿"tie"
⟨ "undo" "untie" ⟩
   "un"⊸∾¨ "do"‿"tie"
⟨ "undo" "untie" ⟩
```

The second form _binds_ the left argument with `⊸`.
`F⟜value` binds the right one.

```bqn
   ÷⟜2 10‿20
⟨ 5 10 ⟩
```

## Both arguments first

`○` applies one function to both arguments, and then combines the results.

```bqn
   "abc" =○≠ "xyz"
1
```

`˜` swaps the arguments, or with one argument uses it on both sides.

```bqn
   2 -˜ 10
8
   ×˜ 5
25
```
