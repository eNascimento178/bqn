⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Abbreviate⟩ ← •Import "acronym.bqn"

suite ⇐ ⟨
  {
    description ⇐ "basic"
    Test ⇐ {𝕊 ·: "PNG" assert.ShouldEqual Abbreviate "Portable Network Graphics"}
  }
  {
    description ⇐ "lowercase words"
    Test ⇐ {𝕊 ·: "ROR" assert.ShouldEqual Abbreviate "Ruby on Rails"}
  }
  {
    description ⇐ "punctuation"
    Test ⇐ {𝕊 ·: "FIFO" assert.ShouldEqual Abbreviate "First In, First Out"}
  }
  {
    description ⇐ "all caps word"
    Test ⇐ {𝕊 ·: "GIMP" assert.ShouldEqual Abbreviate "GNU Image Manipulation Program"}
  }
  {
    description ⇐ "punctuation without whitespace"
    Test ⇐ {𝕊 ·: "CMOS" assert.ShouldEqual Abbreviate "Complementary metal-oxide semiconductor"}
  }
  {
    description ⇐ "very long abbreviation"
    Test ⇐ {𝕊 ·: "ROTFLSHTMDCOALM" assert.ShouldEqual Abbreviate "Rolling On The Floor Laughing So Hard That My Dogs Came Over And Licked Me"}
  }
  {
    description ⇐ "consecutive delimiters"
    Test ⇐ {𝕊 ·: "SIMUFTA" assert.ShouldEqual Abbreviate "Something - I made up from thin air"}
  }
  {
    description ⇐ "apostrophes"
    Test ⇐ {𝕊 ·: "HC" assert.ShouldEqual Abbreviate "Halley's Comet"}
  }
  {
    description ⇐ "underscore emphasis"
    Test ⇐ {𝕊 ·: "TRNT" assert.ShouldEqual Abbreviate "The Road _Not_ Taken"}
  }
⟩
