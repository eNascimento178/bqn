# Instructions append

## Arguments and result

BQN values can't change, so there is no game object: `Guess` gets all the guesses at once.
It takes the word as `𝕨` and the guessed letters, in order, as a string `𝕩`.

It returns a list of three values: the state, `"Ongoing"`, `"Win"` or `"Lose"`; the word with `_` for each letter not guessed yet; and the number of failures still allowed.
For example, `⟨"Ongoing", "_oot", 8⟩`.

## Errors

`Guess` must fail when a letter is guessed after the game is won or lost.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"cannot guess after the game is lost"`
- `"cannot guess after the game is won"`
