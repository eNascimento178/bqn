⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Saddle_points⟩ ← •Import "saddle_points.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Can identify single saddle point"
    Test ⇐ {𝕊 ·: ⟨2‿1⟩ assert.ShouldEqual Saddle_points >⟨9‿8‿7, 5‿3‿2, 6‿6‿7⟩}
  }
  {
    description ⇐ "Can identify that empty matrix has no saddle points"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Saddle_points >⟨⟨⟩⟩}
  }
  {
    description ⇐ "Can identify lack of saddle points when there are none"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Saddle_points >⟨1‿2‿3, 3‿1‿2, 2‿3‿1⟩}
  }
  {
    description ⇐ "Can identify multiple saddle points in a column"
    Test ⇐ {𝕊 ·: ⟨1‿2, 2‿2, 3‿2⟩ assert.ShouldEqual Saddle_points >⟨4‿5‿4, 3‿5‿5, 1‿5‿4⟩}
  }
  {
    description ⇐ "Can identify multiple saddle points in a row"
    Test ⇐ {𝕊 ·: ⟨2‿1, 2‿2, 2‿3⟩ assert.ShouldEqual Saddle_points >⟨6‿7‿8, 5‿5‿5, 7‿5‿6⟩}
  }
  {
    description ⇐ "Can identify saddle point in bottom right corner"
    Test ⇐ {𝕊 ·: ⟨3‿3⟩ assert.ShouldEqual Saddle_points >⟨8‿7‿9, 6‿7‿6, 3‿2‿5⟩}
  }
  {
    description ⇐ "Can identify saddle points in a non square matrix"
    Test ⇐ {𝕊 ·: ⟨1‿1, 1‿3⟩ assert.ShouldEqual Saddle_points >⟨3‿1‿3, 3‿2‿4⟩}
  }
  {
    description ⇐ "Can identify that saddle points in a single column matrix are those with the minimum value"
    Test ⇐ {𝕊 ·: ⟨2‿1, 4‿1⟩ assert.ShouldEqual Saddle_points >⟨⟨2⟩, ⟨1⟩, ⟨4⟩, ⟨1⟩⟩}
  }
  {
    description ⇐ "Can identify that saddle points in a single row matrix are those with the maximum value"
    Test ⇐ {𝕊 ·: ⟨1‿2, 1‿4⟩ assert.ShouldEqual Saddle_points >⟨2‿5‿3‿5⟩}
  }
⟩
