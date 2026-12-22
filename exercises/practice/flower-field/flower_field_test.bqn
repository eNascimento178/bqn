⟨Annotate⟩ ← •Import "flower_field.bqn"

"no rows"                           ! ⟨⟩ ≡ Annotate ⟨⟩
"no columns"                        ! ⟨""⟩ ≡ Annotate ⟨""⟩
"no flowers"                        ! ⟨"   ", "   ", "   "⟩ ≡ Annotate ⟨"   ", "   ", "   "⟩
"garden full of flowers"            ! ⟨"***", "***", "***"⟩ ≡ Annotate ⟨"***", "***", "***"⟩
"flower surrounded by spaces"       ! ⟨"111", "1*1", "111"⟩ ≡ Annotate ⟨"   ", " * ", "   "⟩
"space surrounded by flowers"       ! ⟨"***", "*8*", "***"⟩ ≡ Annotate ⟨"***", "* *", "***"⟩
"horizontal line"                   ! ⟨"1*2*1"⟩ ≡ Annotate ⟨" * * "⟩
"horizontal line, flowers at edges" ! ⟨"*1 1*"⟩ ≡ Annotate ⟨"*   *"⟩
"vertical line"                     ! ⟨"1", "*", "2", "*", "1"⟩ ≡ Annotate ⟨" ", "*", " ", "*", " "⟩
"vertical line, flowers at edges"   ! ⟨"*", "1", " ", "1", "*"⟩ ≡ Annotate ⟨"*", " ", " ", " ", "*"⟩
"cross"                             ! ⟨" 2*2 ", "25*52", "*****", "25*52", " 2*2 "⟩ ≡ Annotate ⟨"  *  ", "  *  ", "*****", "  *  ", "  *  "⟩
"large garden"                      ! ⟨"1*22*1", "12*322", " 123*2", "112*4*", "1*22*2", "111111"⟩ ≡ Annotate ⟨" *  * ", "  *   ", "    * ", "   * *", " *  * ", "      "⟩
"multiple adjacent flowers"         ! ⟨"1**1"⟩ ≡ Annotate ⟨" ** "⟩

•Out "All tests passed"
