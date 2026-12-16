# About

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

## The null character

`@` is the character with code point 0.
Adding to it and subtracting it convert between characters and code points.

```bqn
   'A' - @
65
   @ + 65
'A'
```

A line feed is written `@+10`.
`@` is also used as an argument that does not matter, for a function that ignores it.

## Upper and lower case

BQN has no primitive for changing case.
The lowercase letters come 32 places after the uppercase ones:

```bqn
   Lower ← {𝕩 + 32 × ('A' ≤ 𝕩) ∧ 𝕩 ≤ 'Z'}
   Lower "Hello World"
"hello world"
```

## Numbers and text

`•Fmt` formats any value as text, and `•ParseFloat` reads a number.

```bqn
   •Fmt 42
"42"
   •ParseFloat "42"
42
   ∾ ⟨"I am ", •Fmt 42, " years old"⟩
"I am 42 years old"
```

`∾` with one argument joins a list of strings into one.
