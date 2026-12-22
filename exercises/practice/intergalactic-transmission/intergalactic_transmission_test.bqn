⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Transmit_sequence, Decode_message⟩ ← •Import "intergalactic_transmission.bqn"

suite ⇐ ⟨
  {
    description ⇐ "transmitSequence: empty message"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Transmit_sequence ⟨⟩}
  }
  {
    description ⇐ "transmitSequence: 0x00 is transmitted as 0x0000"
    Test ⇐ {𝕊 ·: 0‿0 assert.ShouldEqual Transmit_sequence ⟨0⟩}
  }
  {
    description ⇐ "transmitSequence: 0x02 is transmitted as 0x0300"
    Test ⇐ {𝕊 ·: 3‿0 assert.ShouldEqual Transmit_sequence ⟨2⟩}
  }
  {
    description ⇐ "transmitSequence: 0x06 is transmitted as 0x0600"
    Test ⇐ {𝕊 ·: 6‿0 assert.ShouldEqual Transmit_sequence ⟨6⟩}
  }
  {
    description ⇐ "transmitSequence: 0x05 is transmitted as 0x0581"
    Test ⇐ {𝕊 ·: 5‿129 assert.ShouldEqual Transmit_sequence ⟨5⟩}
  }
  {
    description ⇐ "transmitSequence: 0x29 is transmitted as 0x2881"
    Test ⇐ {𝕊 ·: 40‿129 assert.ShouldEqual Transmit_sequence ⟨41⟩}
  }
  {
    description ⇐ "transmitSequence: 0xc001c0de is transmitted as 0xc000711be1"
    Test ⇐ {𝕊 ·: 192‿0‿113‿27‿225 assert.ShouldEqual Transmit_sequence 192‿1‿192‿222}
  }
  {
    description ⇐ "transmitSequence: six byte message"
    Test ⇐ {𝕊 ·: 71‿184‿153‿172‿23‿160‿132 assert.ShouldEqual Transmit_sequence 71‿114‿101‿97‿116‿33}
  }
  {
    description ⇐ "transmitSequence: seven byte message"
    Test ⇐ {𝕊 ·: 71‿184‿153‿172‿23‿160‿197‿66 assert.ShouldEqual Transmit_sequence 71‿114‿101‿97‿116‿49‿33}
  }
  {
    description ⇐ "transmitSequence: eight byte message"
    Test ⇐ {𝕊 ·: 192‿0‿68‿102‿125‿6‿120‿66‿33‿129 assert.ShouldEqual Transmit_sequence 192‿1‿19‿55‿192‿222‿33‿33}
  }
  {
    description ⇐ "transmitSequence: twenty byte message"
    Test ⇐ {𝕊 ·: 68‿189‿24‿175‿39‿27‿165‿231‿108‿144‿27‿46‿51‿3‿132‿238‿101‿184‿219‿237‿215‿40‿132 assert.ShouldEqual Transmit_sequence 69‿120‿101‿114‿99‿105‿115‿109‿32‿105‿115‿32‿97‿119‿101‿115‿111‿109‿101‿33}
  }
  {
    description ⇐ "decodeMessage: empty message"
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual Decode_message ⟨⟩}
  }
  {
    description ⇐ "decodeMessage: zero message"
    Test ⇐ {𝕊 ·: ⟨0⟩ assert.ShouldEqual Decode_message 0‿0}
  }
  {
    description ⇐ "decodeMessage: 0x0300 is decoded to 0x02"
    Test ⇐ {𝕊 ·: ⟨2⟩ assert.ShouldEqual Decode_message 3‿0}
  }
  {
    description ⇐ "decodeMessage: 0x0581 is decoded to 0x05"
    Test ⇐ {𝕊 ·: ⟨5⟩ assert.ShouldEqual Decode_message 5‿129}
  }
  {
    description ⇐ "decodeMessage: 0x2881 is decoded to 0x29"
    Test ⇐ {𝕊 ·: ⟨41⟩ assert.ShouldEqual Decode_message 40‿129}
  }
  {
    description ⇐ "decodeMessage: first byte has wrong parity"
    Test ⇐ {𝕊 ·: Decode_message assert._shouldFailWith_ "wrong parity" 7‿0}
  }
  {
    description ⇐ "decodeMessage: second byte has wrong parity"
    Test ⇐ {𝕊 ·: Decode_message assert._shouldFailWith_ "wrong parity" 3‿104}
  }
  {
    description ⇐ "decodeMessage: 0xcf4b00 is decoded to 0xce94"
    Test ⇐ {𝕊 ·: 206‿148 assert.ShouldEqual Decode_message 207‿75‿0}
  }
  {
    description ⇐ "decodeMessage: 0xe2566500 is decoded to 0xe2ad90"
    Test ⇐ {𝕊 ·: 226‿173‿144 assert.ShouldEqual Decode_message 226‿86‿101‿0}
  }
  {
    description ⇐ "decodeMessage: six byte message"
    Test ⇐ {𝕊 ·: 71‿114‿101‿97‿116‿33 assert.ShouldEqual Decode_message 71‿184‿153‿172‿23‿160‿132}
  }
  {
    description ⇐ "decodeMessage: seven byte message"
    Test ⇐ {𝕊 ·: 71‿114‿101‿97‿116‿49‿33 assert.ShouldEqual Decode_message 71‿184‿153‿172‿23‿160‿197‿66}
  }
  {
    description ⇐ "decodeMessage: last byte has wrong parity"
    Test ⇐ {𝕊 ·: Decode_message assert._shouldFailWith_ "wrong parity" 71‿184‿153‿172‿23‿160‿197‿67}
  }
  {
    description ⇐ "decodeMessage: eight byte message"
    Test ⇐ {𝕊 ·: 192‿1‿19‿55‿192‿222‿33‿33 assert.ShouldEqual Decode_message 192‿0‿68‿102‿125‿6‿120‿66‿33‿129}
  }
  {
    description ⇐ "decodeMessage: twenty byte message"
    Test ⇐ {𝕊 ·: 69‿120‿101‿114‿99‿105‿115‿109‿32‿105‿115‿32‿97‿119‿101‿115‿111‿109‿101‿33 assert.ShouldEqual Decode_message 68‿189‿24‿175‿39‿27‿165‿231‿108‿144‿27‿46‿51‿3‿132‿238‿101‿184‿219‿237‿215‿40‿132}
  }
  {
    description ⇐ "decodeMessage: wrong parity on 16th byte"
    Test ⇐ {𝕊 ·: Decode_message assert._shouldFailWith_ "wrong parity" 68‿189‿24‿175‿39‿27‿165‿231‿108‿144‿27‿46‿51‿3‿132‿239‿101‿184‿219‿237‿215‿40‿132}
  }
⟩
