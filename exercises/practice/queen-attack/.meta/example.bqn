Create ⇐ {𝕊 row‿column:
  "row not positive" ! row≥0
  "row not on board" ! row<8
  "column not positive" ! column≥0
  "column not on board" ! column<8
  row‿column
}
Can_attack ⇐ {
  d ← |𝕨-𝕩
  (∨´0=d)∨=´d                              # same row or column, or a diagonal
}
