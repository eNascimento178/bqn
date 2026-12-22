# About

A _modifier_ takes functions, its _operands_, and makes a new function.
`¨`, `´` and `˘` are 1-modifiers: they take one operand, on their left.
2-modifiers take one on each side, and several of them combine two functions.

```bqn
   ⌊∘√ 10
3
   3 +○| ¯4
7
   2⊸× 5
10
   -⟜1 5
4
```

`F∘G` applies `G` and then `F`.
`F○G` applies `G` to each argument and then `F` to the results.
`⊸` and `⟜` with a value bind one argument of a function.

## Comparing with ○

`○` compares two values by something computed from each of them:

```bqn
   "abc" =○≠ "xyz"
1
   "listen" ≡○∧ "silent"
1
```

## Swap and self

`˜` swaps the arguments, and with one argument it uses it on both sides.

```bqn
   2 -˜ 10
8
   ×˜ 5
25
```

## Writing a 1-modifier

A block that mentions `𝔽` is a 1-modifier, and `𝔽` is its operand.
Its name starts with `_`, which gives it the role of a 1-modifier.

```bqn
   _twice ← {𝔽 𝔽 𝕩}
   1⊸+ _twice 5
7
   _keep ← {(𝔽¨ 𝕩) / 𝕩}
   2⊸| _keep 1‿2‿3‿4‿5
⟨ 1 3 5 ⟩
```

A header names the operand and the arguments.
`_𝕣` stands for the modifier itself, and the operand's name starts with a capital letter because it is a function.

```bqn
   _discard ← {F _𝕣 list: (¬F¨ list) / list}
   2⊸| _discard 1‿2‿3‿4‿5
⟨ 2 4 ⟩
```

## Two arguments

The function that a modifier makes can take two arguments too.
This fold goes from the left, unlike `´`:

```bqn
   _foldl ← {𝕨 𝔽˜´ ⌽𝕩}
   0 -_foldl 1‿2‿3
¯6
   0 -´ 1‿2‿3
2
```

## Writing a 2-modifier

A block that mentions `𝔾` is a 2-modifier, and its name starts and ends with `_`.

```bqn
   _or_ ← {(𝔽 𝕩) ∨ 𝔾 𝕩}
   0⊸> _or_ (10⊸<) ¯1‿5‿11
⟨ 1 0 1 ⟩
```
