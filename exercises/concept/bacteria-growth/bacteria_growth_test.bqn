⟨assert⟩ ← •Import "unittest.bqn"
⟨First_above, Hours_to_fill, Growth_log⟩ ← •Import "bacteria_growth.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Fill the dish: five steps"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 160 assert.ShouldEqual 100 First_above 5}
  }
  {
    description ⇐ "Fill the dish: exactly the limit is not enough"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 16 assert.ShouldEqual 8 First_above 1}
  }
  {
    description ⇐ "Fill the dish: already full"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 20 assert.ShouldEqual 10 First_above 20}
  }
  {
    description ⇐ "Count the hours: five hours"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual 100 Hours_to_fill 5}
  }
  {
    description ⇐ "Count the hours: exactly the limit is not enough"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual 8 Hours_to_fill 1}
  }
  {
    description ⇐ "Count the hours: already full"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 10 Hours_to_fill 20}
  }
  {
    description ⇐ "Write a log: five hours"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 5‿10‿20‿40‿80‿160 assert.ShouldEqual 100 Growth_log 5}
  }
  {
    description ⇐ "Write a log: already full"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ⟨20⟩ assert.ShouldEqual 10 Growth_log 20}
  }
⟩
