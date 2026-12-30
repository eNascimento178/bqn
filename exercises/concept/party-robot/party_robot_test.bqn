⟨assert⟩ ← •Import "unittest.bqn"
⟨Happy_birthday, Table_label, Read_age, Guest_line⟩ ← •Import "party_robot.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Welcome a guest on their birthday: Christiane"
    task ⇐ 1
    Test ⇐ {𝕊 ·: "Happy birthday Christiane! You are now 58 years old!" assert.ShouldEqual "Christiane" Happy_birthday 58}
  }
  {
    description ⇐ "Welcome a guest on their birthday: Xuan"
    task ⇐ 1
    Test ⇐ {𝕊 ·: "Happy birthday Xuan! You are now 9 years old!" assert.ShouldEqual "Xuan" Happy_birthday 9}
  }
  {
    description ⇐ "Label a table: one digit"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "Table 04" assert.ShouldEqual Table_label 4}
  }
  {
    description ⇐ "Label a table: two digits"
    task ⇐ 2
    Test ⇐ {𝕊 ·: "Table 12" assert.ShouldEqual Table_label 12}
  }
  {
    description ⇐ "Read an age: two digits"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 58 assert.ShouldEqual Read_age "58"}
  }
  {
    description ⇐ "Read an age: one digit"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual Read_age "9"}
  }
  {
    description ⇐ "Print the guest list: Xuan"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "Xuan        9" assert.ShouldEqual "Xuan" Guest_line 9}
  }
  {
    description ⇐ "Print the guest list: Christiane"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "Christiane 58" assert.ShouldEqual "Christiane" Guest_line 58}
  }
⟩
