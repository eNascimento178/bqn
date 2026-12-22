⟨Transmit_sequence, Decode_message⟩ ← •Import "intergalactic_transmission.bqn"

"transmitSequence: empty message"                             ! ⟨⟩ ≡ Transmit_sequence ⟨⟩
"transmitSequence: 0x00 is transmitted as 0x0000"             ! 0‿0 ≡ Transmit_sequence ⟨0⟩
"transmitSequence: 0x02 is transmitted as 0x0300"             ! 3‿0 ≡ Transmit_sequence ⟨2⟩
"transmitSequence: 0x06 is transmitted as 0x0600"             ! 6‿0 ≡ Transmit_sequence ⟨6⟩
"transmitSequence: 0x05 is transmitted as 0x0581"             ! 5‿129 ≡ Transmit_sequence ⟨5⟩
"transmitSequence: 0x29 is transmitted as 0x2881"             ! 40‿129 ≡ Transmit_sequence ⟨41⟩
"transmitSequence: 0xc001c0de is transmitted as 0xc000711be1" ! 192‿0‿113‿27‿225 ≡ Transmit_sequence 192‿1‿192‿222
"transmitSequence: six byte message"                          ! 71‿184‿153‿172‿23‿160‿132 ≡ Transmit_sequence 71‿114‿101‿97‿116‿33
"transmitSequence: seven byte message"                        ! 71‿184‿153‿172‿23‿160‿197‿66 ≡ Transmit_sequence 71‿114‿101‿97‿116‿49‿33
"transmitSequence: eight byte message"                        ! 192‿0‿68‿102‿125‿6‿120‿66‿33‿129 ≡ Transmit_sequence 192‿1‿19‿55‿192‿222‿33‿33
"transmitSequence: twenty byte message"                       ! 68‿189‿24‿175‿39‿27‿165‿231‿108‿144‿27‿46‿51‿3‿132‿238‿101‿184‿219‿237‿215‿40‿132 ≡ Transmit_sequence 69‿120‿101‿114‿99‿105‿115‿109‿32‿105‿115‿32‿97‿119‿101‿115‿111‿109‿101‿33
"decodeMessage: empty message"                                ! ⟨⟩ ≡ Decode_message ⟨⟩
"decodeMessage: zero message"                                 ! ⟨0⟩ ≡ Decode_message 0‿0
"decodeMessage: 0x0300 is decoded to 0x02"                    ! ⟨2⟩ ≡ Decode_message 3‿0
"decodeMessage: 0x0581 is decoded to 0x05"                    ! ⟨5⟩ ≡ Decode_message 5‿129
"decodeMessage: 0x2881 is decoded to 0x29"                    ! ⟨41⟩ ≡ Decode_message 40‿129
"decodeMessage: first byte has wrong parity"                  ! 0∘Decode_message⎊1 7‿0
"decodeMessage: second byte has wrong parity"                 ! 0∘Decode_message⎊1 3‿104
"decodeMessage: 0xcf4b00 is decoded to 0xce94"                ! 206‿148 ≡ Decode_message 207‿75‿0
"decodeMessage: 0xe2566500 is decoded to 0xe2ad90"            ! 226‿173‿144 ≡ Decode_message 226‿86‿101‿0
"decodeMessage: six byte message"                             ! 71‿114‿101‿97‿116‿33 ≡ Decode_message 71‿184‿153‿172‿23‿160‿132
"decodeMessage: seven byte message"                           ! 71‿114‿101‿97‿116‿49‿33 ≡ Decode_message 71‿184‿153‿172‿23‿160‿197‿66
"decodeMessage: last byte has wrong parity"                   ! 0∘Decode_message⎊1 71‿184‿153‿172‿23‿160‿197‿67
"decodeMessage: eight byte message"                           ! 192‿1‿19‿55‿192‿222‿33‿33 ≡ Decode_message 192‿0‿68‿102‿125‿6‿120‿66‿33‿129
"decodeMessage: twenty byte message"                          ! 69‿120‿101‿114‿99‿105‿115‿109‿32‿105‿115‿32‿97‿119‿101‿115‿111‿109‿101‿33 ≡ Decode_message 68‿189‿24‿175‿39‿27‿165‿231‿108‿144‿27‿46‿51‿3‿132‿238‿101‿184‿219‿237‿215‿40‿132
"decodeMessage: wrong parity on 16th byte"                    ! 0∘Decode_message⎊1 68‿189‿24‿175‿39‿27‿165‿231‿108‿144‿27‿46‿51‿3‿132‿239‿101‿184‿219‿237‿215‿40‿132

•Out "All tests passed"
