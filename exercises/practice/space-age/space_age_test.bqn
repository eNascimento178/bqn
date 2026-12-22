⟨Age⟩ ← •Import "space_age.bqn"

"age on Earth"                ! 0.01 > | 31.69 - "Earth" Age 1000000000
"age on Mercury"              ! 0.01 > | 280.88 - "Mercury" Age 2134835688
"age on Venus"                ! 0.01 > | 9.78 - "Venus" Age 189839836
"age on Mars"                 ! 0.01 > | 35.88 - "Mars" Age 2129871239
"age on Jupiter"              ! 0.01 > | 2.41 - "Jupiter" Age 901876382
"age on Saturn"               ! 0.01 > | 2.15 - "Saturn" Age 2000000000
"age on Uranus"               ! 0.01 > | 0.46 - "Uranus" Age 1210123456
"age on Neptune"              ! 0.01 > | 0.35 - "Neptune" Age 1821023456
"invalid planet causes error" ! "Sun" 0∘Age⎊1 680804807

•Out "All tests passed"
