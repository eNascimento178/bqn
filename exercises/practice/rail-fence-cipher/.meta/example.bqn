# The rail of each letter of a message of length 𝕨
Rails ← {length 𝕊 count: n ← count-1 ⋄ n-|n-(2×n)|↕length}
Encode ⇐ {msg 𝕊 n: msg⊏˜⍋(≠msg) Rails n}
Decode ⇐ {msg 𝕊 n: msg⊏˜⍋⍋(≠msg) Rails n}
