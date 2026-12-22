⟨Value⟩ ← •Import "resistor_color_duo.bqn"

"Brown and black"            ! 10 ≡ Value ⟨"brown", "black"⟩
"Blue and grey"              ! 68 ≡ Value ⟨"blue", "grey"⟩
"Yellow and violet"          ! 47 ≡ Value ⟨"yellow", "violet"⟩
"White and red"              ! 92 ≡ Value ⟨"white", "red"⟩
"Orange and orange"          ! 33 ≡ Value ⟨"orange", "orange"⟩
"Ignore additional colors"   ! 51 ≡ Value ⟨"green", "brown", "orange"⟩
"Black and brown, one-digit" ! 1 ≡ Value ⟨"black", "brown"⟩

•Out "All tests passed"
