# Instructions

Your little sister has to learn new words and numbers at school, and you help her with a small program.

## 1. Count the letters

Write the function `Word_lengths words`:

- `words`: a list of words

The result is the length of each word.

```bqn
   Word_lengths "cat"‿"horse"‿"zebra"
⟨ 3 5 5 ⟩
```

## 2. Write words backwards

Write the function `Mirror_words words`:

- `words`: a list of words

The result is each word with its letters in the opposite order.

```bqn
   Mirror_words "cat"‿"horse"
⟨ "tac" "esroh" ⟩
```

## 3. Add a prefix

With the prefix "un", "happy" becomes "unhappy".

Write the function `prefix Add_prefix words`:

- `prefix`: the prefix
- `words`: a list of words

The result is the words with the prefix.

```bqn
   "un" Add_prefix "happy"‿"fair"
⟨ "unhappy" "unfair" ⟩
```

## 4. Put words together

Two words can make a new one, such as "sun" and "flower".

Write the function `starts Join_words ends`:

- `starts`: a list of words
- `ends`: a list of words, with the same length

The result is each word of the first list with the one at the same place in the second.

```bqn
   "sun"‿"rain" Join_words "flower"‿"bow"
⟨ "sunflower" "rainbow" ⟩
```

## 5. Make a times table

Write the function `Times_table size`:

- `size`: the largest number in the table

The result is a table with the products of the numbers from 1 to `size`.

```bqn
   Times_table 3
┌─
╵ 1 2 3
  2 4 6
  3 6 9
        ┘
```
