⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Roll, Score⟩ ← •Import "bowling.bqn"

suite ⇐ ⟨
  {
    description ⇐ "should be able to score a game with all zeros"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "should be able to score a game with no strikes or spares"
    Test ⇐ {𝕊 ·: 90 assert.ShouldEqual Score 3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6‿3‿6}
  }
  {
    description ⇐ "a spare followed by zeros is worth ten points"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual Score 6‿4‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "points scored in the roll after a spare are counted twice"
    Test ⇐ {𝕊 ·: 16 assert.ShouldEqual Score 6‿4‿3‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "consecutive spares each get a one roll bonus"
    Test ⇐ {𝕊 ·: 31 assert.ShouldEqual Score 5‿5‿3‿7‿4‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "a spare in the last frame gets a one roll bonus that is counted once"
    Test ⇐ {𝕊 ·: 17 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3‿7}
  }
  {
    description ⇐ "a strike earns ten points in a frame with a single roll"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual Score 10‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "points scored in the two rolls after a strike are counted twice as a bonus"
    Test ⇐ {𝕊 ·: 26 assert.ShouldEqual Score 10‿5‿3‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "consecutive strikes each get the two roll bonus"
    Test ⇐ {𝕊 ·: 81 assert.ShouldEqual Score 10‿10‿10‿5‿3‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "a strike in the last frame gets a two roll bonus that is counted once"
    Test ⇐ {𝕊 ·: 18 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿7‿1}
  }
  {
    description ⇐ "rolling a spare with the two roll bonus does not get a bonus roll"
    Test ⇐ {𝕊 ·: 20 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿7‿3}
  }
  {
    description ⇐ "strikes with the two roll bonus do not get bonus rolls"
    Test ⇐ {𝕊 ·: 30 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10‿10}
  }
  {
    description ⇐ "last two strikes followed by only last bonus with non strike points"
    Test ⇐ {𝕊 ·: 31 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10‿0‿1}
  }
  {
    description ⇐ "a strike with the one roll bonus after a spare in the last frame does not get a bonus"
    Test ⇐ {𝕊 ·: 20 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3‿10}
  }
  {
    description ⇐ "all strikes is a perfect game"
    Test ⇐ {𝕊 ·: 300 assert.ShouldEqual Score 10‿10‿10‿10‿10‿10‿10‿10‿10‿10‿10‿10}
  }
  {
    description ⇐ "rolls cannot score negative points"
    Test ⇐ {𝕊 ·: ⟨⟩ Roll assert._shouldFailWith_ "Negative roll is invalid" ¯1}
  }
  {
    description ⇐ "a roll cannot score more than 10 points"
    Test ⇐ {𝕊 ·: ⟨⟩ Roll assert._shouldFailWith_ "Pin count exceeds pins on the lane" 11}
  }
  {
    description ⇐ "two rolls in a frame cannot score more than 10 points"
    Test ⇐ {𝕊 ·: ⟨5⟩ Roll assert._shouldFailWith_ "Pin count exceeds pins on the lane" 6}
  }
  {
    description ⇐ "bonus roll after a strike in the last frame cannot score more than 10 points"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10 Roll assert._shouldFailWith_ "Pin count exceeds pins on the lane" 11}
  }
  {
    description ⇐ "two bonus rolls after a strike in the last frame cannot score more than 10 points"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿5 Roll assert._shouldFailWith_ "Pin count exceeds pins on the lane" 6}
  }
  {
    description ⇐ "two bonus rolls after a strike in the last frame can score more than 10 points if one is a strike"
    Test ⇐ {𝕊 ·: 26 assert.ShouldEqual Score 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10‿6}
  }
  {
    description ⇐ "the second bonus rolls after a strike in the last frame cannot be a strike if the first one is not a strike"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿6 Roll assert._shouldFailWith_ "Pin count exceeds pins on the lane" 10}
  }
  {
    description ⇐ "second bonus roll after a strike in the last frame cannot score more than 10 points"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10 Roll assert._shouldFailWith_ "Pin count exceeds pins on the lane" 11}
  }
  {
    description ⇐ "an unstarted game cannot be scored"
    Test ⇐ {𝕊 ·: Score assert._shouldFailWith_ "Score cannot be taken until the end of the game" ⟨⟩}
  }
  {
    description ⇐ "an incomplete game cannot be scored"
    Test ⇐ {𝕊 ·: Score assert._shouldFailWith_ "Score cannot be taken until the end of the game" 0‿0}
  }
  {
    description ⇐ "cannot roll if game already has ten frames"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0 Roll assert._shouldFailWith_ "Cannot roll after game is over" 0}
  }
  {
    description ⇐ "bonus rolls for a strike in the last frame must be rolled before score can be calculated"
    Test ⇐ {𝕊 ·: Score assert._shouldFailWith_ "Score cannot be taken until the end of the game" 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10}
  }
  {
    description ⇐ "both bonus rolls for a strike in the last frame must be rolled before score can be calculated"
    Test ⇐ {𝕊 ·: Score assert._shouldFailWith_ "Score cannot be taken until the end of the game" 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿10}
  }
  {
    description ⇐ "bonus roll for a spare in the last frame must be rolled before score can be calculated"
    Test ⇐ {𝕊 ·: Score assert._shouldFailWith_ "Score cannot be taken until the end of the game" 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3}
  }
  {
    description ⇐ "cannot roll after bonus roll for spare"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿7‿3‿2 Roll assert._shouldFailWith_ "Cannot roll after game is over" 2}
  }
  {
    description ⇐ "cannot roll after bonus rolls for strike"
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿0‿10‿3‿2 Roll assert._shouldFailWith_ "Cannot roll after game is over" 2}
  }
⟩
