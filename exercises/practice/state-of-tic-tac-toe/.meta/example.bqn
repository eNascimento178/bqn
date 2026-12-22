Won ← {∨´(∧´˘𝕩)∨(∧˝𝕩)∨(∧´0‿4‿8⊏⥊𝕩)∨∧´2‿4‿6⊏⥊𝕩}

Gamestate ⇐ {
  b ← >𝕩
  x ← +´⥊b='X' ⋄ o ← +´⥊b='O'
  "Wrong turn order: O started" ! o≤x
  "Wrong turn order: X went twice" ! x≤o+1
  xw ← Won b='X' ⋄ ow ← Won b='O'
  "Impossible board: game should have ended after the game was won" ! ¬(xw∧x=o)∨ow∧x>o
  {xw∨ow ? "win" ; 9=x+o ? "draw" ; "ongoing"}
}
