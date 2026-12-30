# Introduction

Values do not change in BQN, but `⌾`, called _under_, makes a new array with one part changed.
`F⌾G 𝕩` applies `G` to take a part of `𝕩`, applies `F` to that part, and puts the result back where it came from.

```bqn
   10⊸+⌾⊑ 1‿2‿3
⟨ 11 2 3 ⟩
   ⌽⌾(2⊸↑) "abcde"
"bacde"
   1⊸↓⌾(1⊸⊑) ⟨"one", "two", "three"⟩
⟨ "one" "wo" "three" ⟩
```

## The parts that match a condition

`⊸/` with a list of booleans takes the elements where it is 1.
Under it, only those elements change:

```bqn
   word ← "Hello World"
   upper ← (word ≥ 'A') ∧ word ≤ 'Z'
   32⊸+⌾(upper⊸/) word
"hello world"
```

The function gets all of them as one list, so it can also move them around:

```bqn
   ⌽⌾((word ≠ ' ')⊸/) word
"dlroW olleH"
```

## Replacing with a constant

`¨` with a constant as its function gives that constant for every element:

```bqn
   '_'¨⌾((¬"hangman" ∊ "an")⊸/) "hangman"
"_an__an"
   0¨⌾(2‿4⊸⊏) ↕6
⟨ 0 1 0 3 0 5 ⟩
```
