⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Annotate⟩ ← •Import "flower_field.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no rows"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Annotate ⟨⟩}
  }
  {
    description ⇐ "no columns"
    Test ⇐ {𝕊 ·: ⟨""⟩ assert.ShouldEqual Annotate ⟨""⟩}
  }
  {
    description ⇐ "no flowers"
    Test ⇐ {𝕊 ·: ⟨"   ", "   ", "   "⟩ assert.ShouldEqual Annotate ⟨"   ", "   ", "   "⟩}
  }
  {
    description ⇐ "garden full of flowers"
    Test ⇐ {𝕊 ·: ⟨"***", "***", "***"⟩ assert.ShouldEqual Annotate ⟨"***", "***", "***"⟩}
  }
  {
    description ⇐ "flower surrounded by spaces"
    Test ⇐ {𝕊 ·: ⟨"111", "1*1", "111"⟩ assert.ShouldEqual Annotate ⟨"   ", " * ", "   "⟩}
  }
  {
    description ⇐ "space surrounded by flowers"
    Test ⇐ {𝕊 ·: ⟨"***", "*8*", "***"⟩ assert.ShouldEqual Annotate ⟨"***", "* *", "***"⟩}
  }
  {
    description ⇐ "horizontal line"
    Test ⇐ {𝕊 ·: ⟨"1*2*1"⟩ assert.ShouldEqual Annotate ⟨" * * "⟩}
  }
  {
    description ⇐ "horizontal line, flowers at edges"
    Test ⇐ {𝕊 ·: ⟨"*1 1*"⟩ assert.ShouldEqual Annotate ⟨"*   *"⟩}
  }
  {
    description ⇐ "vertical line"
    Test ⇐ {𝕊 ·: ⟨"1", "*", "2", "*", "1"⟩ assert.ShouldEqual Annotate ⟨" ", "*", " ", "*", " "⟩}
  }
  {
    description ⇐ "vertical line, flowers at edges"
    Test ⇐ {𝕊 ·: ⟨"*", "1", " ", "1", "*"⟩ assert.ShouldEqual Annotate ⟨"*", " ", " ", " ", "*"⟩}
  }
  {
    description ⇐ "cross"
    Test ⇐ {𝕊 ·: ⟨" 2*2 ", "25*52", "*****", "25*52", " 2*2 "⟩ assert.ShouldEqual Annotate ⟨"  *  ", "  *  ", "*****", "  *  ", "  *  "⟩}
  }
  {
    description ⇐ "large garden"
    Test ⇐ {𝕊 ·: ⟨"1*22*1", "12*322", " 123*2", "112*4*", "1*22*2", "111111"⟩ assert.ShouldEqual Annotate ⟨" *  * ", "  *   ", "    * ", "   * *", " *  * ", "      "⟩}
  }
  {
    description ⇐ "multiple adjacent flowers"
    Test ⇐ {𝕊 ·: ⟨"1**1"⟩ assert.ShouldEqual Annotate ⟨" ** "⟩}
  }
⟩
