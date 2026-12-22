⟨Add, Roster, Grade⟩ ← •Import "grade_school.bqn"

"roster: Roster is empty when no student is added"                     ! ⟨⟩ ≡ Roster ⟨⟩
"add: Add a student"                                                   ! ⟨1⟩ ≡ Add ⟨⟨"Aimee", 2⟩⟩
"roster: Student is added to the roster"                               ! ⟨"Aimee"⟩ ≡ Roster ⟨⟨"Aimee", 2⟩⟩
"add: Adding multiple students in the same grade in the roster"        ! ⟨1, 1, 1⟩ ≡ Add ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩
"roster: Multiple students in the same grade are added to the roster"  ! ⟨"Blair", "James", "Paul"⟩ ≡ Roster ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩
"add: Cannot add student to same grade in the roster more than once"   ! ⟨1, 1, 0, 1⟩ ≡ Add ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩
"roster: Student not added to same grade in the roster more than once" ! ⟨"Blair", "James", "Paul"⟩ ≡ Roster ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩
"add: Adding students in multiple grades"                              ! ⟨1, 1⟩ ≡ Add ⟨⟨"Chelsea", 3⟩, ⟨"Logan", 7⟩⟩
"roster: Students in multiple grades are added to the roster"          ! ⟨"Chelsea", "Logan"⟩ ≡ Roster ⟨⟨"Chelsea", 3⟩, ⟨"Logan", 7⟩⟩
"add: Cannot add same student to multiple grades in the roster"        ! ⟨1, 1, 0, 1⟩ ≡ Add ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩
"roster: Student not added to multiple grades in the roster"           ! ⟨"Blair", "James", "Paul"⟩ ≡ Roster ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩
"roster: Students are sorted by grades in the roster"                  ! ⟨"Anna", "Peter", "Jim"⟩ ≡ Roster ⟨⟨"Jim", 3⟩, ⟨"Peter", 2⟩, ⟨"Anna", 1⟩⟩
"roster: Students are sorted by name in the roster"                    ! ⟨"Alex", "Peter", "Zoe"⟩ ≡ Roster ⟨⟨"Peter", 2⟩, ⟨"Zoe", 2⟩, ⟨"Alex", 2⟩⟩
"roster: Students are sorted by grades and then by name in the roster" ! ⟨"Anna", "Barb", "Charlie", "Alex", "Peter", "Zoe", "Jim"⟩ ≡ Roster ⟨⟨"Peter", 2⟩, ⟨"Anna", 1⟩, ⟨"Barb", 1⟩, ⟨"Zoe", 2⟩, ⟨"Alex", 2⟩, ⟨"Jim", 3⟩, ⟨"Charlie", 1⟩⟩
"grade: Grade is empty if no students in the roster"                   ! ⟨⟩ ≡ ⟨⟩ Grade 1
"grade: Grade is empty if no students in that grade"                   ! ⟨⟩ ≡ ⟨⟨"Peter", 2⟩, ⟨"Zoe", 2⟩, ⟨"Alex", 2⟩, ⟨"Jim", 3⟩⟩ Grade 1
"grade: Student not added to same grade more than once"                ! ⟨"Blair", "James", "Paul"⟩ ≡ ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 2⟩, ⟨"Paul", 2⟩⟩ Grade 2
"grade: Student not added to multiple grades"                          ! ⟨"Blair", "James"⟩ ≡ ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩ Grade 2
"grade: Student not added to other grade for multiple grades"          ! ⟨"Paul"⟩ ≡ ⟨⟨"Blair", 2⟩, ⟨"James", 2⟩, ⟨"James", 3⟩, ⟨"Paul", 3⟩⟩ Grade 3
"grade: Students are sorted by name in a grade"                        ! ⟨"Bradley", "Franklin"⟩ ≡ ⟨⟨"Franklin", 5⟩, ⟨"Bradley", 5⟩, ⟨"Jeff", 1⟩⟩ Grade 5

•Out "All tests passed"
