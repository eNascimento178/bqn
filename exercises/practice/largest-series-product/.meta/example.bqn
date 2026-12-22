Largest_product ⇐ {digits 𝕊 span:
  "span must not be negative" ! span≥0
  "span must not exceed string length" ! span≤≠digits
  "digits input must only contain digits" ! ∧´digits∊'0'+↕10
  ⌈´×´˘span↕digits-'0'
}
