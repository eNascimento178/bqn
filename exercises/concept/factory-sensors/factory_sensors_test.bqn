⟨assert⟩ ← •Import "unittest.bqn"
⟨Check_humidity, Check_temperature, Average_reading⟩ ← •Import "factory_sensors.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Check the humidity: 60 percent"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 60 assert.ShouldEqual Check_humidity 60}
  }
  {
    description ⇐ "Check the humidity: the limit"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 70 assert.ShouldEqual Check_humidity 70}
  }
  {
    description ⇐ "Check the humidity: too humid"
    task ⇐ 1
    Test ⇐ {𝕊 ·: Check_humidity assert._shouldFailWith_ "too humid" 71}
  }
  {
    description ⇐ "Check the temperature: a normal temperature"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 50 assert.ShouldEqual 80 Check_temperature 50}
  }
  {
    description ⇐ "Check the temperature: the limit"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 80 assert.ShouldEqual 80 Check_temperature 80}
  }
  {
    description ⇐ "Check the temperature: too hot"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 80 Check_temperature assert._shouldFailWith_ "too hot" 81}
  }
  {
    description ⇐ "Check the temperature: too cold"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 80 Check_temperature assert._shouldFailWith_ "too cold" ¯1}
  }
  {
    description ⇐ "Calculate an average: three readings"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Average_reading 2‿4‿9}
  }
  {
    description ⇐ "Calculate an average: one reading"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual Average_reading ⟨8⟩}
  }
  {
    description ⇐ "Calculate an average: no readings"
    task ⇐ 3
    Test ⇐ {𝕊 ·: Average_reading assert._shouldFailWith_ "no readings" ⟨⟩}
  }
⟩
