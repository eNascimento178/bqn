⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Transpose⟩ ← •Import "transpose.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty string"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Transpose ⟨⟩}
  }
  {
    description ⇐ "two characters in a row"
    Test ⇐ {𝕊 ·: ⟨"A", "1"⟩ assert.ShouldEqual Transpose ⟨"A1"⟩}
  }
  {
    description ⇐ "two characters in a column"
    Test ⇐ {𝕊 ·: ⟨"A1"⟩ assert.ShouldEqual Transpose ⟨"A", "1"⟩}
  }
  {
    description ⇐ "simple"
    Test ⇐ {𝕊 ·: ⟨"A1", "B2", "C3"⟩ assert.ShouldEqual Transpose ⟨"ABC", "123"⟩}
  }
  {
    description ⇐ "single line"
    Test ⇐ {𝕊 ·: ⟨"S", "i", "n", "g", "l", "e", " ", "l", "i", "n", "e", "."⟩ assert.ShouldEqual Transpose ⟨"Single line."⟩}
  }
  {
    description ⇐ "first line longer than second line"
    Test ⇐ {𝕊 ·: ⟨"TT", "hh", "ee", "  ", "ff", "oi", "uf", "rt", "th", "h ", " l", "li", "in", "ne", "e.", "."⟩ assert.ShouldEqual Transpose ⟨"The fourth line.", "The fifth line."⟩}
  }
  {
    description ⇐ "second line longer than first line"
    Test ⇐ {𝕊 ·: ⟨"TT", "hh", "ee", "  ", "fs", "ie", "rc", "so", "tn", " d", "l ", "il", "ni", "en", ".e", " ."⟩ assert.ShouldEqual Transpose ⟨"The first line.", "The second line."⟩}
  }
  {
    description ⇐ "mixed line length"
    Test ⇐ {𝕊 ·: ⟨"TAAA", "h   ", "elll", " ooi", "lnnn", "ogge", "n e.", "glr", "ei ", "snl", "tei", " .n", "l e", "i .", "n", "e", "."⟩ assert.ShouldEqual Transpose ⟨"The longest line.", "A long line.", "A longer line.", "A line."⟩}
  }
  {
    description ⇐ "square"
    Test ⇐ {𝕊 ·: ⟨"HEART", "EMBER", "ABUSE", "RESIN", "TREND"⟩ assert.ShouldEqual Transpose ⟨"HEART", "EMBER", "ABUSE", "RESIN", "TREND"⟩}
  }
  {
    description ⇐ "rectangle"
    Test ⇐ {𝕊 ·: ⟨"FOBS", "RULE", "ATOP", "CLOT", "TIME", "UNIT", "RENT", "EDGE"⟩ assert.ShouldEqual Transpose ⟨"FRACTURE", "OUTLINED", "BLOOMING", "SEPTETTE"⟩}
  }
  {
    description ⇐ "triangle"
    Test ⇐ {𝕊 ·: ⟨"TEASER", " EASER", "  ASER", "   SER", "    ER", "     R"⟩ assert.ShouldEqual Transpose ⟨"T", "EE", "AAA", "SSSS", "EEEEE", "RRRRRR"⟩}
  }
  {
    description ⇐ "jagged triangle"
    Test ⇐ {𝕊 ·: ⟨"123456", "1 3456", "  3456", "  3 56", "    56", "    5"⟩ assert.ShouldEqual Transpose ⟨"11", "2", "3333", "444", "555555", "66666"⟩}
  }
⟩
