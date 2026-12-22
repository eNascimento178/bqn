⟨Shared_birthday, Random_birthdates, Estimated_probability_of_shared_birthday⟩ ← •Import "baffling_birthdays.bqn"

"sharedBirthday: one birthdate"                                              ! 0 ≡ Shared_birthday ⟨"2000-01-01"⟩
"sharedBirthday: two birthdates with same year, month, and day"              ! 1 ≡ Shared_birthday ⟨"2000-01-01", "2000-01-01"⟩
"sharedBirthday: two birthdates with same year and month, but different day" ! 0 ≡ Shared_birthday ⟨"2012-05-09", "2012-05-17"⟩
"sharedBirthday: two birthdates with same month and day, but different year" ! 1 ≡ Shared_birthday ⟨"1999-10-23", "1988-10-23"⟩
"sharedBirthday: two birthdates with same year, but different month and day" ! 0 ≡ Shared_birthday ⟨"2007-12-19", "2007-04-27"⟩
"sharedBirthday: two birthdates with different year, month, and day"         ! 0 ≡ Shared_birthday ⟨"1997-08-04", "1963-11-23"⟩
"sharedBirthday: multiple birthdates without shared birthday"                ! 0 ≡ Shared_birthday ⟨"1966-07-29", "1977-02-12", "2001-12-25", "1980-11-10"⟩
"sharedBirthday: multiple birthdates with one shared birthday"               ! 1 ≡ Shared_birthday ⟨"1966-07-29", "1977-02-12", "2001-07-29", "1980-11-10"⟩
"sharedBirthday: multiple birthdates with more than one shared birthday"     ! 1 ≡ Shared_birthday ⟨"1966-07-29", "1977-02-12", "2001-12-25", "1980-07-29", "2019-02-12"⟩
"randomBirthdates: generate requested number of birthdates"                  ! ∧´{𝕩=≠Random_birthdates 𝕩}¨↕20
"randomBirthdates: years are not leap years"                                 ! ∧´{y ← •ParseFloat 4↑𝕩 ⋄ ¬(0=4|y)∧(0≠100|y)∨0=400|y}¨Random_birthdates 100
"randomBirthdates: months are random"                                        ! 1<≠⍷{5↓7↑𝕩}¨Random_birthdates 100
"randomBirthdates: days are random"                                          ! 1<≠⍷{8↓𝕩}¨Random_birthdates 100
"estimatedProbabilityOfSharedBirthday: for one person"                       ! 1 > | 0 - Estimated_probability_of_shared_birthday 1
"estimatedProbabilityOfSharedBirthday: among ten people"                     ! 1 > | 11.694818 - Estimated_probability_of_shared_birthday 10
"estimatedProbabilityOfSharedBirthday: among twenty-three people"            ! 1 > | 50.729723 - Estimated_probability_of_shared_birthday 23
"estimatedProbabilityOfSharedBirthday: among seventy people"                 ! 1 > | 99.915958 - Estimated_probability_of_shared_birthday 70

•Out "All tests passed"
