# Instructions append

## Arguments and result

BQN has no objects, so a robot is a list of two values: its position `x‿y` and its direction, such as `⟨0‿0, "north"⟩`.

`Create` takes a robot, `𝕩`, and returns it.
`Move` takes a robot as `𝕨` and the instructions as a string `𝕩`, and returns the robot after the moves.
