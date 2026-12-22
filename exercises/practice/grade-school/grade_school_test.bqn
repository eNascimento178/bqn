⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Add, Roster, Grade⟩ ← •Import "grade_school.bqn"

suite ⇐ ⟨
  {
    description ⇐ "roster: Roster is empty when no student is added"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Roster ⟨⟩}
  }
  {
    description ⇐ "add: Add a student"
    Test ⇐ {𝕊 ·: ⟨1⟩ assert.ShouldEqual Add ⟨⟨"Aimee", 2⟩⟩}
  }
  {
    description ⇐ "roster: Student is added to the roster"
    Test ⇐ {𝕊 ·: ⟨"Aimee"⟩ assert.ShouldEqual Roster ⟨⟨"Aimee", 2⟩⟩}
  }
  {
    description ⇐ "add: Adding multiple students in the same grade in the roster"
    Test ⇐ {𝕊 ·: ⟨1, 1, 1⟩ assert.ShouldEqual Add ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩}
  }
  {
    description ⇐ "roster: Multiple students in the same grade are added to the roster"
    Test ⇐ {𝕊 ·: ⟨"Blair", "James", "Paul"⟩ assert.ShouldEqual Roster ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩}
  }
  {
    description ⇐ "add: Cannot add student to same grade in the roster more than once"
    Test ⇐ {𝕊 ·: ⟨1, 1, 0, 1⟩ assert.ShouldEqual Add ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩}
  }
  {
    description ⇐ "roster: Student not added to same grade in the roster more than once"
    Test ⇐ {𝕊 ·: ⟨"Blair", "James", "Paul"⟩ assert.ShouldEqual Roster ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩}
  }
  {
    description ⇐ "add: Adding students in multiple grades"
    Test ⇐ {𝕊 ·: ⟨1, 1⟩ assert.ShouldEqual Add ⟨⟨"Chelsea", 3⟩, ⟨"Logan", 7⟩⟩}
  }
  {
    description ⇐ "roster: Students in multiple grades are added to the roster"
    Test ⇐ {𝕊 ·: ⟨"Chelsea", "Logan"⟩ assert.ShouldEqual Roster ⟨⟨"Chelsea", 3⟩, ⟨"Logan", 7⟩⟩}
  }
  {
    description ⇐ "add: Cannot add same student to multiple grades in the roster"
    Test ⇐ {𝕊 ·: ⟨1, 1, 0, 1⟩ assert.ShouldEqual Add ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩}
  }
  {
    description ⇐ "roster: Student not added to multiple grades in the roster"
    Test ⇐ {𝕊 ·: ⟨"Blair", "James", "Paul"⟩ assert.ShouldEqual Roster ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩}
  }
  {
    description ⇐ "roster: Students are sorted by grades in the roster"
    Test ⇐ {𝕊 ·: ⟨"Anna", "Peter", "Jim"⟩ assert.ShouldEqual Roster ⟨⟨"Jim", 3⟩, ⟨"Peter", 2⟩, ⟨"Anna", 1⟩⟩}
  }
  {
    description ⇐ "roster: Students are sorted by name in the roster"
    Test ⇐ {𝕊 ·: ⟨"Alex", "Peter", "Zoe"⟩ assert.ShouldEqual Roster ⟨⟨"Peter", 2⟩, ⟨"Zoe", 2⟩, ⟨"Alex", 2⟩⟩}
  }
  {
    description ⇐ "roster: Students are sorted by grades and then by name in the roster"
    Test ⇐ {𝕊 ·: ⟨"Anna", "Barb", "Charlie", "Alex", "Peter", "Zoe", "Jim"⟩ assert.ShouldEqual Roster ⟨⟨"Peter", 2⟩, ⟨"Anna", 1⟩, ⟨"Barb", 1⟩, ⟨"Zoe", 2⟩, ⟨"Alex", 2⟩, ⟨"Jim", 3⟩, ⟨"Charlie", 1⟩⟩}
  }
  {
    description ⇐ "grade: Grade is empty if no students in the roster"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ⟨⟩ Grade 1}
  }
  {
    description ⇐ "grade: Grade is empty if no students in that grade"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual ⟨⟨"Peter", 2⟩, ⟨"Zoe", 2⟩, ⟨"Alex", 2⟩, ⟨"Jim", 3⟩⟩ Grade 1}
  }
  {
    description ⇐ "grade: Student not added to same grade more than once"
    Test ⇐ {𝕊 ·: ⟨"Blair", "James", "Paul"⟩ assert.ShouldEqual ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩ Grade 2}
  }
  {
    description ⇐ "grade: Student not added to multiple grades"
    Test ⇐ {𝕊 ·: ⟨"Blair", "James"⟩ assert.ShouldEqual ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩ Grade 2}
  }
  {
    description ⇐ "grade: Student not added to other grade for multiple grades"
    Test ⇐ {𝕊 ·: ⟨"Paul"⟩ assert.ShouldEqual ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩ Grade 3}
  }
  {
    description ⇐ "grade: Students are sorted by name in a grade"
    Test ⇐ {𝕊 ·: ⟨"Bradley", "Franklin"⟩ assert.ShouldEqual ⟨⟨"Franklin", 5⟩, ⟨"Bradley", 5⟩, ⟨"Jeff", 1⟩⟩ Grade 5}
  }
⟩
