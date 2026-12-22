letters ← 'a'+↕26
Lower ← {𝕩+32×(𝕩≥'A')∧𝕩≤'Z'}
Check ← {"a and m must be coprime." ! (2|𝕩)∧0≠13|𝕩}

# Apply F to the index of each letter; digits stay as they are
_map ← {F _𝕣 text: l ← text∊letters ⋄ ('a'+26|F (l/text)-'a')⌾(l⊸/) text}

Encode ⇐ {a‿b 𝕊 phrase:
  Check a
  text ← (∊⟜(letters∾'0'+↕10))⊸/ Lower phrase
  1↓∾' '⊸∾¨(⌊5÷˜↕≠text)⊔{b+a×𝕩}_map text
}

Decode ⇐ {a‿b 𝕊 phrase:
  Check a
  inverse ← ⊑/1=26|a×↕26
  {inverse×𝕩-b}_map (' '≠phrase)/phrase
}
