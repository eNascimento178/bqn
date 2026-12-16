# About

BQN has no `if` keyword.
Instead, the body of a block can start with a condition followed by `?`.
If it gives `0`, BQN goes on to the next body, after `;`.

```bqn
   Size ← {𝕩 < 10 ? "small" ; 𝕩 < 100 ? "medium" ; "large"}
   Size 5
"small"
   Size 50
"medium"
   Size 500
"large"
```

## Choose

`◶` picks one function from a list.
Its left operand gives the index, so a condition picks the function at index 0 when it is false and 1 when it is true.
Here `2⊸|` is the function `|` with 2 as its left argument, and `÷⟜2` is `÷` with 2 as its right one.

```bqn
   Half ← 2⊸| ◶ ⟨÷⟜2, "odd"⟩
   Half 10
5
   Half 7
"odd"
```

## Repeat

`⍟` applies a function a number of times.

```bqn
   (2⊸×⍟3) 1
8
```

With a condition as the number, 0 or 1, it means "only if":

```bqn
   Positive ← -⍟(0⊸>)
   Positive ¯3
3
   Positive 3
3
```

## Case headers

A header with a constant applies only when the argument matches it.

```bqn
   Name ← {𝕊 0: "zero" ; 𝕊 1: "one" ; "many"}
   Name 1
"one"
   Name 7
"many"
```

Each body has its own names, so a name defined in one body cannot be used in the next one.

## Choosing a value

When both results are cheap to compute, pick from a list with `⊑`:

```bqn
   {(𝕩 > 0) ⊑ "no"‿"yes"} 5
"yes"
```

Both elements of the list are computed, so this cannot stop a recursion.

## Every step of a repetition

With a list of numbers, `⍟` gives the result for each of them.

```bqn
   (2⊸×⍟(↕5)) 1
⟨ 1 2 4 8 16 ⟩
```

## Conditions are numbers

A predicate must give exactly `1` or `0`.
A list of booleans is an error, so fold it first: `∧´𝕩>0 ?`.
