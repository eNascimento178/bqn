Annotate ⇐ {
  0=≠𝕩 ? ⟨⟩ ;
  flowers ← '*'=>𝕩
  size ← ≢flowers
  padded ← (-2+size)↑(1+size)↑flowers      # a border of empty squares
  counts ← {+´⥊𝕩}⎉2 3‿3↕padded
  <˘flowers {𝕨 ? '*' ; 𝕩=0 ? ' ' ; '0'+𝕩}¨ counts
}
