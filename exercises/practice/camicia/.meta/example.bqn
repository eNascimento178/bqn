Simulate_game ⇐ {playerA 𝕊 playerB:
  # 0 for a number card, and the penalty of a payment card
  decks ← {5|1+"JQKA"⊐⊑¨𝕩}¨ playerA‿playerB
  p ← 0                                    # who plays next
  pile ← ⟨⟩ ⋄ owed ← 0 ⋄ seen ← ⟨⟩
  cards ← 0 ⋄ tricks ← 0 ⋄ status ← ""

  Start ← {𝕊:                              # at the start of a round
    ∨´seen≡¨<decks ? status ↩ "loop" ;
    seen ∾↩ <decks
  }
  Collect ← {𝕊 w:
    tricks +↩ 1 ⋄ owed ↩ 0 ⋄ p ↩ w
    decks ↩ (∾⟜pile)⌾(w⊸⊑) decks ⋄ pile ↩ ⟨⟩
    {0=≠(¬w)⊑decks ? status ↩ "finished" ; @}
  }
  Play ← {𝕊 card:
    0<card ? owed ↩ card ⋄ p ↩ ¬p ;        # the other player pays
    0=owed ? p ↩ ¬p ;
    owed -↩ 1
    {0=owed ? Collect ¬p ; @}
  }
  Turn ← {𝕊:
    0=≠p⊑decks ? Collect ¬p ;
    card ← ⊑p⊑decks
    decks ↩ 1⊸↓⌾(p⊸⊑) decks ⋄ pile ∾↩ card ⋄ cards +↩ 1
    Play card
  }

  {𝕊: {0=≠pile ? Start @ ; @} ⋄ {0=≠status ? Turn @ ; @}} •_while_ {𝕊: 0=≠status} @
  ⟨status, cards, tricks⟩
}
