⟨Convert⟩ ← •Import "ocr_numbers.bqn"

"Recognizes 0"                                                                   ! "0" ≡ Convert ⟨" _ ", "| |", "|_|", "   "⟩
"Recognizes 1"                                                                   ! "1" ≡ Convert ⟨"   ", "  |", "  |", "   "⟩
"Unreadable but correctly sized inputs return ?"                                 ! "?" ≡ Convert ⟨"   ", "  _", "  |", "   "⟩
"Input with a number of lines that is not a multiple of four raises an error"    ! 0∘Convert⎊1 ⟨" _ ", "| |", "   "⟩
"Input with a number of columns that is not a multiple of three raises an error" ! 0∘Convert⎊1 ⟨"    ", "   |", "   |", "    "⟩
"Recognizes 110101100"                                                           ! "110101100" ≡ Convert ⟨"       _     _        _  _ ", "  |  || |  || |  |  || || |", "  |  ||_|  ||_|  |  ||_||_|", "                           "⟩
"Garbled numbers in a string are replaced with ?"                                ! "11?10?1?0" ≡ Convert ⟨"       _     _           _ ", "  |  || |  || |     || || |", "  |  | _|  ||_|  |  ||_||_|", "                           "⟩
"Recognizes 2"                                                                   ! "2" ≡ Convert ⟨" _ ", " _|", "|_ ", "   "⟩
"Recognizes 3"                                                                   ! "3" ≡ Convert ⟨" _ ", " _|", " _|", "   "⟩
"Recognizes 4"                                                                   ! "4" ≡ Convert ⟨"   ", "|_|", "  |", "   "⟩
"Recognizes 5"                                                                   ! "5" ≡ Convert ⟨" _ ", "|_ ", " _|", "   "⟩
"Recognizes 6"                                                                   ! "6" ≡ Convert ⟨" _ ", "|_ ", "|_|", "   "⟩
"Recognizes 7"                                                                   ! "7" ≡ Convert ⟨" _ ", "  |", "  |", "   "⟩
"Recognizes 8"                                                                   ! "8" ≡ Convert ⟨" _ ", "|_|", "|_|", "   "⟩
"Recognizes 9"                                                                   ! "9" ≡ Convert ⟨" _ ", "|_|", " _|", "   "⟩
"Recognizes string of decimal numbers"                                           ! "1234567890" ≡ Convert ⟨"    _  _     _  _  _  _  _  _ ", "  | _| _||_||_ |_   ||_||_|| |", "  ||_  _|  | _||_|  ||_| _||_|", "                              "⟩
"Numbers separated by empty lines are recognized. Lines are joined by commas."   ! "123,456,789" ≡ Convert ⟨"    _  _ ", "  | _| _|", "  ||_  _|", "         ", "    _  _ ", "|_||_ |_ ", "  | _||_|", "         ", " _  _  _ ", "  ||_||_|", "  ||_| _|", "         "⟩

•Out "All tests passed"
