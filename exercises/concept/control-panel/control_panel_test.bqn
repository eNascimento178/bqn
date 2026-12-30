⟨assert⟩ ← •Import "unittest.bqn"
⟨Door_digits, Lights, Lights_on, Panel_number⟩ ← •Import "control_panel.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Read the door code: four digits"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1‿2‿3‿4 assert.ShouldEqual Door_digits 1234}
  }
  {
    description ⇐ "Read the door code: zeros at the start"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 0‿0‿7‿0 assert.ShouldEqual Door_digits 70}
  }
  {
    description ⇐ "Read the lights: two lights"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1‿0‿1‿0‿0‿0‿0‿0 assert.ShouldEqual Lights 5}
  }
  {
    description ⇐ "Read the lights: the last light"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0‿0‿0‿0‿0‿0‿0‿1 assert.ShouldEqual Lights 128}
  }
  {
    description ⇐ "Read the lights: no light"
    task ⇐ 2
    Test ⇐ {𝕊 ·: (8 ⥊ 0) assert.ShouldEqual Lights 0}
  }
  {
    description ⇐ "Count the lights: two lights"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Lights_on 5}
  }
  {
    description ⇐ "Count the lights: all of them"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual Lights_on 255}
  }
  {
    description ⇐ "Count the lights: no light"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Lights_on 0}
  }
  {
    description ⇐ "Set the lights: two lights"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual Panel_number 1‿0‿1‿0‿0‿0‿0‿0}
  }
  {
    description ⇐ "Set the lights: a smaller panel"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual Panel_number 0‿1‿1}
  }
⟩
