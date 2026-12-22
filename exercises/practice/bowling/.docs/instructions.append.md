# Instructions append

## Arguments and result

BQN values can't change, so there is no game object.
The game is the list of the rolls so far.

`Roll` takes the rolls so far as `𝕨` and the number of pins knocked down as `𝕩`.
It returns the rolls with the new one at the end.

`Score` takes the list of the rolls of a whole game, `𝕩`, and returns its score.

## Errors

`Roll` must fail when the roll is not possible: a negative number, more pins than are standing, or a roll after the end of the game.

`Score` must fail when the game is not finished.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"Negative roll is invalid"`
- `"Pin count exceeds pins on the lane"`
- `"Score cannot be taken until the end of the game"`
- `"Cannot roll after game is over"`
