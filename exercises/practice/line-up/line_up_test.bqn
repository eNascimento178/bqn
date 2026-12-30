⟨assert⟩ ← •Import "unittest.bqn"
⟨Format⟩ ← •Import "line_up.bqn"

suite ⇐ ⟨
  {
    description ⇐ "format smallest non-exceptional ordinal numeral 4"
    Test ⇐ {𝕊 ·: "Gianna, you are the 4th customer we serve today. Thank you!" assert.ShouldEqual "Gianna" Format 4}
  }
  {
    description ⇐ "format greatest single digit non-exceptional ordinal numeral 9"
    Test ⇐ {𝕊 ·: "Maarten, you are the 9th customer we serve today. Thank you!" assert.ShouldEqual "Maarten" Format 9}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 5"
    Test ⇐ {𝕊 ·: "Petronila, you are the 5th customer we serve today. Thank you!" assert.ShouldEqual "Petronila" Format 5}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 6"
    Test ⇐ {𝕊 ·: "Attakullakulla, you are the 6th customer we serve today. Thank you!" assert.ShouldEqual "Attakullakulla" Format 6}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 7"
    Test ⇐ {𝕊 ·: "Kate, you are the 7th customer we serve today. Thank you!" assert.ShouldEqual "Kate" Format 7}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 8"
    Test ⇐ {𝕊 ·: "Maximiliano, you are the 8th customer we serve today. Thank you!" assert.ShouldEqual "Maximiliano" Format 8}
  }
  {
    description ⇐ "format exceptional ordinal numeral 1"
    Test ⇐ {𝕊 ·: "Mary, you are the 1st customer we serve today. Thank you!" assert.ShouldEqual "Mary" Format 1}
  }
  {
    description ⇐ "format exceptional ordinal numeral 2"
    Test ⇐ {𝕊 ·: "Haruto, you are the 2nd customer we serve today. Thank you!" assert.ShouldEqual "Haruto" Format 2}
  }
  {
    description ⇐ "format exceptional ordinal numeral 3"
    Test ⇐ {𝕊 ·: "Henriette, you are the 3rd customer we serve today. Thank you!" assert.ShouldEqual "Henriette" Format 3}
  }
  {
    description ⇐ "format smallest two digit non-exceptional ordinal numeral 10"
    Test ⇐ {𝕊 ·: "Alvarez, you are the 10th customer we serve today. Thank you!" assert.ShouldEqual "Alvarez" Format 10}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 11"
    Test ⇐ {𝕊 ·: "Jacqueline, you are the 11th customer we serve today. Thank you!" assert.ShouldEqual "Jacqueline" Format 11}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 12"
    Test ⇐ {𝕊 ·: "Juan, you are the 12th customer we serve today. Thank you!" assert.ShouldEqual "Juan" Format 12}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 13"
    Test ⇐ {𝕊 ·: "Patricia, you are the 13th customer we serve today. Thank you!" assert.ShouldEqual "Patricia" Format 13}
  }
  {
    description ⇐ "format exceptional ordinal numeral 21"
    Test ⇐ {𝕊 ·: "Washi, you are the 21st customer we serve today. Thank you!" assert.ShouldEqual "Washi" Format 21}
  }
  {
    description ⇐ "format exceptional ordinal numeral 22 ending in nd even though it is a multiple of 11"
    Test ⇐ {𝕊 ·: "Ingrid, you are the 22nd customer we serve today. Thank you!" assert.ShouldEqual "Ingrid" Format 22}
  }
  {
    description ⇐ "format exceptional ordinal numeral 33 ending in rd even though it is a multiple of 11"
    Test ⇐ {𝕊 ·: "Mario, you are the 33rd customer we serve today. Thank you!" assert.ShouldEqual "Mario" Format 33}
  }
  {
    description ⇐ "format exceptional ordinal numeral 52 ending in nd even though it is a multiple of 13"
    Test ⇐ {𝕊 ·: "Quentin, you are the 52nd customer we serve today. Thank you!" assert.ShouldEqual "Quentin" Format 52}
  }
  {
    description ⇐ "format exceptional ordinal numeral 62"
    Test ⇐ {𝕊 ·: "Nayra, you are the 62nd customer we serve today. Thank you!" assert.ShouldEqual "Nayra" Format 62}
  }
  {
    description ⇐ "format exceptional ordinal numeral 72 ending in nd even though it is a multiple of 12"
    Test ⇐ {𝕊 ·: "Ugo, you are the 72nd customer we serve today. Thank you!" assert.ShouldEqual "Ugo" Format 72}
  }
  {
    description ⇐ "format exceptional ordinal numeral 91 ending in st even though it is a multiple of 13"
    Test ⇐ {𝕊 ·: "Boris, you are the 91st customer we serve today. Thank you!" assert.ShouldEqual "Boris" Format 91}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 100"
    Test ⇐ {𝕊 ·: "John, you are the 100th customer we serve today. Thank you!" assert.ShouldEqual "John" Format 100}
  }
  {
    description ⇐ "format exceptional ordinal numeral 101"
    Test ⇐ {𝕊 ·: "Zeinab, you are the 101st customer we serve today. Thank you!" assert.ShouldEqual "Zeinab" Format 101}
  }
  {
    description ⇐ "format non-exceptional ordinal numeral 112"
    Test ⇐ {𝕊 ·: "Knud, you are the 112th customer we serve today. Thank you!" assert.ShouldEqual "Knud" Format 112}
  }
  {
    description ⇐ "format exceptional ordinal numeral 123"
    Test ⇐ {𝕊 ·: "Yma, you are the 123rd customer we serve today. Thank you!" assert.ShouldEqual "Yma" Format 123}
  }
  {
    description ⇐ "format large number 972 ending in nd even though it is a multiple of 12"
    Test ⇐ {𝕊 ·: "Elias, you are the 972nd customer we serve today. Thank you!" assert.ShouldEqual "Elias" Format 972}
  }
⟩
