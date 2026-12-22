planets ← "Mercury"‿"Venus"‿"Earth"‿"Mars"‿"Jupiter"‿"Saturn"‿"Uranus"‿"Neptune"
years ← 0.2408467‿0.61519726‿1‿1.8808158‿11.862615‿29.447498‿84.016846‿164.79132

Age ⇐ {planet 𝕊 seconds:
  i ← ⊑planets⊐<planet
  "not a planet" ! i<≠planets
  seconds÷31557600×i⊑years
}
