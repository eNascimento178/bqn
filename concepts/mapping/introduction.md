# Introduction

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
