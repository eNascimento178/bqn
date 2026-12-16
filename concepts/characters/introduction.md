# Introduction

A character is written between single quotes, and a string between double quotes.
A string is a list of characters.

```bqn
   'a'
'a'
   "hello"
"hello"
   ≠ "hello"
5
   ⌽ "hello"
"olleh"
   "hello" ∾ " " ∾ "world"
"hello world"
```

`"a"` is a list with one element, and `'a'` is the element itself.
To put a double quote inside a string, write it twice.

## Comparing

```bqn
   "hello" = 'l'
⟨ 0 0 1 1 0 ⟩
   "hello" ≡ "hello"
1
```

## Character arithmetic

Characters are in the order of their Unicode code points.
A number added to a character moves it, and subtracting two characters gives the distance between them.

```bqn
   'a' + 2
'c'
   'd' - 'a'
3
   'a' + ↕ 26
"abcdefghijklmnopqrstuvwxyz"
   "2026" - '0'
⟨ 2 0 2 6 ⟩
```
