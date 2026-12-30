⟨assert⟩ ← •Import "unittest.bqn"
⟨Make_plan, Plan_size, Number_seats, Columns⟩ ← •Import "theater_seats.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Make a plan: two rows"
    task ⇐ 1
    Test ⇐ {𝕊 ·: (2‿3 ⥊ "abcdef") assert.ShouldEqual Make_plan "abc"‿"def"}
  }
  {
    description ⇐ "Make a plan: one row"
    task ⇐ 1
    Test ⇐ {𝕊 ·: (1‿2 ⥊ "xy") assert.ShouldEqual Make_plan ⟨"xy"⟩}
  }
  {
    description ⇐ "Measure the plan: two rows"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 2‿3 assert.ShouldEqual Plan_size 2‿3 ⥊ "abcdef"}
  }
  {
    description ⇐ "Measure the plan: four rows"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 4‿1 assert.ShouldEqual Plan_size 4‿1 ⥊ 0}
  }
  {
    description ⇐ "Number the seats: two rows"
    task ⇐ 3
    Test ⇐ {𝕊 ·: (2‿3 ⥊ 1‿2‿3‿4‿5‿6) assert.ShouldEqual Number_seats 2‿3}
  }
  {
    description ⇐ "Number the seats: three rows"
    task ⇐ 3
    Test ⇐ {𝕊 ·: (3‿1 ⥊ 1‿2‿3) assert.ShouldEqual Number_seats 3‿1}
  }
  {
    description ⇐ "List the columns: three columns"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "ad"‿"be"‿"cf" assert.ShouldEqual Columns 2‿3 ⥊ "abcdef"}
  }
  {
    description ⇐ "List the columns: one column"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨1‿2⟩ assert.ShouldEqual Columns 2‿1 ⥊ 1‿2}
  }
⟩
