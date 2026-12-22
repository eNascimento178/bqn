⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Scores, Latest, Personal_best, Personal_top_three⟩ ← •Import "high_scores.bqn"

suite ⇐ ⟨
  {
    description ⇐ "List of scores"
    Test ⇐ {𝕊 ·: 30‿50‿20‿70 assert.ShouldEqual Scores 30‿50‿20‿70}
  }
  {
    description ⇐ "Latest score"
    Test ⇐ {𝕊 ·: 30 assert.ShouldEqual Latest 100‿0‿90‿30}
  }
  {
    description ⇐ "Personal best"
    Test ⇐ {𝕊 ·: 100 assert.ShouldEqual Personal_best 40‿100‿70}
  }
  {
    description ⇐ "Personal top three from a list of scores"
    Test ⇐ {𝕊 ·: 100‿90‿70 assert.ShouldEqual Personal_top_three 10‿30‿90‿30‿100‿20‿10‿0‿30‿40‿40‿70‿70}
  }
  {
    description ⇐ "Personal top highest to lowest"
    Test ⇐ {𝕊 ·: 30‿20‿10 assert.ShouldEqual Personal_top_three 20‿10‿30}
  }
  {
    description ⇐ "Personal top when there is a tie"
    Test ⇐ {𝕊 ·: 40‿40‿30 assert.ShouldEqual Personal_top_three 40‿20‿40‿30}
  }
  {
    description ⇐ "Personal top when there are less than 3"
    Test ⇐ {𝕊 ·: 70‿30 assert.ShouldEqual Personal_top_three 30‿70}
  }
  {
    description ⇐ "Personal top when there is only one"
    Test ⇐ {𝕊 ·: ⟨40⟩ assert.ShouldEqual Personal_top_three ⟨40⟩}
  }
⟩
