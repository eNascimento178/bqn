Saddle_points ⇐ {
  saddle ← (𝕩=⌈´˘𝕩)∧𝕩=⎉1⌊˝𝕩                 # highest in its row, lowest in its column
  1+(⥊saddle)/⥊↕≢𝕩
}
