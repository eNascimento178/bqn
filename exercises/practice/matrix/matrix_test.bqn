⟨Row, Column⟩ ← •Import "matrix.bqn"

"row: extract row from one number matrix"                                     ! ⟨1⟩ ≡ "1" Row 1
"row: can extract row"                                                        ! 3‿4 ≡ ("1 2"∾(@+⟨10⟩)∾"3 4") Row 2
"row: extract row where numbers have different widths"                        ! 10‿20 ≡ ("1 2"∾(@+⟨10⟩)∾"10 20") Row 2
"row: can extract row from non-square matrix with no corresponding column"    ! 8‿7‿6 ≡ ("1 2 3"∾(@+⟨10⟩)∾"4 5 6"∾(@+⟨10⟩)∾"7 8 9"∾(@+⟨10⟩)∾"8 7 6") Row 4
"column: extract column from one number matrix"                               ! ⟨1⟩ ≡ "1" Column 1
"column: can extract column"                                                  ! 3‿6‿9 ≡ ("1 2 3"∾(@+⟨10⟩)∾"4 5 6"∾(@+⟨10⟩)∾"7 8 9") Column 3
"column: can extract column from non-square matrix with no corresponding row" ! 4‿8‿6 ≡ ("1 2 3 4"∾(@+⟨10⟩)∾"5 6 7 8"∾(@+⟨10⟩)∾"9 8 7 6") Column 4
"column: extract column where numbers have different widths"                  ! 1903‿3‿4 ≡ ("89 1903 3"∾(@+⟨10⟩)∾"18 3 1"∾(@+⟨10⟩)∾"9 4 800") Column 2

•Out "All tests passed"
