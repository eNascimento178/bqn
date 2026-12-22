# Instructions append

## Arguments and result

A position is `row‿column`, both counted from 0.

`Create` takes a position, `𝕩`, and returns it when it is on the board.
`Can_attack` takes the positions of the white queen as `𝕨` and of the black queen as `𝕩`, and returns `1` or `0`.

## Errors

`Create` must fail when the position is not on the board.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"row not positive"`
- `"row not on board"`
- `"column not positive"`
- `"column not on board"`
