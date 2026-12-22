⟨Evaluate⟩ ← •Import "forth.bqn"

"numbers just get pushed onto the stack"                              ! 1‿2‿3‿4‿5 ≡ Evaluate ⟨"1 2 3 4 5"⟩
"pushes negative numbers onto the stack"                              ! ¯1‿¯2‿¯3‿¯4‿¯5 ≡ Evaluate ⟨"-1 -2 -3 -4 -5"⟩
"can add two numbers"                                                 ! ⟨3⟩ ≡ Evaluate ⟨"1 2 +"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"+"⟩
"errors if there is only one value on the stack"                      ! 0∘Evaluate⎊1 ⟨"1 +"⟩
"more than two values on the stack"                                   ! 1‿5 ≡ Evaluate ⟨"1 2 3 +"⟩
"can subtract two numbers"                                            ! ⟨¯1⟩ ≡ Evaluate ⟨"3 4 -"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"-"⟩
"errors if there is only one value on the stack"                      ! 0∘Evaluate⎊1 ⟨"1 -"⟩
"more than two values on the stack"                                   ! 1‿9 ≡ Evaluate ⟨"1 12 3 -"⟩
"can multiply two numbers"                                            ! ⟨8⟩ ≡ Evaluate ⟨"2 4 *"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"*"⟩
"errors if there is only one value on the stack"                      ! 0∘Evaluate⎊1 ⟨"1 *"⟩
"more than two values on the stack"                                   ! 1‿6 ≡ Evaluate ⟨"1 2 3 *"⟩
"can divide two numbers"                                              ! ⟨4⟩ ≡ Evaluate ⟨"12 3 /"⟩
"performs integer division"                                           ! ⟨2⟩ ≡ Evaluate ⟨"8 3 /"⟩
"errors if dividing by zero"                                          ! 0∘Evaluate⎊1 ⟨"4 0 /"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"/"⟩
"errors if there is only one value on the stack"                      ! 0∘Evaluate⎊1 ⟨"1 /"⟩
"more than two values on the stack"                                   ! 1‿4 ≡ Evaluate ⟨"1 12 3 /"⟩
"addition and subtraction"                                            ! ⟨¯1⟩ ≡ Evaluate ⟨"1 2 + 4 -"⟩
"multiplication and division"                                         ! ⟨2⟩ ≡ Evaluate ⟨"2 4 * 3 /"⟩
"multiplication and addition"                                         ! ⟨13⟩ ≡ Evaluate ⟨"1 3 4 * +"⟩
"addition and multiplication"                                         ! ⟨7⟩ ≡ Evaluate ⟨"1 3 4 + *"⟩
"copies a value on the stack"                                         ! 1‿1 ≡ Evaluate ⟨"1 dup"⟩
"copies the top value on the stack"                                   ! 1‿2‿2 ≡ Evaluate ⟨"1 2 dup"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"dup"⟩
"removes the top value on the stack if it is the only one"            ! ⟨⟩ ≡ Evaluate ⟨"1 drop"⟩
"removes the top value on the stack if it is not the only one"        ! ⟨1⟩ ≡ Evaluate ⟨"1 2 drop"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"drop"⟩
"swaps the top two values on the stack if they are the only ones"     ! 2‿1 ≡ Evaluate ⟨"1 2 swap"⟩
"swaps the top two values on the stack if they are not the only ones" ! 1‿3‿2 ≡ Evaluate ⟨"1 2 3 swap"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"swap"⟩
"errors if there is only one value on the stack"                      ! 0∘Evaluate⎊1 ⟨"1 swap"⟩
"copies the second element if there are only two"                     ! 1‿2‿1 ≡ Evaluate ⟨"1 2 over"⟩
"copies the second element if there are more than two"                ! 1‿2‿3‿2 ≡ Evaluate ⟨"1 2 3 over"⟩
"errors if there is nothing on the stack"                             ! 0∘Evaluate⎊1 ⟨"over"⟩
"errors if there is only one value on the stack"                      ! 0∘Evaluate⎊1 ⟨"1 over"⟩
"can consist of built-in words"                                       ! 1‿1‿1 ≡ Evaluate ⟨": dup-twice dup dup ;", "1 dup-twice"⟩
"execute in the right order"                                          ! 1‿2‿3 ≡ Evaluate ⟨": countup 1 2 3 ;", "countup"⟩
"can override other user-defined words"                               ! 1‿1‿1 ≡ Evaluate ⟨": foo dup ;", ": foo dup dup ;", "1 foo"⟩
"can override built-in words"                                         ! 1‿1 ≡ Evaluate ⟨": swap dup ;", "1 swap"⟩
"can override built-in operators"                                     ! ⟨12⟩ ≡ Evaluate ⟨": + * ;", "3 4 +"⟩
"can use different words with the same name"                          ! 5‿6 ≡ Evaluate ⟨": foo 5 ;", ": bar foo ;", ": foo 6 ;", "bar foo"⟩
"can define word that uses word with the same name"                   ! ⟨11⟩ ≡ Evaluate ⟨": foo 10 ;", ": foo foo 1 + ;", "foo"⟩
"cannot redefine non-negative numbers"                                ! 0∘Evaluate⎊1 ⟨": 1 2 ;"⟩
"cannot redefine negative numbers"                                    ! 0∘Evaluate⎊1 ⟨": -1 2 ;"⟩
"errors if executing a non-existent word"                             ! 0∘Evaluate⎊1 ⟨"foo"⟩
"only defines locally"                                                ! ⟨⟨0⟩, ⟨2⟩⟩ ≡ Evaluate¨ ⟨⟨": + - ;", "1 1 +"⟩, ⟨"1 1 +"⟩⟩
"DUP is case-insensitive"                                             ! 1‿1‿1‿1 ≡ Evaluate ⟨"1 DUP Dup dup"⟩
"DROP is case-insensitive"                                            ! ⟨1⟩ ≡ Evaluate ⟨"1 2 3 4 DROP Drop drop"⟩
"SWAP is case-insensitive"                                            ! 2‿3‿4‿1 ≡ Evaluate ⟨"1 2 SWAP 3 Swap 4 swap"⟩
"OVER is case-insensitive"                                            ! 1‿2‿1‿2‿1 ≡ Evaluate ⟨"1 2 OVER Over over"⟩
"user-defined words are case-insensitive"                             ! 1‿1‿1‿1 ≡ Evaluate ⟨": foo dup ;", "1 FOO Foo foo"⟩
"definitions are case-insensitive"                                    ! 1‿1‿1‿1 ≡ Evaluate ⟨": SWAP DUP Dup dup ;", "1 swap"⟩

•Out "All tests passed"
