⟨assert⟩ ← •Import "unittest.bqn"
⟨Stand_count, Stand_totals, Best_sales, Day_totals⟩ ← •Import "weekly_sales.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Count the stands: two stands"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Stand_count 2‿3 ⥊ 3‿5‿2‿4‿1‿6}
  }
  {
    description ⇐ "Count the stands: three stands"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Stand_count 3‿2 ⥊ 1‿2‿3‿4‿5‿6}
  }
  {
    description ⇐ "Add up each stand: two stands"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 10‿11 assert.ShouldEqual Stand_totals 2‿3 ⥊ 3‿5‿2‿4‿1‿6}
  }
  {
    description ⇐ "Add up each stand: three stands"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 3‿7‿11 assert.ShouldEqual Stand_totals 3‿2 ⥊ 1‿2‿3‿4‿5‿6}
  }
  {
    description ⇐ "Find the best day of each stand: two stands"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 5‿6 assert.ShouldEqual Best_sales 2‿3 ⥊ 3‿5‿2‿4‿1‿6}
  }
  {
    description ⇐ "Find the best day of each stand: three stands"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 2‿4‿6 assert.ShouldEqual Best_sales 3‿2 ⥊ 1‿2‿3‿4‿5‿6}
  }
  {
    description ⇐ "Add up each day: three days"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 7‿6‿8 assert.ShouldEqual Day_totals 2‿3 ⥊ 3‿5‿2‿4‿1‿6}
  }
  {
    description ⇐ "Add up each day: two days"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 9‿12 assert.ShouldEqual Day_totals 3‿2 ⥊ 1‿2‿3‿4‿5‿6}
  }
⟩
