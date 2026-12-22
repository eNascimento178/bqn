# best: the highest value for each weight limit from 0 to the maximum
Maximum_value ⇐ {limit 𝕊 items:
  Add ← {w‿v 𝕊 best: best⌈(≠best)↑(w⥊0)∾v+(-w)↓best}
  ⊑⌽ ((1+limit)⥊0) Add´ items
}
