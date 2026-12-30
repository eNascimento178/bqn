⟨assert⟩ ← •Import "unittest.bqn"
⟨Split_name, Initials, Couple, Friends⟩ ← •Import "high_school_sweetheart.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Split a name: Jane Kim"
    task ⇐ 1
    Test ⇐ {𝕊 ·: "Jane"‿"Kim" assert.ShouldEqual Split_name "Jane Kim"}
  }
  {
    description ⇐ "Split a name: Bo Al"
    task ⇐ 1
    Test ⇐ {𝕊 ·: "Bo"‿"Al" assert.ShouldEqual Split_name "Bo Al"}
  }
  {
    description ⇐ "Find the initials: Jane Kim"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "J. K." assert.ShouldEqual Initials "Jane Kim"}
  }
  {
    description ⇐ "Find the initials: Bo Al"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "B. A." assert.ShouldEqual Initials "Bo Al"}
  }
  {
    description ⇐ "Write the initials of two people: Jane Kim and Bo Al"
    task ⇐ 3
    Test ⇐ {𝕊 ·: "J. K. + B. A." assert.ShouldEqual "Jane Kim" Couple "Bo Al"}
  }
  {
    description ⇐ "Write the initials of two people: Ana Paz and Eva Roy"
    task ⇐ 3
    Test ⇐ {𝕊 ·: "A. P. + E. R." assert.ShouldEqual "Ana Paz" Couple "Eva Roy"}
  }
  {
    description ⇐ "Write a list of friends: three names"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "Ana, Bo, Eva" assert.ShouldEqual Friends "Ana"‿"Bo"‿"Eva"}
  }
  {
    description ⇐ "Write a list of friends: one name"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "Ana" assert.ShouldEqual Friends ⟨"Ana"⟩}
  }
⟩
