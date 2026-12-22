Rebase ⇐ {𝕊 in‿digits‿out:
  "input base must be >= 2" ! in≥2
  "output base must be >= 2" ! out≥2
  "all digits must satisfy 0 <= d < input base" ! ∧´(0≤digits)∧digits<in
  n ← 0 {𝕨+in×𝕩}´ ⌽digits
  ⌽{𝕩<out ? ⋈𝕩 ; (out|𝕩)∾𝕊⌊𝕩÷out} n
}
