animals ← "fly"‿"spider"‿"bird"‿"cat"‿"dog"‿"goat"‿"cow"‿"horse"
remarks ← ⟨
  ""
  "It wriggled and jiggled and tickled inside her."
  "How absurd to swallow a bird!"
  "Imagine that, to swallow a cat!"
  "What a hog, to swallow a dog!"
  "Just opened her throat and swallowed a goat!"
  "I don't know how she swallowed a cow!"
  "She's dead, of course!"
⟩
spider ← " that wriggled and jiggled and tickled inside her"
ending ← "I don't know why she swallowed the fly. Perhaps she'll die."

Catch ← {∾⟨"She swallowed the ", 𝕩⊑animals, " to catch the ", (𝕩-1)⊑animals, (𝕩=2)/spider, "."⟩}

Verse ← {
  first ← "I know an old lady who swallowed a "∾(𝕩⊑animals)∾"."
  𝕩=7 ? ⟨first, 𝕩⊑remarks⟩ ;
  ⟨"I know an old lady who swallowed a "∾(𝕩⊑animals)∾"."⟩ ∾ ((𝕩>0)/⟨𝕩⊑remarks⟩) ∾ (Catch¨⌽1+↕𝕩) ∾ ⟨ending⟩
}

Recite ⇐ {start 𝕊 end: 1↓∾{⟨""⟩∾Verse 𝕩-1}¨start+↕1+end-start}
