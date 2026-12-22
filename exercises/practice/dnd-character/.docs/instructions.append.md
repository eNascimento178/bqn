# Instructions append

## Arguments and result

`Modifier` takes a score, `𝕩`, and returns its modifier.

`Ability` and `Character` ignore their argument.
`Ability` returns a random score.
`Character` returns a list of seven numbers: strength, dexterity, constitution, intelligence, wisdom, charisma and hitpoints, in that order.

`•rand.Range` gives random numbers: `4 •rand.Range 6` is a list of four numbers from 0 to 5.
