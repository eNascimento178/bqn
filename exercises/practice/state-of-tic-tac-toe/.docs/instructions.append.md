# Instructions append

## Arguments and result

`Gamestate` takes the board, `𝕩`, as a list of three strings of three characters: `X`, `O` or a space.
It returns `"win"`, `"draw"` or `"ongoing"`.

## Errors

`Gamestate` must fail when the board is not possible.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"Wrong turn order: X went twice"`
- `"Wrong turn order: O started"`
- `"Impossible board: game should have ended after the game was won"`
