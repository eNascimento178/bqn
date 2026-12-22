⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Is_isogram⟩ ← •Import "isogram.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty string"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_isogram ""}
  }
  {
    description ⇐ "isogram with only lower case characters"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_isogram "isogram"}
  }
  {
    description ⇐ "word with one duplicated character"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "eleven"}
  }
  {
    description ⇐ "word with one duplicated character from the end of the alphabet"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "zzyzx"}
  }
  {
    description ⇐ "longest reported english isogram"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_isogram "subdermatoglyphic"}
  }
  {
    description ⇐ "word with duplicated character in mixed case"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "Alphabet"}
  }
  {
    description ⇐ "word with duplicated character in mixed case, lowercase first"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "alphAbet"}
  }
  {
    description ⇐ "hypothetical isogrammic word with hyphen"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_isogram "thumbscrew-japingly"}
  }
  {
    description ⇐ "hypothetical word with duplicated character following hyphen"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "thumbscrew-jappingly"}
  }
  {
    description ⇐ "isogram with duplicated hyphen"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_isogram "six-year-old"}
  }
  {
    description ⇐ "made-up name that is an isogram"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Is_isogram "Emily Jung Schwartzkopf"}
  }
  {
    description ⇐ "duplicated character in the middle"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "accentor"}
  }
  {
    description ⇐ "same first and last characters"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "angola"}
  }
  {
    description ⇐ "word with duplicated character and with two hyphens"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Is_isogram "up-to-date"}
  }
⟩
