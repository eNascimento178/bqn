Rotate ⇐ {text 𝕊 key:
  Shift ← {𝕨+26|key+𝕩-𝕨}
  lower ← (text≥'a')∧text≤'z'
  upper ← (text≥'A')∧text≤'Z'
  ('A'⊸Shift)⌾(upper⊸/) ('a'⊸Shift)⌾(lower⊸/) text
}
