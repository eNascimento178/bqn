Success_rate ⇐ {
  𝕩 = 0 ? 0 ;
  𝕩 < 5 ? 100 ;
  𝕩 < 9 ? 90 ;
  𝕩 = 9 ? 80 ;
  77
}

Line_status ⇐ {𝕩 = 0 ? "off" ; 𝕩 = 10 ? "full speed" ; "running"}

Cars_needed ⇐ {𝕩 < 0 ? ¯1 ; 𝕩 ⌊ 500}
