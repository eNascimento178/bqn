# About

`∊` tells, for each element on its left, whether it is in the list on its right.

```bqn
   "hello" ∊ "aeiou"
⟨ 0 1 0 0 1 ⟩
```

`⊐` gives the index of each element on its **right** in the list on its left.

```bqn
   "abc" ⊐ "cab"
⟨ 2 0 1 ⟩
```

An element that is not there gets the length of the list, one more than the last index.

```bqn
   "abc" ⊐ "cxb"
⟨ 2 3 1 ⟩
```

## Translating

Together with `⊏`, this translates one set of values into another:

```bqn
   ("abc" ⊐ "cab") ⊏ 10‿20‿30
⟨ 30 10 20 ⟩
```

## One element

`⊐` looks for the elements of its right argument, so to look for a single value enclose it or put it in a list.
The result is an array, and `⊑` takes the number out.

```bqn
   ⊑ "abc" ⊐ 'b'
1
   ⊑ "one"‿"two" ⊐ <"two"
1
```

## Duplicates

`⍷` removes duplicates, `∊` with one argument marks the first appearance of each value, and `⊐` with one argument numbers the values in order of appearance.

```bqn
   ⍷ "mississippi"
"misp"
   ∊ "mississippi"
⟨ 1 1 1 0 0 0 0 0 1 0 0 ⟩
   ⊐ "mississippi"
⟨ 0 1 2 2 1 2 2 1 3 3 1 ⟩
```

## Finding a part

`⍷` with two arguments marks where the left list starts inside the right one.

```bqn
   "ss" ⍷ "mississippi"
⟨ 0 0 1 0 0 1 0 0 0 0 ⟩
```
