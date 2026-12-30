⟨assert⟩ ← •Import "unittest.bqn"
⟨Log_line, Same_message, Priority, Shout⟩ ← •Import "log_levels.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Make a line: information"
    task ⇐ 1
    Test ⇐ {𝕊 ·: "[INFO]: ready" assert.ShouldEqual "INFO" Log_line "ready"}
  }
  {
    description ⇐ "Make a line: an error"
    task ⇐ 1
    Test ⇐ {𝕊 ·: "[ERROR]: disk full" assert.ShouldEqual "ERROR" Log_line "disk full"}
  }
  {
    description ⇐ "Compare two messages: the same"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual "ready" Same_message "ready"}
  }
  {
    description ⇐ "Compare two messages: one letter is different"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "ready" Same_message "reads"}
  }
  {
    description ⇐ "Compare two messages: different lengths"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual "ready" Same_message "read"}
  }
  {
    description ⇐ "Read a priority: priority 3"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Priority '3'}
  }
  {
    description ⇐ "Read a priority: priority 0"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Priority '0'}
  }
  {
    description ⇐ "Read a priority: priority 9"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual Priority '9'}
  }
  {
    description ⇐ "Make a message louder: ready"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "READY" assert.ShouldEqual Shout "ready"}
  }
  {
    description ⇐ "Make a message louder: the first and the last letter"
    task ⇐ 4
    Test ⇐ {𝕊 ·: "AZ" assert.ShouldEqual Shout "az"}
  }
⟩
