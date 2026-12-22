# Introduction

With one argument, `∧` sorts up and `∨` sorts down.
They sort numbers, characters, and also lists such as strings.

```bqn
   ∧ 3‿1‿2
⟨ 1 2 3 ⟩
   ∨ "banana"
"nnbaaa"
   ∧ "pear"‿"apple"‿"fig"
⟨ "apple" "fig" "pear" ⟩
```

## How lists are ordered

Lists are compared like words in a dictionary: element by element, and a shorter list comes first when it is the start of a longer one.
Numbers come before characters.

```bqn
   ∧ ⟨2‿1, 1‿5, 1‿2‿0, 1‿2⟩
⟨ ⟨ 1 2 ⟩ ⟨ 1 2 0 ⟩ ⟨ 1 5 ⟩ ⟨ 2 1 ⟩ ⟩
   ∧ 'b'‿2‿'a'‿1
⟨ 1 2 'a' 'b' ⟩
```

So a list of pairs is sorted by the first element, and then by the second:

```bqn
   ∧ ⟨"bob"‿2, "ann"‿5, "bob"‿1⟩
⟨ ⟨ "ann" 5 ⟩ ⟨ "bob" 1 ⟩ ⟨ "bob" 2 ⟩ ⟩
```

## Grade

`⍋`, called _grade up_, gives the indices that would sort a list, and `⍒` is _grade down_.
Selecting with them sorts the list.

```bqn
   ⍋ 30‿10‿20
⟨ 1 2 0 ⟩
   (⍋ 30‿10‿20) ⊏ 30‿10‿20
⟨ 10 20 30 ⟩
   ⍒ 30‿10‿20
⟨ 0 2 1 ⟩
```
