⟨assert⟩ ← •Import "unittest.bqn"
⟨Can_fast_attack, Can_spy, Can_signal_prisoner, Count_awake, Way_is_free⟩ ← •Import "annalyns_infiltration.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Check if a fast attack is possible: the knight is awake"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Can_fast_attack 1}
  }
  {
    description ⇐ "Check if a fast attack is possible: the knight sleeps"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Can_fast_attack 0}
  }
  {
    description ⇐ "Check if spying is useful: both sleep"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Can_spy 0}
  }
  {
    description ⇐ "Check if spying is useful: the knight is awake"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1 Can_spy 0}
  }
  {
    description ⇐ "Check if spying is useful: the archer is awake"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 0 Can_spy 1}
  }
  {
    description ⇐ "Check if spying is useful: both are awake"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1 Can_spy 1}
  }
  {
    description ⇐ "Check if Annalyn can signal the prisoner: only the prisoner is awake"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 0 Can_signal_prisoner 1}
  }
  {
    description ⇐ "Check if Annalyn can signal the prisoner: both are awake"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1 Can_signal_prisoner 1}
  }
  {
    description ⇐ "Check if Annalyn can signal the prisoner: both sleep"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 0 Can_signal_prisoner 0}
  }
  {
    description ⇐ "Check if Annalyn can signal the prisoner: only the archer is awake"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1 Can_signal_prisoner 0}
  }
  {
    description ⇐ "Count the guards that are awake: two of four"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Count_awake 1‿0‿0‿1}
  }
  {
    description ⇐ "Count the guards that are awake: nobody"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Count_awake 0‿0}
  }
  {
    description ⇐ "Check if the way is free: one is awake"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Way_is_free 0‿1‿0}
  }
  {
    description ⇐ "Check if the way is free: all of them sleep"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Way_is_free 0‿0‿0}
  }
  {
    description ⇐ "Check if the way is free: all of them are awake"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Way_is_free 1‿1}
  }
⟩
