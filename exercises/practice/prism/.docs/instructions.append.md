# Instructions append

## Arguments and result

`Find_sequence` takes the start of the beam as `𝕨`, a list `x‿y‿angle`, and the prisms as `𝕩`, each a list `id‿x‿y‿angle`.
Angles are in degrees.
It returns the ids of the prisms the beam hits, in order.

Positions are not exact: a prism counts as hit when it is very close to the beam.
`•math.Sin` and `•math.Cos` are the trigonometric functions, in radians.
