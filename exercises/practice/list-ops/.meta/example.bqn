# Only ⊑, ↓ and joining one element to the front of a list
Empty ← {⟨⟩≡𝕩}

Append ⇐ {Empty 𝕨 ? 𝕩 ; ⟨⊑𝕨⟩∾(1↓𝕨) Append 𝕩}
Concat ⇐ {Empty 𝕩 ? ⟨⟩ ; (⊑𝕩) Append Concat 1↓𝕩}
_filter ⇐ {
  F _𝕣 list: Empty list ? ⟨⟩ ;
  F _𝕣 list: ⟨⊑list⟩⊸Append⍟(F ⊑list) F _filter 1↓list
}
Length ⇐ {Empty 𝕩 ? 0 ; 1+Length 1↓𝕩}
_map ⇐ {F _𝕣 list: Empty list ? ⟨⟩ ; F _𝕣 list: ⟨F ⊑list⟩ Append F _map 1↓list}
_foldl ⇐ {acc F _𝕣 list: Empty list ? acc ; acc F _𝕣 list: (acc F ⊑list) F _foldl 1↓list}
_foldr ⇐ {acc F _𝕣 list: Empty list ? acc ; acc F _𝕣 list: (acc F _foldr 1↓list) F ⊑list}
Reverse ⇐ {⟨⟩ {⟨𝕩⟩∾𝕨}_foldl 𝕩}
