Encode ⇐ {
  starts ← 𝕩≠@»𝕩
  runs ← (1-˜+`starts)⊔𝕩
  ∾{((1<≠𝕩)/•Fmt≠𝕩)∾1↑𝕩}¨runs
}
Decode ⇐ {
  digit ← (𝕩≥'0')∧𝕩≤'9'
  ends ← ¬digit                          # each group ends at a character
  groups ← (+`»ends)⊔𝕩
  ∾{n←¯1↓𝕩 ⋄ ({0=≠𝕩 ? 1 ; •ParseFloat 𝕩}n)/¯1↑𝕩}¨groups
}
