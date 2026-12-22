⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Age⟩ ← •Import "space_age.bqn"

suite ⇐ ⟨
  {
    description ⇐ "age on Earth"
    Test ⇐ {𝕊 ·: 31.69 0.01 assert._shouldEqualWithin "Earth" Age 1000000000}
  }
  {
    description ⇐ "age on Mercury"
    Test ⇐ {𝕊 ·: 280.88 0.01 assert._shouldEqualWithin "Mercury" Age 2134835688}
  }
  {
    description ⇐ "age on Venus"
    Test ⇐ {𝕊 ·: 9.78 0.01 assert._shouldEqualWithin "Venus" Age 189839836}
  }
  {
    description ⇐ "age on Mars"
    Test ⇐ {𝕊 ·: 35.88 0.01 assert._shouldEqualWithin "Mars" Age 2129871239}
  }
  {
    description ⇐ "age on Jupiter"
    Test ⇐ {𝕊 ·: 2.41 0.01 assert._shouldEqualWithin "Jupiter" Age 901876382}
  }
  {
    description ⇐ "age on Saturn"
    Test ⇐ {𝕊 ·: 2.15 0.01 assert._shouldEqualWithin "Saturn" Age 2000000000}
  }
  {
    description ⇐ "age on Uranus"
    Test ⇐ {𝕊 ·: 0.46 0.01 assert._shouldEqualWithin "Uranus" Age 1210123456}
  }
  {
    description ⇐ "age on Neptune"
    Test ⇐ {𝕊 ·: 0.35 0.01 assert._shouldEqualWithin "Neptune" Age 1821023456}
  }
  {
    description ⇐ "invalid planet causes error"
    Test ⇐ {𝕊 ·: "Sun" Age assert._shouldFailWith_ "not a planet" 680804807}
  }
⟩
