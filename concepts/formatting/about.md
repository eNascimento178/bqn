# About

`•Fmt` gives the text that the REPL would print for a value.
For a number, that is the number as it is written in BQN, and `∾` joins it with other text:

```bqn
   •Fmt 42
"42"
   ∾ ⟨"You are number ", •Fmt 7, "."⟩
"You are number 7."
```

## Negative numbers and decimals

`•Fmt` writes BQN's own notation, with `¯` for the minus sign:

```bqn
   •Fmt ¯3.5
"¯3.5"
   •Fmt 1e21
"1e21"
```

When the result must use `-`, format the absolute value and add the sign:

```bqn
   {(𝕩<0)/"-"}⊸∾⟜(•Fmt|) ¯12
"-12"
```

## Reading numbers

`•ParseFloat` reads a number from a string, with `-` as the minus sign.
It fails when the string is not a number.

```bqn
   •ParseFloat "42"
42
   •ParseFloat "-7.5"
¯7.5
   •ParseFloat¨ "1"‿"22"‿"333"
⟨ 1 22 333 ⟩
   •ParseFloat "four"
Error: •ParseFloat 𝕩: Malformed input
```

So check the text first when it may not be a number:

```bqn
   IsNumber ← {(0 < ≠𝕩) ∧ ∧´ 𝕩 ∊ '0' + ↕10}
   IsNumber¨ "12"‿"1x"‿""
⟨ 1 0 0 ⟩
```

## Padding

`↑` takes more elements than there are by adding spaces, at the end for a positive length and at the start for a negative one.
This aligns columns:

```bqn
   6 ↑ "Team"
"Team  "
   ¯4 ↑ •Fmt 12
"  12"
   ¯2 ↑ "0" ∾ •Fmt 7
"07"
```

## Formatting other values

For a string, or a list, `•Fmt` gives what the REPL shows, quotes included:

```bqn
   •Fmt "hi"
"""hi"""
   •Fmt 1‿2‿3
"⟨ 1 2 3 ⟩"
```

`•Repr` gives BQN source code that makes the value again:

```bqn
   •Repr 1‿2‿3
"1‿2‿3"
   •Repr "hi"
"""hi"""
```
