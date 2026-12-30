⟨assert⟩ ← •Import "unittest.bqn"
⟨Random_planet, Registry_number, Away_team⟩ ← •Import "captains_log.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Choose a planet: it is one of the classes"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ∧´ (Random_planet¨ 50 ⥊ ⟨"DHJKLMNRTY"⟩) ∊ "DHJKLMNRTY"}
  }
  {
    description ⇐ "Choose a planet: it changes"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1 < ≠ ⍷ Random_planet¨ 50 ⥊ ⟨"DHJKLMNRTY"⟩}
  }
  {
    description ⇐ "Choose a planet: only one class"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 'M' assert.ShouldEqual Random_planet "M"}
  }
  {
    description ⇐ "Give a ship its number: it has 4 digits"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual {(1000 ≤ 𝕩) ∧ 𝕩 ≤ 9999} Registry_number @}
  }
  {
    description ⇐ "Give a ship its number: all of 50 have 4 digits"
    task ⇐ 2
    Test ⇐ {𝕊 ·: (50 ⥊ 1) assert.ShouldEqual {(1000 ≤ 𝕩) ∧ 𝕩 ≤ 9999} Registry_number¨ ↕50}
  }
  {
    description ⇐ "Give a ship its number: it is a whole number"
    task ⇐ 2
    Test ⇐ {𝕊 ·: (50 ⥊ 1) assert.ShouldEqual {𝕩 = ⌊𝕩} Registry_number¨ ↕50}
  }
  {
    description ⇐ "Give a ship its number: it changes"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1 < ≠ ⍷ Registry_number¨ ↕50}
  }
  {
    description ⇐ "Choose the away team: the number of names"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual ≠ 6 Away_team "Data"‿"Troi"‿"Worf"}
  }
  {
    description ⇐ "Choose the away team: all of them are in the crew"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ∧´ (50 Away_team "Data"‿"Troi"‿"Worf") ∊ "Data"‿"Troi"‿"Worf"}
  }
  {
    description ⇐ "Choose the away team: they change"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1 < ≠ ⍷ 50 Away_team "Data"‿"Troi"‿"Worf"}
  }
⟩
