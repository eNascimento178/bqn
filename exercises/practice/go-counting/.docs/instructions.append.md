# Instructions append

## Arguments and result

The board is a list of strings, one for each row, with `B` for black, `W` for white and a space for an empty intersection.
A point is `x‿y`, where `x` is the column and `y` the row, both from 0.
A list of points must be sorted, as `∧` sorts it.

`Territory` takes a point as `𝕨` and the board as `𝕩`.
It returns the owner of the territory, `"BLACK"`, `"WHITE"` or `"NONE"`, and the list of its points: for example `⟨"BLACK", ⟨0‿0, 0‿1, 1‿0⟩⟩`.

`Territories` takes the board, `𝕩`, and returns three lists of points: the territories of black, of white and of no one.

## Errors

`Territory` must fail when the point is not on the board.

The tests check the message of the error: raise it with `!` and the message `"Invalid coordinate"`.
