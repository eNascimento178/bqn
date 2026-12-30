# Introduction

Many exercises take text apart into words or lines, and put new text together.
`∾` joins a list of strings into one, and a separator can be put before each string and then dropped from the start:

```bqn
   words ← "one"‿"two"‿"three"
   ∾ words
"onetwothree"
   1 ↓ ∾ ' '⊸∾¨ words
"one two three"
   2 ↓ ∾ ", "⊸∾¨ words
"one, two, three"
```

## Splitting into words

The words of a string are the runs of characters that are not separators.
Group numbers them, and leaves out the separators:

```bqn
   Split ← {s ← 𝕨 ≠ 𝕩 ⋄ (¯1 + s × +`s > »s) ⊔ 𝕩}
   ' ' Split "the  quick fox"
⟨ "the" "quick" "fox" ⟩
```

`s > »s` marks the first letter of each word, so two spaces in a row don't make an empty word.
With the newline character `@+10` as the separator, the same function splits a text into lines.

```bqn
   (@+10) Split "ab" ∾ (@+10) ∾ "cd"
⟨ "ab" "cd" ⟩
```

## Filling in a template

Put the parts in a list and join them:

```bqn
   name ← "Ann"
   ∾ ⟨"Hello, ", name, "!"⟩
"Hello, Ann!"
   {∾ ⟨"I like ", 𝕩, "."⟩}¨ "tea"‿"jam"
⟨ "I like tea." "I like jam." ⟩
```

A part that is only sometimes there can be replicated with a boolean:

```bqn
   {∾ ⟨•Fmt 𝕩, " bottle", (𝕩 ≠ 1) / "s"⟩}¨ 1‿2
⟨ "1 bottle" "2 bottles" ⟩
```
