Check_humidity ⇐ {
  "too humid" ! 𝕩 ≤ 70
  𝕩
}

Check_temperature ⇐ {limit 𝕊 degrees:
  "too cold" ! degrees ≥ 0
  "too hot" ! degrees ≤ limit
  degrees
}

Average_reading ⇐ {
  "no readings" ! 0 < ≠𝕩
  (+´𝕩) ÷ ≠𝕩
}
