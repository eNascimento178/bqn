Roll ⇐ {rolls 𝕊 pins:
  "Negative roll is invalid" ! pins≥0
  "Pin count exceeds pins on the lane" ! pins≤10
  # skip the first nine frames: i is the start of the next frame
  i‿f ← {𝕊 i‿f: (f<9)∧i<≠rolls ? 𝕊 (i+2-10=i⊑rolls)‿(f+1) ; 𝕩} 0‿0
  last ← i↓rolls                           # the rolls of the tenth frame
  {
    f<9 ? "Pin count exceeds pins on the lane" ! (i≤≠rolls)∨10≥pins+¯1⊑rolls ;
    "Cannot roll after game is over" ! (3>≠last)∧(2>≠last)∨10≤+´2↑last
    free ← (10=¯1↑last)∨10=+´¯2↑last        # a strike or a spare clears the lane
    "Pin count exceeds pins on the lane" ! (0=≠last)∨free∨10≥pins+¯1⊑last
  }
  rolls∾pins
}

Score ⇐ {
  rolls ← 𝕩
  Frame ← {
    i 𝕊 10: 0 ;
    i 𝕊 f:
      r ← i↓rolls
      strike ← 10=⊑r∾0
      mark ← 10=+´(2-strike)↑r∾0‿0         # a strike or a spare counts one more roll
      "Score cannot be taken until the end of the game" ! (≠r)≥2+mark
      (+´(2+mark)↑r)+(i+2-strike) 𝕊 f+1
  }
  0 Frame 0
}
