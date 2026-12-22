# A tree is label‿children, where children is a list of trees

# The indices of the children on the way from the root to label 𝕨, or @
Find ← {
  x 𝕊 l‿c: x≡l ? ⟨⟩ ;
  x 𝕊 l‿c: {
    𝕩=≠c ? @ ;
    p ← x Find 𝕩⊑c
    p≢@ ? 𝕩∾p ;
    𝕊 𝕩+1
  } 0
}

# Make the end of the path the root; up: the old parents, as a list of zero or one tree
Reroot ← {
  up 𝕊 ⟨⟩‿⟨l, c⟩: ⟨l, c∾up⟩ ;
  up 𝕊 path‿⟨l, c⟩:
    i ← ⊑path
    ⟨⟨l, ((i≠↕≠c)/c)∾up⟩⟩ 𝕊 (1↓path)‿(i⊑c)
}

From_pov ⇐ {tree 𝕊 from:
  path ← from Find tree
  "Tree could not be reoriented" ! path≢@
  ⟨⟩ Reroot path‿tree
}

Path_to ⇐ {tree 𝕊 from‿to:
  "No path found" ! @≢from Find tree
  new ← tree From_pov from
  path ← to Find new
  "No path found" ! path≢@
  Labels ← {⟨⟩ 𝕊 l‿c: ⟨l⟩ ; p 𝕊 l‿c: ⟨l⟩∾(1↓p) 𝕊 (⊑p)⊑c}
  path Labels new
}
