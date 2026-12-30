# Hints

## General

- The introduction of this exercise shows everything that you need, with examples.
- Try your ideas in the [online REPL](https://mlochbaum.github.io/BQN/try.html) first, with the examples of the instructions.

## 1. Count the letters

- `≠` gives the length of one list, and `¨` applies it to each word.

## 2. Write words backwards

- This is like the first task, with another function.

## 3. Add a prefix

- Use a block with `¨`. Inside it, `𝕩` is one word, and the name `prefix` of the header still works.

## 4. Put words together

- With two arguments, `¨` takes the elements in pairs.

## 5. Make a times table

- Make the list of the numbers first. `⌜` combines each of its elements with each of the others.
