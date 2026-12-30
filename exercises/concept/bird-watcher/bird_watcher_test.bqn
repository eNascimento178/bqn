⟨assert⟩ ← •Import "unittest.bqn"
⟨Total_birds, Busiest_day, Count_until_now, Count_on⟩ ← •Import "bird_watcher.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Count all the birds: six days"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 19 assert.ShouldEqual Total_birds 2‿5‿0‿7‿4‿1}
  }
  {
    description ⇐ "Count all the birds: one day"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Total_birds ⟨3⟩}
  }
  {
    description ⇐ "Find the largest number of birds: six days"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 7 assert.ShouldEqual Busiest_day 2‿5‿0‿7‿4‿1}
  }
  {
    description ⇐ "Find the largest number of birds: the first day"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual Busiest_day 9‿3}
  }
  {
    description ⇐ "Follow the count: six days"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 2‿7‿7‿14‿18‿19 assert.ShouldEqual Count_until_now 2‿5‿0‿7‿4‿1}
  }
  {
    description ⇐ "Follow the count: two days"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1‿4 assert.ShouldEqual Count_until_now 1‿3}
  }
  {
    description ⇐ "Continue the count of last week: 20 birds before"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 27 assert.ShouldEqual 20 Count_on 2‿5‿0}
  }
  {
    description ⇐ "Continue the count of last week: no birds before"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual 0 Count_on 1‿3}
  }
⟩
