⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Find_fewest_coins⟩ ← •Import "change.bqn"

suite ⇐ ⟨
  {
    description ⇐ "change for 1 cent"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual 1‿5‿10‿25 Find_fewest_coins 1}
  }
  {
    description ⇐ "single coin change"
    Test ⇐ {𝕊 ·: ⟨25⟩ assert.ShouldEqual 1‿5‿10‿25‿100 Find_fewest_coins 25}
  }
  {
    description ⇐ "multiple coin change"
    Test ⇐ {𝕊 ·: 5‿10 assert.ShouldEqual 1‿5‿10‿25‿100 Find_fewest_coins 15}
  }
  {
    description ⇐ "change with Lilliputian Coins"
    Test ⇐ {𝕊 ·: 4‿4‿15 assert.ShouldEqual 1‿4‿15‿20‿50 Find_fewest_coins 23}
  }
  {
    description ⇐ "change with Lower Elbonia Coins"
    Test ⇐ {𝕊 ·: 21‿21‿21 assert.ShouldEqual 1‿5‿10‿21‿25 Find_fewest_coins 63}
  }
  {
    description ⇐ "large target values"
    Test ⇐ {𝕊 ·: 2‿2‿5‿20‿20‿50‿100‿100‿100‿100‿100‿100‿100‿100‿100 assert.ShouldEqual 1‿2‿5‿10‿20‿50‿100 Find_fewest_coins 999}
  }
  {
    description ⇐ "possible change without unit coins available"
    Test ⇐ {𝕊 ·: 2‿2‿2‿5‿10 assert.ShouldEqual 2‿5‿10‿20‿50 Find_fewest_coins 21}
  }
  {
    description ⇐ "another possible change without unit coins available"
    Test ⇐ {𝕊 ·: 4‿4‿4‿5‿5‿5 assert.ShouldEqual 4‿5 Find_fewest_coins 27}
  }
  {
    description ⇐ "a greedy approach is not optimal"
    Test ⇐ {𝕊 ·: 10‿10 assert.ShouldEqual 1‿10‿11 Find_fewest_coins 20}
  }
  {
    description ⇐ "no coins make 0 change"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual 1‿5‿10‿21‿25 Find_fewest_coins 0}
  }
  {
    description ⇐ "error testing for change smaller than the smallest of coins"
    Test ⇐ {𝕊 ·: 5‿10 Find_fewest_coins assert._shouldFailWith_ "can't make target with given coins" 3}
  }
  {
    description ⇐ "error if no combination can add up to target"
    Test ⇐ {𝕊 ·: 5‿10 Find_fewest_coins assert._shouldFailWith_ "can't make target with given coins" 94}
  }
  {
    description ⇐ "cannot find negative change values"
    Test ⇐ {𝕊 ·: 1‿2‿5 Find_fewest_coins assert._shouldFailWith_ "target can't be negative" ¯5}
  }
⟩
