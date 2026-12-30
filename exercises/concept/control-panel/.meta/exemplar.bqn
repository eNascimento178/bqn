Door_digits ⇐ {10 | ⌊ 𝕩 ÷ 10 ⋆ 3‿2‿1‿0}

Lights ⇐ {2 | ⌊ 𝕩 ÷ 2 ⋆ ↕8}

Lights_on ⇐ {+´ Lights 𝕩}

Panel_number ⇐ {+´ 𝕩 × 2 ⋆ ↕≠𝕩}
