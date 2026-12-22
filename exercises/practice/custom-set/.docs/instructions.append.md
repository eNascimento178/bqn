# Instructions append

## Arguments and result

A set is a list of numbers with no duplicates, in any order.

- `Empty` takes a set, `𝕩`, and returns `1` or `0`.
- `Contains` and `Add` take a set as `𝕨` and an element as `𝕩`.
- The other functions take two sets as `𝕨` and `𝕩`.

`Subset` tells whether `𝕨` is a subset of `𝕩`, and `Difference` returns the elements of `𝕨` that are not in `𝕩`.
The functions that return a set may return its elements in any order: the tests sort them.

BQN already has most of these as primitives, such as `∊` and `⍷`.
Try writing each one with as few of them as you can, or with none.
