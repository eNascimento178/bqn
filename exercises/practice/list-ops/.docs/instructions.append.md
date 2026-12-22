# Instructions append

## Arguments and result

`Append` takes two lists, `𝕨` and `𝕩`.
`Concat` takes a list of lists, `𝕩`.
`Length` and `Reverse` take a list, `𝕩`.

The functions that take a function are 1-modifiers, and the function is their operand, `𝔽`:

- `F _map list` and `F _filter list`;
- `initial F _foldl list` and `initial F _foldr list`.
  Both call the function as `accumulator F element`.

Try not to use the primitives that do the whole job, such as `⌽`, `/`, `¨`, `´` or `∾` on a list of lists.
`⊑`, `↓`, `≡` and joining one element to the front of a list are enough.
