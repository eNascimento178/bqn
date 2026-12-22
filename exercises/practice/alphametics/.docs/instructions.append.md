# Instructions append

## Arguments and result

BQN has no maps, so `Solve` returns a list of `letter‿digit` pairs, sorted by letter, such as `⟨⟨"B", 9⟩, ⟨"I", 1⟩, ⟨"L", 0⟩⟩`.
Each letter is a string of one character.
It takes the puzzle, `𝕩`, as a string.
When the puzzle has no solution, the result is `⟨⟩`.

The first letter of a word is never zero.
