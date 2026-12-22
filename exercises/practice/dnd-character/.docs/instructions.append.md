# Instructions append

## Arguments and result

`Modifier` takes a score, `𝕩`, and returns its modifier.

`Ability` and `Character` ignore their argument.
`Ability` returns a random score.
`Character` returns a namespace with the fields `strength`, `dexterity`, `constitution`, `intelligence`, `wisdom`, `charisma` and `hitpoints`.
Each field is a number. A block whose body exports names with `⇐` returns a namespace: `{𝕊 ·: a ⇐ 1 ⋄ b ⇐ 2}`.

`•rand.Range` gives random numbers: `4 •rand.Range 6` is a list of four numbers from 0 to 5.
