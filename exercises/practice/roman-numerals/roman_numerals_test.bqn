⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Roman⟩ ← •Import "roman_numerals.bqn"

suite ⇐ ⟨
  {
    description ⇐ "1 is I"
    Test ⇐ {𝕊 ·: "I" assert.ShouldEqual Roman 1}
  }
  {
    description ⇐ "2 is II"
    Test ⇐ {𝕊 ·: "II" assert.ShouldEqual Roman 2}
  }
  {
    description ⇐ "3 is III"
    Test ⇐ {𝕊 ·: "III" assert.ShouldEqual Roman 3}
  }
  {
    description ⇐ "4 is IV"
    Test ⇐ {𝕊 ·: "IV" assert.ShouldEqual Roman 4}
  }
  {
    description ⇐ "5 is V"
    Test ⇐ {𝕊 ·: "V" assert.ShouldEqual Roman 5}
  }
  {
    description ⇐ "6 is VI"
    Test ⇐ {𝕊 ·: "VI" assert.ShouldEqual Roman 6}
  }
  {
    description ⇐ "9 is IX"
    Test ⇐ {𝕊 ·: "IX" assert.ShouldEqual Roman 9}
  }
  {
    description ⇐ "16 is XVI"
    Test ⇐ {𝕊 ·: "XVI" assert.ShouldEqual Roman 16}
  }
  {
    description ⇐ "27 is XXVII"
    Test ⇐ {𝕊 ·: "XXVII" assert.ShouldEqual Roman 27}
  }
  {
    description ⇐ "48 is XLVIII"
    Test ⇐ {𝕊 ·: "XLVIII" assert.ShouldEqual Roman 48}
  }
  {
    description ⇐ "49 is XLIX"
    Test ⇐ {𝕊 ·: "XLIX" assert.ShouldEqual Roman 49}
  }
  {
    description ⇐ "59 is LIX"
    Test ⇐ {𝕊 ·: "LIX" assert.ShouldEqual Roman 59}
  }
  {
    description ⇐ "66 is LXVI"
    Test ⇐ {𝕊 ·: "LXVI" assert.ShouldEqual Roman 66}
  }
  {
    description ⇐ "93 is XCIII"
    Test ⇐ {𝕊 ·: "XCIII" assert.ShouldEqual Roman 93}
  }
  {
    description ⇐ "141 is CXLI"
    Test ⇐ {𝕊 ·: "CXLI" assert.ShouldEqual Roman 141}
  }
  {
    description ⇐ "163 is CLXIII"
    Test ⇐ {𝕊 ·: "CLXIII" assert.ShouldEqual Roman 163}
  }
  {
    description ⇐ "166 is CLXVI"
    Test ⇐ {𝕊 ·: "CLXVI" assert.ShouldEqual Roman 166}
  }
  {
    description ⇐ "402 is CDII"
    Test ⇐ {𝕊 ·: "CDII" assert.ShouldEqual Roman 402}
  }
  {
    description ⇐ "575 is DLXXV"
    Test ⇐ {𝕊 ·: "DLXXV" assert.ShouldEqual Roman 575}
  }
  {
    description ⇐ "666 is DCLXVI"
    Test ⇐ {𝕊 ·: "DCLXVI" assert.ShouldEqual Roman 666}
  }
  {
    description ⇐ "911 is CMXI"
    Test ⇐ {𝕊 ·: "CMXI" assert.ShouldEqual Roman 911}
  }
  {
    description ⇐ "1024 is MXXIV"
    Test ⇐ {𝕊 ·: "MXXIV" assert.ShouldEqual Roman 1024}
  }
  {
    description ⇐ "1666 is MDCLXVI"
    Test ⇐ {𝕊 ·: "MDCLXVI" assert.ShouldEqual Roman 1666}
  }
  {
    description ⇐ "3000 is MMM"
    Test ⇐ {𝕊 ·: "MMM" assert.ShouldEqual Roman 3000}
  }
  {
    description ⇐ "3001 is MMMI"
    Test ⇐ {𝕊 ·: "MMMI" assert.ShouldEqual Roman 3001}
  }
  {
    description ⇐ "3888 is MMMDCCCLXXXVIII"
    Test ⇐ {𝕊 ·: "MMMDCCCLXXXVIII" assert.ShouldEqual Roman 3888}
  }
  {
    description ⇐ "3999 is MMMCMXCIX"
    Test ⇐ {𝕊 ·: "MMMCMXCIX" assert.ShouldEqual Roman 3999}
  }
⟩
