⟨Modifier, Ability, Character⟩ ← •Import "dnd_character.bqn"

"ability modifier for score 3 is -4"  ! ¯4 ≡ Modifier 3
"ability modifier for score 4 is -3"  ! ¯3 ≡ Modifier 4
"ability modifier for score 5 is -3"  ! ¯3 ≡ Modifier 5
"ability modifier for score 6 is -2"  ! ¯2 ≡ Modifier 6
"ability modifier for score 7 is -2"  ! ¯2 ≡ Modifier 7
"ability modifier for score 8 is -1"  ! ¯1 ≡ Modifier 8
"ability modifier for score 9 is -1"  ! ¯1 ≡ Modifier 9
"ability modifier for score 10 is 0"  ! 0 ≡ Modifier 10
"ability modifier for score 11 is 0"  ! 0 ≡ Modifier 11
"ability modifier for score 12 is +1" ! 1 ≡ Modifier 12
"ability modifier for score 13 is +1" ! 1 ≡ Modifier 13
"ability modifier for score 14 is +2" ! 2 ≡ Modifier 14
"ability modifier for score 15 is +2" ! 2 ≡ Modifier 15
"ability modifier for score 16 is +3" ! 3 ≡ Modifier 16
"ability modifier for score 17 is +3" ! 3 ≡ Modifier 17
"ability modifier for score 18 is +4" ! 4 ≡ Modifier 18
"random ability is within range"      ! ∧´{(3≤𝕩)∧𝕩≤18}¨Ability¨↕100
"random character is valid"           ! ∧´{𝕊 c: (∧´(3≤6↑c)∧18≥6↑c)∧(7=≠c)∧(6⊑c)=10+Modifier 2⊑c}¨Character¨↕100

•Out "All tests passed"
