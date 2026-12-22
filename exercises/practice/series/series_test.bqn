⟨Slices⟩ ← •Import "series.bqn"

"slices of one from one"          ! ⟨"1"⟩ ≡ "1" Slices 1
"slices of one from two"          ! ⟨"1", "2"⟩ ≡ "12" Slices 1
"slices of two"                   ! ⟨"35"⟩ ≡ "35" Slices 2
"slices of two overlap"           ! ⟨"91", "14", "42"⟩ ≡ "9142" Slices 2
"slices can include duplicates"   ! ⟨"777", "777", "777", "777"⟩ ≡ "777777" Slices 3
"slices of a long series"         ! ⟨"91849", "18493", "84939", "49390", "93904", "39042", "90424", "04243"⟩ ≡ "918493904243" Slices 5
"slice length is too large"       ! "12345" 0∘Slices⎊1 6
"slice length is way too large"   ! "12345" 0∘Slices⎊1 42
"slice length cannot be zero"     ! "12345" 0∘Slices⎊1 0
"slice length cannot be negative" ! "123" 0∘Slices⎊1 ¯1
"empty series is invalid"         ! "" 0∘Slices⎊1 1

•Out "All tests passed"
