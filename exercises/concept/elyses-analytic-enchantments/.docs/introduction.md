# Introduction

Indices start at 0.

`⊑`, called _pick_, gives one element, with the index on the left.

```bqn
   1 ⊑ "abc"
'b'
   ¯1 ⊑ "abc"
'c'
   ⊑ "abc"
'a'
```

With one argument it gives the first.

## Several elements

`⊏`, called _select_, takes a list of indices, and gives an array.

```bqn
   0‿2‿2 ⊏ "abc"
"acc"
```

## By condition

`/`, called _replicate_, repeats each element as many times as the number on the left says.
With booleans it keeps the elements where the condition is true.

```bqn
   1‿0‿1‿1 / "abcd"
"acd"
   3‿1‿2 / "abc"
"aaabcc"
   {(𝕩 > 2) / 𝕩} 3‿1‿4‿1‿5
⟨ 3 4 5 ⟩
```

With one argument, `/` gives the indices of the ones.

```bqn
   / 0‿1‿0‿1
⟨ 1 3 ⟩
```
