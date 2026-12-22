⟨Territory, Territories⟩ ← •Import "go_counting.bqn"

"Black corner territory on 5x5 board"         ! ⟨"BLACK", ⟨0‿0, 0‿1, 1‿0⟩⟩ ≡ 0‿1 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"White center territory on 5x5 board"         ! ⟨"WHITE", ⟨2‿3⟩⟩ ≡ 2‿3 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"Open corner territory on 5x5 board"          ! ⟨"NONE", ⟨0‿3, 0‿4, 1‿4⟩⟩ ≡ 1‿4 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"A stone and not a territory on 5x5 board"    ! ⟨"NONE", ⟨⟩⟩ ≡ 1‿1 Territory ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"Invalid because X is too low for 5x5 board"  ! ¯1‿1 0∘Territory⎊1 ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"Invalid because X is too high for 5x5 board" ! 5‿1 0∘Territory⎊1 ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"Invalid because Y is too low for 5x5 board"  ! 1‿¯1 0∘Territory⎊1 ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"Invalid because Y is too high for 5x5 board" ! 1‿5 0∘Territory⎊1 ⟨"  B  ", " B B ", "B W B", " W W ", "  W  "⟩
"One territory is the whole board"            ! ⟨⟨⟩, ⟨⟩, ⟨0‿0⟩⟩ ≡ Territories ⟨" "⟩
"Two territory rectangular board"             ! ⟨⟨0‿0, 0‿1⟩, ⟨3‿0, 3‿1⟩, ⟨⟩⟩ ≡ Territories ⟨" BW ", " BW "⟩
"Two region rectangular board"                ! ⟨⟨0‿0, 2‿0⟩, ⟨⟩, ⟨⟩⟩ ≡ Territories ⟨" B "⟩

•Out "All tests passed"
