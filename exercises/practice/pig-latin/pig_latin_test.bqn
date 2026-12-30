⟨assert⟩ ← •Import "unittest.bqn"
⟨Translate⟩ ← •Import "pig_latin.bqn"

suite ⇐ ⟨
  {
    description ⇐ "word beginning with a"
    Test ⇐ {𝕊 ·: "appleay" assert.ShouldEqual Translate "apple"}
  }
  {
    description ⇐ "word beginning with e"
    Test ⇐ {𝕊 ·: "earay" assert.ShouldEqual Translate "ear"}
  }
  {
    description ⇐ "word beginning with i"
    Test ⇐ {𝕊 ·: "iglooay" assert.ShouldEqual Translate "igloo"}
  }
  {
    description ⇐ "word beginning with o"
    Test ⇐ {𝕊 ·: "objectay" assert.ShouldEqual Translate "object"}
  }
  {
    description ⇐ "word beginning with u"
    Test ⇐ {𝕊 ·: "underay" assert.ShouldEqual Translate "under"}
  }
  {
    description ⇐ "word beginning with a vowel and followed by a qu"
    Test ⇐ {𝕊 ·: "equalay" assert.ShouldEqual Translate "equal"}
  }
  {
    description ⇐ "word beginning with p"
    Test ⇐ {𝕊 ·: "igpay" assert.ShouldEqual Translate "pig"}
  }
  {
    description ⇐ "word beginning with k"
    Test ⇐ {𝕊 ·: "oalakay" assert.ShouldEqual Translate "koala"}
  }
  {
    description ⇐ "word beginning with x"
    Test ⇐ {𝕊 ·: "enonxay" assert.ShouldEqual Translate "xenon"}
  }
  {
    description ⇐ "word beginning with q without a following u"
    Test ⇐ {𝕊 ·: "atqay" assert.ShouldEqual Translate "qat"}
  }
  {
    description ⇐ "word beginning with consonant and vowel containing qu"
    Test ⇐ {𝕊 ·: "iquidlay" assert.ShouldEqual Translate "liquid"}
  }
  {
    description ⇐ "word beginning with ch"
    Test ⇐ {𝕊 ·: "airchay" assert.ShouldEqual Translate "chair"}
  }
  {
    description ⇐ "word beginning with qu"
    Test ⇐ {𝕊 ·: "eenquay" assert.ShouldEqual Translate "queen"}
  }
  {
    description ⇐ "word beginning with qu and a preceding consonant"
    Test ⇐ {𝕊 ·: "aresquay" assert.ShouldEqual Translate "square"}
  }
  {
    description ⇐ "word beginning with th"
    Test ⇐ {𝕊 ·: "erapythay" assert.ShouldEqual Translate "therapy"}
  }
  {
    description ⇐ "word beginning with thr"
    Test ⇐ {𝕊 ·: "ushthray" assert.ShouldEqual Translate "thrush"}
  }
  {
    description ⇐ "word beginning with sch"
    Test ⇐ {𝕊 ·: "oolschay" assert.ShouldEqual Translate "school"}
  }
  {
    description ⇐ "word beginning with yt"
    Test ⇐ {𝕊 ·: "yttriaay" assert.ShouldEqual Translate "yttria"}
  }
  {
    description ⇐ "word beginning with xr"
    Test ⇐ {𝕊 ·: "xrayay" assert.ShouldEqual Translate "xray"}
  }
  {
    description ⇐ "y is treated like a consonant at the beginning of a word"
    Test ⇐ {𝕊 ·: "ellowyay" assert.ShouldEqual Translate "yellow"}
  }
  {
    description ⇐ "y is treated like a vowel at the end of a consonant cluster"
    Test ⇐ {𝕊 ·: "ythmrhay" assert.ShouldEqual Translate "rhythm"}
  }
  {
    description ⇐ "y as second letter in two letter word"
    Test ⇐ {𝕊 ·: "ymay" assert.ShouldEqual Translate "my"}
  }
  {
    description ⇐ "a whole phrase"
    Test ⇐ {𝕊 ·: "ywhay oday idssquay enjoyay xraysay" assert.ShouldEqual Translate "why do squids enjoy xrays"}
  }
⟩
