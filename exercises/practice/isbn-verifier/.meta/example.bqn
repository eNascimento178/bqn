Is_valid ⇐ {
  chars ← ('-'≠𝕩)/𝕩
  x ← 'X'=chars                            # X stands for 10, and only at the end
  digit ← (chars≥'0')∧chars≤'9'
  values ← (chars-'0')+x×10-'X'-'0'
  valid ← (10=≠chars) ∧ ∧´digit∨x∧9=↕≠chars
  valid ∧ 0=11|+´values×10-↕≠chars
}
