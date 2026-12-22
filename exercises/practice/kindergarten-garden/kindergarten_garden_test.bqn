⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Plants⟩ ← •Import "kindergarten_garden.bqn"

suite ⇐ ⟨
  {
    description ⇐ "garden with single student"
    Test ⇐ {𝕊 ·: ⟨"radishes", "clover", "grass", "grass"⟩ assert.ShouldEqual ("RC"∾(@+⟨10⟩)∾"GG") Plants "Alice"}
  }
  {
    description ⇐ "different garden with single student"
    Test ⇐ {𝕊 ·: ⟨"violets", "clover", "radishes", "clover"⟩ assert.ShouldEqual ("VC"∾(@+⟨10⟩)∾"RC") Plants "Alice"}
  }
  {
    description ⇐ "garden with two students"
    Test ⇐ {𝕊 ·: ⟨"clover", "grass", "radishes", "clover"⟩ assert.ShouldEqual ("VVCG"∾(@+⟨10⟩)∾"VVRC") Plants "Bob"}
  }
  {
    description ⇐ "second student's garden"
    Test ⇐ {𝕊 ·: ⟨"clover", "clover", "clover", "clover"⟩ assert.ShouldEqual ("VVCCGG"∾(@+⟨10⟩)∾"VVCCGG") Plants "Bob"}
  }
  {
    description ⇐ "third student's garden"
    Test ⇐ {𝕊 ·: ⟨"grass", "grass", "grass", "grass"⟩ assert.ShouldEqual ("VVCCGG"∾(@+⟨10⟩)∾"VVCCGG") Plants "Charlie"}
  }
  {
    description ⇐ "for Alice, first student's garden"
    Test ⇐ {𝕊 ·: ⟨"violets", "radishes", "violets", "radishes"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Alice"}
  }
  {
    description ⇐ "for Bob, second student's garden"
    Test ⇐ {𝕊 ·: ⟨"clover", "grass", "clover", "clover"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Bob"}
  }
  {
    description ⇐ "for Charlie"
    Test ⇐ {𝕊 ·: ⟨"violets", "violets", "clover", "grass"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Charlie"}
  }
  {
    description ⇐ "for David"
    Test ⇐ {𝕊 ·: ⟨"radishes", "violets", "clover", "radishes"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "David"}
  }
  {
    description ⇐ "for Eve"
    Test ⇐ {𝕊 ·: ⟨"clover", "grass", "radishes", "grass"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Eve"}
  }
  {
    description ⇐ "for Fred"
    Test ⇐ {𝕊 ·: ⟨"grass", "clover", "violets", "clover"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Fred"}
  }
  {
    description ⇐ "for Ginny"
    Test ⇐ {𝕊 ·: ⟨"clover", "grass", "grass", "clover"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Ginny"}
  }
  {
    description ⇐ "for Harriet"
    Test ⇐ {𝕊 ·: ⟨"violets", "radishes", "radishes", "violets"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Harriet"}
  }
  {
    description ⇐ "for Ileana"
    Test ⇐ {𝕊 ·: ⟨"grass", "clover", "violets", "clover"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Ileana"}
  }
  {
    description ⇐ "for Joseph"
    Test ⇐ {𝕊 ·: ⟨"violets", "clover", "violets", "grass"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Joseph"}
  }
  {
    description ⇐ "for Kincaid, second to last student's garden"
    Test ⇐ {𝕊 ·: ⟨"grass", "clover", "clover", "grass"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Kincaid"}
  }
  {
    description ⇐ "for Larry, last student's garden"
    Test ⇐ {𝕊 ·: ⟨"grass", "violets", "clover", "violets"⟩ assert.ShouldEqual ("VRCGVVRVCGGCCGVRGCVCGCGV"∾(@+⟨10⟩)∾"VRCCCGCRRGVCGCRVVCVGCGCV") Plants "Larry"}
  }
⟩
