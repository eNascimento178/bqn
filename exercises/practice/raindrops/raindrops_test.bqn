⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Convert⟩ ← •Import "raindrops.bqn"

suite ⇐ ⟨
  {
    description ⇐ "the sound for 1 is 1"
    Test ⇐ {𝕊 ·: "1" assert.ShouldEqual Convert 1}
  }
  {
    description ⇐ "the sound for 3 is Pling"
    Test ⇐ {𝕊 ·: "Pling" assert.ShouldEqual Convert 3}
  }
  {
    description ⇐ "the sound for 5 is Plang"
    Test ⇐ {𝕊 ·: "Plang" assert.ShouldEqual Convert 5}
  }
  {
    description ⇐ "the sound for 7 is Plong"
    Test ⇐ {𝕊 ·: "Plong" assert.ShouldEqual Convert 7}
  }
  {
    description ⇐ "the sound for 6 is Pling as it has a factor 3"
    Test ⇐ {𝕊 ·: "Pling" assert.ShouldEqual Convert 6}
  }
  {
    description ⇐ "2 to the power 3 does not make a raindrop sound as 3 is the exponent not the base"
    Test ⇐ {𝕊 ·: "8" assert.ShouldEqual Convert 8}
  }
  {
    description ⇐ "the sound for 9 is Pling as it has a factor 3"
    Test ⇐ {𝕊 ·: "Pling" assert.ShouldEqual Convert 9}
  }
  {
    description ⇐ "the sound for 10 is Plang as it has a factor 5"
    Test ⇐ {𝕊 ·: "Plang" assert.ShouldEqual Convert 10}
  }
  {
    description ⇐ "the sound for 14 is Plong as it has a factor of 7"
    Test ⇐ {𝕊 ·: "Plong" assert.ShouldEqual Convert 14}
  }
  {
    description ⇐ "the sound for 15 is PlingPlang as it has factors 3 and 5"
    Test ⇐ {𝕊 ·: "PlingPlang" assert.ShouldEqual Convert 15}
  }
  {
    description ⇐ "the sound for 21 is PlingPlong as it has factors 3 and 7"
    Test ⇐ {𝕊 ·: "PlingPlong" assert.ShouldEqual Convert 21}
  }
  {
    description ⇐ "the sound for 25 is Plang as it has a factor 5"
    Test ⇐ {𝕊 ·: "Plang" assert.ShouldEqual Convert 25}
  }
  {
    description ⇐ "the sound for 27 is Pling as it has a factor 3"
    Test ⇐ {𝕊 ·: "Pling" assert.ShouldEqual Convert 27}
  }
  {
    description ⇐ "the sound for 35 is PlangPlong as it has factors 5 and 7"
    Test ⇐ {𝕊 ·: "PlangPlong" assert.ShouldEqual Convert 35}
  }
  {
    description ⇐ "the sound for 49 is Plong as it has a factor 7"
    Test ⇐ {𝕊 ·: "Plong" assert.ShouldEqual Convert 49}
  }
  {
    description ⇐ "the sound for 52 is 52"
    Test ⇐ {𝕊 ·: "52" assert.ShouldEqual Convert 52}
  }
  {
    description ⇐ "the sound for 105 is PlingPlangPlong as it has factors 3, 5 and 7"
    Test ⇐ {𝕊 ·: "PlingPlangPlong" assert.ShouldEqual Convert 105}
  }
  {
    description ⇐ "the sound for 3125 is Plang as it has a factor 5"
    Test ⇐ {𝕊 ·: "Plang" assert.ShouldEqual Convert 3125}
  }
⟩
