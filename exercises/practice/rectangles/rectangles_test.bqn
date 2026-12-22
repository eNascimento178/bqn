⟨Rectangles⟩ ← •Import "rectangles.bqn"

"no rows"                                           ! 0 ≡ Rectangles ⟨⟩
"no columns"                                        ! 0 ≡ Rectangles ⟨""⟩
"no rectangles"                                     ! 0 ≡ Rectangles ⟨" "⟩
"one rectangle"                                     ! 1 ≡ Rectangles ⟨"+-+", "| |", "+-+"⟩
"two rectangles without shared parts"               ! 2 ≡ Rectangles ⟨"  +-+", "  | |", "+-+-+", "| |  ", "+-+  "⟩
"five rectangles with shared parts"                 ! 5 ≡ Rectangles ⟨"  +-+", "  | |", "+-+-+", "| | |", "+-+-+"⟩
"rectangle of height 1 is counted"                  ! 1 ≡ Rectangles ⟨"+--+", "+--+"⟩
"rectangle of width 1 is counted"                   ! 1 ≡ Rectangles ⟨"++", "||", "++"⟩
"1x1 square is counted"                             ! 1 ≡ Rectangles ⟨"++", "++"⟩
"only complete rectangles are counted"              ! 1 ≡ Rectangles ⟨"  +-+", "    |", "+-+-+", "| | -", "+-+-+"⟩
"rectangles can be of different sizes"              ! 3 ≡ Rectangles ⟨"+------+----+", "|      |    |", "+---+--+    |", "|   |       |", "+---+-------+"⟩
"corner is required for a rectangle to be complete" ! 2 ≡ Rectangles ⟨"+------+----+", "|      |    |", "+------+    |", "|   |       |", "+---+-------+"⟩
"large input with many rectangles"                  ! 60 ≡ Rectangles ⟨"+---+--+----+", "|   +--+----+", "+---+--+    |", "|   +--+----+", "+---+--+--+-+", "+---+--+--+-+", "+------+  | |", "          +-+"⟩
"rectangles must have four sides"                   ! 5 ≡ Rectangles ⟨"+-+ +-+", "| | | |", "+-+-+-+", "  | |  ", "+-+-+-+", "| | | |", "+-+ +-+"⟩

•Out "All tests passed"
