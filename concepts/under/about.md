# About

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

## Working from the end

`F⌾⌽` reverses, applies `F`, and reverses back.
A scan under `⌽` goes from the right:

```bqn
   +`⌾⌽ 1‿2‿3‿4
⟨ 10 9 7 4 ⟩
```

This removes the spaces at the end of a string, and keeps those inside it:

```bqn
   text ← "Hi there  "
   (∨`⌾⌽ text ≠ ' ') / text
"Hi there"
```

## Undoing arithmetic

When `G` does arithmetic, under applies `F` and then undoes `G`.
Here the letters become numbers from 0 to 25, are shifted, and become letters again:

```bqn
   (26|3+⊢)⌾(-⟜'a') "xyzabc"
"abcdef"
```

## Changing an element of a nested list

The part can be a whole element, such as one string in a list of strings:

```bqn
   "and "⊸∾⌾(¯1⊸⊑) "eggs"‿"ham"‿"jam"
⟨ "eggs" "ham" "and jam" ⟩
```

## What cannot be put back

The part must keep its shape, because it goes back into the same place.
BQN gives an error when it can't put a result back:

```bqn
   1⊸↓⌾(2⊸↑) "abcd"
Error: 𝔽⌾(n⊸↑)𝕩: 𝔽 must return an array with the same shape as its input (2 ≡ n, ⟨1⟩ ≡ shape of result of 𝔽)
   1⊸+⌾(+´) 1‿2‿3
Error: ⁼: Inverse not found
```
