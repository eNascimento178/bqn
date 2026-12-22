opens ← "([{" ⋄ closes ← ")]}"

# The brackets still open, or @ when a bracket closed the wrong one
Step ← {
  c 𝕊 stack: stack≡@ ? @ ;
  c 𝕊 stack: ⊑c∊opens ? stack∾c ;
  c 𝕊 stack: (¯1⊑" "∾stack)=(⊑closes⊐c)⊑opens ? ¯1↓stack ;
  @
}

Is_paired ⇐ {""≡"" Step´ ⌽(𝕩∊opens∾closes)/𝕩}
