⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Convert⟩ ← •Import "ocr_numbers.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Recognizes 0"
    Test ⇐ {𝕊 ·: "0" assert.ShouldEqual Convert ⟨" _ ", "| |", "|_|", "   "⟩}
  }
  {
    description ⇐ "Recognizes 1"
    Test ⇐ {𝕊 ·: "1" assert.ShouldEqual Convert ⟨"   ", "  |", "  |", "   "⟩}
  }
  {
    description ⇐ "Unreadable but correctly sized inputs return ?"
    Test ⇐ {𝕊 ·: "?" assert.ShouldEqual Convert ⟨"   ", "  _", "  |", "   "⟩}
  }
  {
    description ⇐ "Input with a number of lines that is not a multiple of four raises an error"
    Test ⇐ {𝕊 ·: Convert assert._shouldFailWith_ "Number of input lines is not a multiple of four" ⟨" _ ", "| |", "   "⟩}
  }
  {
    description ⇐ "Input with a number of columns that is not a multiple of three raises an error"
    Test ⇐ {𝕊 ·: Convert assert._shouldFailWith_ "Number of input columns is not a multiple of three" ⟨"    ", "   |", "   |", "    "⟩}
  }
  {
    description ⇐ "Recognizes 110101100"
    Test ⇐ {𝕊 ·: "110101100" assert.ShouldEqual Convert ⟨"       _     _        _  _ ", "  |  || |  || |  |  || || |", "  |  ||_|  ||_|  |  ||_||_|", "                           "⟩}
  }
  {
    description ⇐ "Garbled numbers in a string are replaced with ?"
    Test ⇐ {𝕊 ·: "11?10?1?0" assert.ShouldEqual Convert ⟨"       _     _           _ ", "  |  || |  || |     || || |", "  |  | _|  ||_|  |  ||_||_|", "                           "⟩}
  }
  {
    description ⇐ "Recognizes 2"
    Test ⇐ {𝕊 ·: "2" assert.ShouldEqual Convert ⟨" _ ", " _|", "|_ ", "   "⟩}
  }
  {
    description ⇐ "Recognizes 3"
    Test ⇐ {𝕊 ·: "3" assert.ShouldEqual Convert ⟨" _ ", " _|", " _|", "   "⟩}
  }
  {
    description ⇐ "Recognizes 4"
    Test ⇐ {𝕊 ·: "4" assert.ShouldEqual Convert ⟨"   ", "|_|", "  |", "   "⟩}
  }
  {
    description ⇐ "Recognizes 5"
    Test ⇐ {𝕊 ·: "5" assert.ShouldEqual Convert ⟨" _ ", "|_ ", " _|", "   "⟩}
  }
  {
    description ⇐ "Recognizes 6"
    Test ⇐ {𝕊 ·: "6" assert.ShouldEqual Convert ⟨" _ ", "|_ ", "|_|", "   "⟩}
  }
  {
    description ⇐ "Recognizes 7"
    Test ⇐ {𝕊 ·: "7" assert.ShouldEqual Convert ⟨" _ ", "  |", "  |", "   "⟩}
  }
  {
    description ⇐ "Recognizes 8"
    Test ⇐ {𝕊 ·: "8" assert.ShouldEqual Convert ⟨" _ ", "|_|", "|_|", "   "⟩}
  }
  {
    description ⇐ "Recognizes 9"
    Test ⇐ {𝕊 ·: "9" assert.ShouldEqual Convert ⟨" _ ", "|_|", " _|", "   "⟩}
  }
  {
    description ⇐ "Recognizes string of decimal numbers"
    Test ⇐ {𝕊 ·: "1234567890" assert.ShouldEqual Convert ⟨"    _  _     _  _  _  _  _  _ ", "  | _| _||_||_ |_   ||_||_|| |", "  ||_  _|  | _||_|  ||_| _||_|", "                              "⟩}
  }
  {
    description ⇐ "Numbers separated by empty lines are recognized. Lines are joined by commas."
    Test ⇐ {𝕊 ·: "123,456,789" assert.ShouldEqual Convert ⟨"    _  _ ", "  | _| _|", "  ||_  _|", "         ", "    _  _ ", "|_||_ |_ ", "  | _||_|", "         ", " _  _  _ ", "  ||_||_|", "  ||_| _|", "         "⟩}
  }
⟩
