⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Guess⟩ ← •Import "hangman.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Initially 9 failures are allowed and no letters are guessed"
    Test ⇐ {𝕊 ·: ⟨"Ongoing", "____", 9⟩ assert.ShouldEqual "loot" Guess ""}
  }
  {
    description ⇐ "After 10 failures the game is over"
    Test ⇐ {𝕊 ·: ⟨"Lose", "____", 0⟩ assert.ShouldEqual "loot" Guess "abcdefghij"}
  }
  {
    description ⇐ "Losing with several correct guesses"
    Test ⇐ {𝕊 ·: ⟨"Lose", "_oot", 0⟩ assert.ShouldEqual "loot" Guess "toabcdefghij"}
  }
  {
    description ⇐ "Feeding a correct letter removes underscores"
    Test ⇐ {𝕊 ·: ⟨"Ongoing", "___t", 9⟩ assert.ShouldEqual "loot" Guess "t"}
  }
  {
    description ⇐ "Feeding a correct letter twice counts as a failure"
    Test ⇐ {𝕊 ·: ⟨"Ongoing", "___t", 8⟩ assert.ShouldEqual "loot" Guess "tt"}
  }
  {
    description ⇐ "Guessing a repeated letter reveals all instances"
    Test ⇐ {𝕊 ·: ⟨"Ongoing", "_oot", 8⟩ assert.ShouldEqual "loot" Guess "tto"}
  }
  {
    description ⇐ "Getting all the letters right makes for a win"
    Test ⇐ {𝕊 ·: ⟨"Win", "loot", 8⟩ assert.ShouldEqual "loot" Guess "ttol"}
  }
  {
    description ⇐ "Winning on the last guess is still a win"
    Test ⇐ {𝕊 ·: ⟨"Win", "loot", 0⟩ assert.ShouldEqual "loot" Guess "abcdefghitol"}
  }
  {
    description ⇐ "Guessing after a lose is error"
    Test ⇐ {𝕊 ·: "loot" Guess assert._shouldFailWith_ "cannot guess after the game is lost" "abcdefghijk"}
  }
  {
    description ⇐ "Guessing after a win is error"
    Test ⇐ {𝕊 ·: "loot" Guess assert._shouldFailWith_ "cannot guess after the game is won" "toll"}
  }
⟩
