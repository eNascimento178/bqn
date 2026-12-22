⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Score⟩ ← •Import "yacht.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Yacht"
    Test ⇐ {𝕊 ·: 50 assert.ShouldEqual 5‿5‿5‿5‿5 Score "yacht"}
  }
  {
    description ⇐ "Not Yacht"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿3‿3‿2‿5 Score "yacht"}
  }
  {
    description ⇐ "Ones"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 1‿1‿1‿3‿5 Score "ones"}
  }
  {
    description ⇐ "Ones, out of order"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual 3‿1‿1‿5‿1 Score "ones"}
  }
  {
    description ⇐ "No ones"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 4‿3‿6‿5‿5 Score "ones"}
  }
  {
    description ⇐ "Twos"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual 2‿3‿4‿5‿6 Score "twos"}
  }
  {
    description ⇐ "Fours"
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual 1‿4‿1‿4‿1 Score "fours"}
  }
  {
    description ⇐ "Yacht counted as threes"
    Test ⇐ {𝕊 ·: 15 assert.ShouldEqual 3‿3‿3‿3‿3 Score "threes"}
  }
  {
    description ⇐ "Yacht of 3s counted as fives"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 3‿3‿3‿3‿3 Score "fives"}
  }
  {
    description ⇐ "Fives"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual 1‿5‿3‿5‿3 Score "fives"}
  }
  {
    description ⇐ "Sixes"
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual 2‿3‿4‿5‿6 Score "sixes"}
  }
  {
    description ⇐ "Full house two small, three big"
    Test ⇐ {𝕊 ·: 16 assert.ShouldEqual 2‿2‿4‿4‿4 Score "full house"}
  }
  {
    description ⇐ "Full house three small, two big"
    Test ⇐ {𝕊 ·: 19 assert.ShouldEqual 5‿3‿3‿5‿3 Score "full house"}
  }
  {
    description ⇐ "Two pair is not a full house"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 2‿2‿4‿4‿5 Score "full house"}
  }
  {
    description ⇐ "Four of a kind is not a full house"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿4‿4‿4‿4 Score "full house"}
  }
  {
    description ⇐ "Yacht is not a full house"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 2‿2‿2‿2‿2 Score "full house"}
  }
  {
    description ⇐ "Four of a Kind"
    Test ⇐ {𝕊 ·: 24 assert.ShouldEqual 6‿6‿4‿6‿6 Score "four of a kind"}
  }
  {
    description ⇐ "Yacht can be scored as Four of a Kind"
    Test ⇐ {𝕊 ·: 12 assert.ShouldEqual 3‿3‿3‿3‿3 Score "four of a kind"}
  }
  {
    description ⇐ "Full house is not Four of a Kind"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 3‿3‿3‿5‿5 Score "four of a kind"}
  }
  {
    description ⇐ "Little Straight"
    Test ⇐ {𝕊 ·: 30 assert.ShouldEqual 3‿5‿4‿1‿2 Score "little straight"}
  }
  {
    description ⇐ "Little Straight as Big Straight"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3‿4‿5 Score "big straight"}
  }
  {
    description ⇐ "Four in order but not a little straight"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿1‿2‿3‿4 Score "little straight"}
  }
  {
    description ⇐ "No pairs but not a little straight"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3‿4‿6 Score "little straight"}
  }
  {
    description ⇐ "Minimum is 1, maximum is 5, but not a little straight"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿1‿3‿4‿5 Score "little straight"}
  }
  {
    description ⇐ "Big Straight"
    Test ⇐ {𝕊 ·: 30 assert.ShouldEqual 4‿6‿2‿5‿3 Score "big straight"}
  }
  {
    description ⇐ "Big Straight as little straight"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 6‿5‿4‿3‿2 Score "little straight"}
  }
  {
    description ⇐ "No pairs but not a big straight"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 6‿5‿4‿3‿1 Score "big straight"}
  }
  {
    description ⇐ "Choice"
    Test ⇐ {𝕊 ·: 23 assert.ShouldEqual 3‿3‿5‿6‿6 Score "choice"}
  }
  {
    description ⇐ "Yacht as choice"
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual 2‿2‿2‿2‿2 Score "choice"}
  }
⟩
