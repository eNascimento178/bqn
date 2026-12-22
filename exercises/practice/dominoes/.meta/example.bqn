Can_chain ⇐ {
  0=≠𝕩 ? 1 ;
  first‿end ← ⊑𝕩
  # can the stones in rest continue a chain that ends with end, and close it?
  Go ← {
    end 𝕊 ⟨⟩: end=first ;
    end 𝕊 rest: ∨´{𝕊 i:
      stone ← i⊑rest
      ∨´end=stone ? ((end=⊑stone)⊑stone) Go (i≠↕≠rest)/rest ; 0
    }¨↕≠rest
  }
  end Go 1↓𝕩
}
