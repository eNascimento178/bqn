# About

Most BQN code works on whole arrays at once.
Some problems still need to repeat a step until a condition holds, and `•_while_` does that.
`F •_while_ C 𝕩` applies `F` again and again, as long as `C` gives 1 for the latest value.

```bqn
   {2 × 𝕩} •_while_ {𝕩 < 100} 3
192
```

This finds the whole square root of 50 with Newton's method: each step averages a guess with 50 divided by it.

```bqn
   {⌊ 2 ÷˜ 𝕩 + ⌊ 50 ÷ 𝕩} •_while_ {50 < 𝕩 × 𝕩} 50
7
```

## Changing names

`↩` gives a new value to a name that already exists.
With a function before it, it applies that function to the old value.

```bqn
   n ← 5
   n ↩ n + 1
6
   n +↩ 10
16
   list ← ⟨⟩
   list ∾↩ 3
⟨ 3 ⟩
```

## A loop that changes names

When the step needs more than one value, the names can be outside the loop, and the step changes them with `↩`.
The argument of the loop is then not used, so both functions have the header `𝕊`.

```bqn
   Factors ← {n ← 𝕩 ⋄ d ← 2 ⋄ f ← ⟨⟩ ⋄ {𝕊: {0 = d|n ? n ↩ n÷d ⋄ f ∾↩ d ; d +↩ 1}} •_while_ {𝕊: n ≥ d×d} @ ⋄ f ∾ (n>1)/⋈n}
   Factors 60
⟨ 2 2 3 5 ⟩
   Factors 13
⟨ 13 ⟩
```

## Until nothing changes

A step that is repeated until its result is the same as its argument reaches a _fixed point_.
Here the ones spread to their neighbours, but only where `mask` is 1:

```bqn
   mask ← 1‿1‿1‿0‿1‿1
   Grow ← {mask ∧ 𝕩 ∨ (»𝕩) ∨ «𝕩}
   Fill ← {next ← Grow 𝕩 ⋄ Fill⍟(next ≢ 𝕩) next}
   Fill 0‿1‿0‿0‿0‿0
⟨ 1 1 1 0 0 0 ⟩
```

`⍟` with a condition calls `Fill` again only while something changed.

## Searching step by step

A breadth-first search keeps the states reached in the last step, and the ones seen before.
This counts the steps from 1 to 10 when each step adds 1 or doubles:

```bqn
   Steps ← {𝕊 goal: seen ← new ← ⟨1⟩ ⋄ k ← 0 ⋄ {𝕊: next ← ⍷∾{⟨𝕩+1, 2×𝕩⟩}¨ new ⋄ new ↩ (¬next ∊ seen)/next ⋄ seen ∾↩ new ⋄ k +↩ 1} •_while_ {𝕊: ¬∨´ goal = new} @ ⋄ k}
   Steps 10
4
```

## The loop must end

A condition that never becomes 0 loops forever.
When a step may fail to make progress, check for it, for example with `!` or by stopping when nothing new was found.
