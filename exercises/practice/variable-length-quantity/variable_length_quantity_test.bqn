⟨Encode, Decode⟩ ← •Import "variable_length_quantity.bqn"

"encode: zero"                                                    ! ⟨0⟩ ≡ Encode ⟨0⟩
"encode: arbitrary single byte"                                   ! ⟨64⟩ ≡ Encode ⟨64⟩
"encode: asymmetric single byte"                                  ! ⟨83⟩ ≡ Encode ⟨83⟩
"encode: largest single byte"                                     ! ⟨127⟩ ≡ Encode ⟨127⟩
"encode: smallest double byte"                                    ! 129‿0 ≡ Encode ⟨128⟩
"encode: arbitrary double byte"                                   ! 192‿0 ≡ Encode ⟨8192⟩
"encode: asymmetric double byte"                                  ! 129‿45 ≡ Encode ⟨173⟩
"encode: largest double byte"                                     ! 255‿127 ≡ Encode ⟨16383⟩
"encode: smallest triple byte"                                    ! 129‿128‿0 ≡ Encode ⟨16384⟩
"encode: arbitrary triple byte"                                   ! 192‿128‿0 ≡ Encode ⟨1048576⟩
"encode: asymmetric triple byte"                                  ! 135‿171‿28 ≡ Encode ⟨120220⟩
"encode: largest triple byte"                                     ! 255‿255‿127 ≡ Encode ⟨2097151⟩
"encode: smallest quadruple byte"                                 ! 129‿128‿128‿0 ≡ Encode ⟨2097152⟩
"encode: arbitrary quadruple byte"                                ! 192‿128‿128‿0 ≡ Encode ⟨134217728⟩
"encode: asymmetric quadruple byte"                               ! 129‿213‿238‿4 ≡ Encode ⟨3503876⟩
"encode: largest quadruple byte"                                  ! 255‿255‿255‿127 ≡ Encode ⟨268435455⟩
"encode: smallest quintuple byte"                                 ! 129‿128‿128‿128‿0 ≡ Encode ⟨268435456⟩
"encode: arbitrary quintuple byte"                                ! 143‿248‿128‿128‿0 ≡ Encode ⟨4278190080⟩
"encode: asymmetric quintuple byte"                               ! 136‿179‿149‿194‿5 ≡ Encode ⟨2254790917⟩
"encode: maximum 32-bit integer input"                            ! 143‿255‿255‿255‿127 ≡ Encode ⟨4294967295⟩
"encode: two single-byte values"                                  ! 64‿127 ≡ Encode 64‿127
"encode: two multi-byte values"                                   ! 129‿128‿0‿200‿232‿86 ≡ Encode 16384‿1193046
"encode: many multi-byte values"                                  ! 192‿0‿200‿232‿86‿255‿255‿255‿127‿0‿255‿127‿129‿128‿0 ≡ Encode 8192‿1193046‿268435455‿0‿16383‿16384
"decode: one byte"                                                ! ⟨127⟩ ≡ Decode ⟨127⟩
"decode: two bytes"                                               ! ⟨8192⟩ ≡ Decode 192‿0
"decode: three bytes"                                             ! ⟨2097151⟩ ≡ Decode 255‿255‿127
"decode: four bytes"                                              ! ⟨2097152⟩ ≡ Decode 129‿128‿128‿0
"decode: maximum 32-bit integer"                                  ! ⟨4294967295⟩ ≡ Decode 143‿255‿255‿255‿127
"decode: incomplete sequence causes error"                        ! 0∘Decode⎊1 ⟨255⟩
"decode: incomplete sequence causes error, even if value is zero" ! 0∘Decode⎊1 ⟨128⟩
"decode: multiple values"                                         ! 8192‿1193046‿268435455‿0‿16383‿16384 ≡ Decode 192‿0‿200‿232‿86‿255‿255‿255‿127‿0‿255‿127‿129‿128‿0

•Out "All tests passed"
