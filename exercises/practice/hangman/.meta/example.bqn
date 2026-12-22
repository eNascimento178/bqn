Guess ⇐ {word 𝕊 guesses:
  Status ← {𝕊 seen‿failures:
    (failures>9)⊑⟨(∧´word∊seen)⊑"Ongoing"‿"Win", "Lose"⟩
  }
  Step ← {letter 𝕊 seen‿failures:
    status ← Status seen‿failures
    "cannot guess after the game is won" ! status≢"Win"
    "cannot guess after the game is lost" ! status≢"Lose"
    wrong ← (∨´letter=seen)∨¬∨´letter=word
    ⟨seen∾letter, failures+wrong⟩
  }
  seen‿failures ← ⟨"", 0⟩ Step´ ⌽guesses
  ⟨Status seen‿failures, ('_'¨⌾((¬word∊seen)⊸/) word), 0⌈9-failures⟩
}
