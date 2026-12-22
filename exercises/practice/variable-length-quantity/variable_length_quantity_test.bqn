⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Encode, Decode⟩ ← •Import "variable_length_quantity.bqn"

suite ⇐ ⟨
  {
    description ⇐ "encode: zero"
    Test ⇐ {𝕊 ·: ⟨0⟩ assert.ShouldEqual Encode ⟨0⟩}
  }
  {
    description ⇐ "encode: arbitrary single byte"
    Test ⇐ {𝕊 ·: ⟨64⟩ assert.ShouldEqual Encode ⟨64⟩}
  }
  {
    description ⇐ "encode: asymmetric single byte"
    Test ⇐ {𝕊 ·: ⟨83⟩ assert.ShouldEqual Encode ⟨83⟩}
  }
  {
    description ⇐ "encode: largest single byte"
    Test ⇐ {𝕊 ·: ⟨127⟩ assert.ShouldEqual Encode ⟨127⟩}
  }
  {
    description ⇐ "encode: smallest double byte"
    Test ⇐ {𝕊 ·: 129‿0 assert.ShouldEqual Encode ⟨128⟩}
  }
  {
    description ⇐ "encode: arbitrary double byte"
    Test ⇐ {𝕊 ·: 192‿0 assert.ShouldEqual Encode ⟨8192⟩}
  }
  {
    description ⇐ "encode: asymmetric double byte"
    Test ⇐ {𝕊 ·: 129‿45 assert.ShouldEqual Encode ⟨173⟩}
  }
  {
    description ⇐ "encode: largest double byte"
    Test ⇐ {𝕊 ·: 255‿127 assert.ShouldEqual Encode ⟨16383⟩}
  }
  {
    description ⇐ "encode: smallest triple byte"
    Test ⇐ {𝕊 ·: 129‿128‿0 assert.ShouldEqual Encode ⟨16384⟩}
  }
  {
    description ⇐ "encode: arbitrary triple byte"
    Test ⇐ {𝕊 ·: 192‿128‿0 assert.ShouldEqual Encode ⟨1048576⟩}
  }
  {
    description ⇐ "encode: asymmetric triple byte"
    Test ⇐ {𝕊 ·: 135‿171‿28 assert.ShouldEqual Encode ⟨120220⟩}
  }
  {
    description ⇐ "encode: largest triple byte"
    Test ⇐ {𝕊 ·: 255‿255‿127 assert.ShouldEqual Encode ⟨2097151⟩}
  }
  {
    description ⇐ "encode: smallest quadruple byte"
    Test ⇐ {𝕊 ·: 129‿128‿128‿0 assert.ShouldEqual Encode ⟨2097152⟩}
  }
  {
    description ⇐ "encode: arbitrary quadruple byte"
    Test ⇐ {𝕊 ·: 192‿128‿128‿0 assert.ShouldEqual Encode ⟨134217728⟩}
  }
  {
    description ⇐ "encode: asymmetric quadruple byte"
    Test ⇐ {𝕊 ·: 129‿213‿238‿4 assert.ShouldEqual Encode ⟨3503876⟩}
  }
  {
    description ⇐ "encode: largest quadruple byte"
    Test ⇐ {𝕊 ·: 255‿255‿255‿127 assert.ShouldEqual Encode ⟨268435455⟩}
  }
  {
    description ⇐ "encode: smallest quintuple byte"
    Test ⇐ {𝕊 ·: 129‿128‿128‿128‿0 assert.ShouldEqual Encode ⟨268435456⟩}
  }
  {
    description ⇐ "encode: arbitrary quintuple byte"
    Test ⇐ {𝕊 ·: 143‿248‿128‿128‿0 assert.ShouldEqual Encode ⟨4278190080⟩}
  }
  {
    description ⇐ "encode: asymmetric quintuple byte"
    Test ⇐ {𝕊 ·: 136‿179‿149‿194‿5 assert.ShouldEqual Encode ⟨2254790917⟩}
  }
  {
    description ⇐ "encode: maximum 32-bit integer input"
    Test ⇐ {𝕊 ·: 143‿255‿255‿255‿127 assert.ShouldEqual Encode ⟨4294967295⟩}
  }
  {
    description ⇐ "encode: two single-byte values"
    Test ⇐ {𝕊 ·: 64‿127 assert.ShouldEqual Encode 64‿127}
  }
  {
    description ⇐ "encode: two multi-byte values"
    Test ⇐ {𝕊 ·: 129‿128‿0‿200‿232‿86 assert.ShouldEqual Encode 16384‿1193046}
  }
  {
    description ⇐ "encode: many multi-byte values"
    Test ⇐ {𝕊 ·: 192‿0‿200‿232‿86‿255‿255‿255‿127‿0‿255‿127‿129‿128‿0 assert.ShouldEqual Encode 8192‿1193046‿268435455‿0‿16383‿16384}
  }
  {
    description ⇐ "decode: one byte"
    Test ⇐ {𝕊 ·: ⟨127⟩ assert.ShouldEqual Decode ⟨127⟩}
  }
  {
    description ⇐ "decode: two bytes"
    Test ⇐ {𝕊 ·: ⟨8192⟩ assert.ShouldEqual Decode 192‿0}
  }
  {
    description ⇐ "decode: three bytes"
    Test ⇐ {𝕊 ·: ⟨2097151⟩ assert.ShouldEqual Decode 255‿255‿127}
  }
  {
    description ⇐ "decode: four bytes"
    Test ⇐ {𝕊 ·: ⟨2097152⟩ assert.ShouldEqual Decode 129‿128‿128‿0}
  }
  {
    description ⇐ "decode: maximum 32-bit integer"
    Test ⇐ {𝕊 ·: ⟨4294967295⟩ assert.ShouldEqual Decode 143‿255‿255‿255‿127}
  }
  {
    description ⇐ "decode: incomplete sequence causes error"
    Test ⇐ {𝕊 ·: Decode assert._shouldFailWith_ "incomplete sequence" ⟨255⟩}
  }
  {
    description ⇐ "decode: incomplete sequence causes error, even if value is zero"
    Test ⇐ {𝕊 ·: Decode assert._shouldFailWith_ "incomplete sequence" ⟨128⟩}
  }
  {
    description ⇐ "decode: multiple values"
    Test ⇐ {𝕊 ·: 8192‿1193046‿268435455‿0‿16383‿16384 assert.ShouldEqual Decode 192‿0‿200‿232‿86‿255‿255‿255‿127‿0‿255‿127‿129‿128‿0}
  }
⟩
