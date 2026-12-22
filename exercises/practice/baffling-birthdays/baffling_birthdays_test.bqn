⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Shared_birthday, Random_birthdates, Estimated_probability_of_shared_birthday⟩ ← •Import "baffling_birthdays.bqn"

suite ⇐ ⟨
  {
    description ⇐ "sharedBirthday: one birthdate"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Shared_birthday ⟨"2000-01-01"⟩}
  }
  {
    description ⇐ "sharedBirthday: two birthdates with same year, month, and day"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Shared_birthday ⟨"2000-01-01", "2000-01-01"⟩}
  }
  {
    description ⇐ "sharedBirthday: two birthdates with same year and month, but different day"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Shared_birthday ⟨"2012-05-09", "2012-05-17"⟩}
  }
  {
    description ⇐ "sharedBirthday: two birthdates with same month and day, but different year"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Shared_birthday ⟨"1999-10-23", "1988-10-23"⟩}
  }
  {
    description ⇐ "sharedBirthday: two birthdates with same year, but different month and day"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Shared_birthday ⟨"2007-12-19", "2007-04-27"⟩}
  }
  {
    description ⇐ "sharedBirthday: two birthdates with different year, month, and day"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Shared_birthday ⟨"1997-08-04", "1963-11-23"⟩}
  }
  {
    description ⇐ "sharedBirthday: multiple birthdates without shared birthday"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Shared_birthday ⟨"1966-07-29", "1977-02-12", "2001-12-25", "1980-11-10"⟩}
  }
  {
    description ⇐ "sharedBirthday: multiple birthdates with one shared birthday"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Shared_birthday ⟨"1966-07-29", "1977-02-12", "2001-07-29", "1980-11-10"⟩}
  }
  {
    description ⇐ "sharedBirthday: multiple birthdates with more than one shared birthday"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Shared_birthday ⟨"1966-07-29", "1977-02-12", "2001-12-25", "1980-07-29", "2019-02-12"⟩}
  }
  {
    description ⇐ "randomBirthdates: generate requested number of birthdates"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ∧´{𝕩=≠Random_birthdates 𝕩}¨↕20}
  }
  {
    description ⇐ "randomBirthdates: years are not leap years"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ∧´{y ← •ParseFloat 4↑𝕩 ⋄ ¬(0=4|y)∧(0≠100|y)∨0=400|y}¨Random_birthdates 100}
  }
  {
    description ⇐ "randomBirthdates: months are random"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1<≠⍷{5↓7↑𝕩}¨Random_birthdates 100}
  }
  {
    description ⇐ "randomBirthdates: days are random"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1<≠⍷{8↓𝕩}¨Random_birthdates 100}
  }
  {
    description ⇐ "estimatedProbabilityOfSharedBirthday: for one person"
    Test ⇐ {𝕊 ·: 0 1 assert._shouldEqualWithin Estimated_probability_of_shared_birthday 1}
  }
  {
    description ⇐ "estimatedProbabilityOfSharedBirthday: among ten people"
    Test ⇐ {𝕊 ·: 11.694818 1 assert._shouldEqualWithin Estimated_probability_of_shared_birthday 10}
  }
  {
    description ⇐ "estimatedProbabilityOfSharedBirthday: among twenty-three people"
    Test ⇐ {𝕊 ·: 50.729723 1 assert._shouldEqualWithin Estimated_probability_of_shared_birthday 23}
  }
  {
    description ⇐ "estimatedProbabilityOfSharedBirthday: among seventy people"
    Test ⇐ {𝕊 ·: 99.915958 1 assert._shouldEqualWithin Estimated_probability_of_shared_birthday 70}
  }
⟩
