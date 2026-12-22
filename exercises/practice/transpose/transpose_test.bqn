⟨Transpose⟩ ← •Import "transpose.bqn"

"empty string"                       ! ⟨⟩ ≡ Transpose ⟨⟩
"two characters in a row"            ! ⟨"A", "1"⟩ ≡ Transpose ⟨"A1"⟩
"two characters in a column"         ! ⟨"A1"⟩ ≡ Transpose ⟨"A", "1"⟩
"simple"                             ! ⟨"A1", "B2", "C3"⟩ ≡ Transpose ⟨"ABC", "123"⟩
"single line"                        ! ⟨"S", "i", "n", "g", "l", "e", " ", "l", "i", "n", "e", "."⟩ ≡ Transpose ⟨"Single line."⟩
"first line longer than second line" ! ⟨"TT", "hh", "ee", "  ", "ff", "oi", "uf", "rt", "th", "h ", " l", "li", "in", "ne", "e.", "."⟩ ≡ Transpose ⟨"The fourth line.", "The fifth line."⟩
"second line longer than first line" ! ⟨"TT", "hh", "ee", "  ", "fs", "ie", "rc", "so", "tn", " d", "l ", "il", "ni", "en", ".e", " ."⟩ ≡ Transpose ⟨"The first line.", "The second line."⟩
"mixed line length"                  ! ⟨"TAAA", "h   ", "elll", " ooi", "lnnn", "ogge", "n e.", "glr", "ei ", "snl", "tei", " .n", "l e", "i .", "n", "e", "."⟩ ≡ Transpose ⟨"The longest line.", "A long line.", "A longer line.", "A line."⟩
"square"                             ! ⟨"HEART", "EMBER", "ABUSE", "RESIN", "TREND"⟩ ≡ Transpose ⟨"HEART", "EMBER", "ABUSE", "RESIN", "TREND"⟩
"rectangle"                          ! ⟨"FOBS", "RULE", "ATOP", "CLOT", "TIME", "UNIT", "RENT", "EDGE"⟩ ≡ Transpose ⟨"FRACTURE", "OUTLINED", "BLOOMING", "SEPTETTE"⟩
"triangle"                           ! ⟨"TEASER", " EASER", "  ASER", "   SER", "    ER", "     R"⟩ ≡ Transpose ⟨"T", "EE", "AAA", "SSSS", "EEEEE", "RRRRRR"⟩
"jagged triangle"                    ! ⟨"123456", "1 3456", "  3456", "  3 56", "    56", "    5"⟩ ≡ Transpose ⟨"11", "2", "3333", "444", "555555", "66666"⟩

•Out "All tests passed"
