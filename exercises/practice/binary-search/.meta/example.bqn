Find ⇐ {array 𝕊 value:
  # the first index i in lo…hi with value ≤ i⊑array
  lo ← {
    𝕊 lo‿hi: lo≥hi ? lo ;
    𝕊 lo‿hi:
      mid ← ⌊2÷˜lo+hi
      𝕊 (value ≤ mid⊑array)⊑⟨(mid+1)‿hi, lo‿mid⟩
  } 0‿(≠array)
  "value not in array" ! (lo<≠array) ∧ value = lo⊑array∾0
  lo
}
