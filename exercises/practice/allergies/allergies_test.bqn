⟨Allergic_to, List⟩ ← •Import "allergies.bqn"

"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "eggs"
"allergicTo: allergic only to eggs"                         ! 1 ≡ 1 Allergic_to "eggs"
"allergicTo: allergic to eggs and something else"           ! 1 ≡ 3 Allergic_to "eggs"
"allergicTo: allergic to something, but not eggs"           ! 0 ≡ 2 Allergic_to "eggs"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "eggs"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "peanuts"
"allergicTo: allergic only to peanuts"                      ! 1 ≡ 2 Allergic_to "peanuts"
"allergicTo: allergic to peanuts and something else"        ! 1 ≡ 7 Allergic_to "peanuts"
"allergicTo: allergic to something, but not peanuts"        ! 0 ≡ 5 Allergic_to "peanuts"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "peanuts"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "shellfish"
"allergicTo: allergic only to shellfish"                    ! 1 ≡ 4 Allergic_to "shellfish"
"allergicTo: allergic to shellfish and something else"      ! 1 ≡ 14 Allergic_to "shellfish"
"allergicTo: allergic to something, but not shellfish"      ! 0 ≡ 10 Allergic_to "shellfish"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "shellfish"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "strawberries"
"allergicTo: allergic only to strawberries"                 ! 1 ≡ 8 Allergic_to "strawberries"
"allergicTo: allergic to strawberries and something else"   ! 1 ≡ 28 Allergic_to "strawberries"
"allergicTo: allergic to something, but not strawberries"   ! 0 ≡ 20 Allergic_to "strawberries"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "strawberries"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "tomatoes"
"allergicTo: allergic only to tomatoes"                     ! 1 ≡ 16 Allergic_to "tomatoes"
"allergicTo: allergic to tomatoes and something else"       ! 1 ≡ 56 Allergic_to "tomatoes"
"allergicTo: allergic to something, but not tomatoes"       ! 0 ≡ 40 Allergic_to "tomatoes"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "tomatoes"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "chocolate"
"allergicTo: allergic only to chocolate"                    ! 1 ≡ 32 Allergic_to "chocolate"
"allergicTo: allergic to chocolate and something else"      ! 1 ≡ 112 Allergic_to "chocolate"
"allergicTo: allergic to something, but not chocolate"      ! 0 ≡ 80 Allergic_to "chocolate"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "chocolate"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "pollen"
"allergicTo: allergic only to pollen"                       ! 1 ≡ 64 Allergic_to "pollen"
"allergicTo: allergic to pollen and something else"         ! 1 ≡ 224 Allergic_to "pollen"
"allergicTo: allergic to something, but not pollen"         ! 0 ≡ 160 Allergic_to "pollen"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "pollen"
"allergicTo: not allergic to anything"                      ! 0 ≡ 0 Allergic_to "cats"
"allergicTo: allergic only to cats"                         ! 1 ≡ 128 Allergic_to "cats"
"allergicTo: allergic to cats and something else"           ! 1 ≡ 192 Allergic_to "cats"
"allergicTo: allergic to something, but not cats"           ! 0 ≡ 64 Allergic_to "cats"
"allergicTo: allergic to everything"                        ! 1 ≡ 255 Allergic_to "cats"
"list: no allergies"                                        ! ⟨⟩ ≡ List 0
"list: just eggs"                                           ! ⟨"eggs"⟩ ≡ List 1
"list: just peanuts"                                        ! ⟨"peanuts"⟩ ≡ List 2
"list: just strawberries"                                   ! ⟨"strawberries"⟩ ≡ List 8
"list: eggs and peanuts"                                    ! ⟨"eggs", "peanuts"⟩ ≡ List 3
"list: more than eggs but not peanuts"                      ! ⟨"eggs", "shellfish"⟩ ≡ List 5
"list: lots of stuff"                                       ! ⟨"strawberries", "tomatoes", "chocolate", "pollen", "cats"⟩ ≡ List 248
"list: everything"                                          ! ⟨"eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"⟩ ≡ List 255
"list: no allergen score parts"                             ! ⟨"eggs", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"⟩ ≡ List 509
"list: no allergen score parts without highest valid score" ! ⟨"eggs"⟩ ≡ List 257

•Out "All tests passed"
