# Hints

## General

- The introduction of this exercise shows everything that you need, with examples.
- Try your ideas in the [online REPL](https://mlochbaum.github.io/BQN/try.html) first, with the examples of the instructions.

## 1. Raise the top card

- `⊑` takes the first element, and `𝕨⊸+` adds the left argument to it.

## 2. Turn some cards over

- Take the cards from the top with `𝕨⊸↑`, and reverse only them.

## 3. Double the low cards

- Give a name to the condition first, and use it with `⊸/`.

## 4. Hide some cards

- `0¨` gives a 0 for each element, and `𝕨⊸⊏` takes the elements.
