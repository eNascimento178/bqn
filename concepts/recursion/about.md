# About

A function can call itself: inside a block, `𝕊` is the block.
Each recursion needs a case that stops it, usually the first body, chosen with `?` or with a header.

```bqn
   Length ← {0 = ≠𝕩 ? 0 ; 1 + 𝕊 1↓𝕩}
   Length "abc"
3
```

## Case headers

A header with a constant, or with `⟨⟩`, applies only to that value, and it is often the end of the recursion.

```bqn
   Gcd ← {𝕨 𝕊 0: 𝕨 ; 𝕩 𝕊 𝕩|𝕨}
   12 Gcd 18
6
   Sum ← {𝕊 ⟨⟩: 0 ; (⊑𝕩) + 𝕊 1↓𝕩}
   Sum 1‿2‿3
6
```

## Calling by name

`𝕊` is always the innermost block.
To call the outer function from a block inside it, such as one given to `¨`, use its name.

```bqn
   Flatten ← {1 = •Type 𝕩 ? ⋈𝕩 ; ∾ ⟨⟨⟩⟩ ∾ Flatten¨ 𝕩}
   Flatten ⟨1, ⟨2, ⟨3⟩⟩, 4⟩
⟨ 1 2 3 4 ⟩
```

`•Type` is 0 for an array and 1 for a number.
The `⟨⟨⟩⟩` makes sure that `∾` has a list to join even when `𝕩` is empty.

## Trees

A tree can be a list such as `value‿left‿right`, where `left` and `right` are trees too, and `⟨⟩` is the empty tree.
A function on a tree calls itself on each branch.

```bqn
   Leaf ← {⟨𝕩, ⟨⟩, ⟨⟩⟩}
   tree ← ⟨4, ⟨2, Leaf 1, Leaf 3⟩, Leaf 5⟩
   Walk ← {0 = ≠𝕩 ? ⟨⟩ ; v‿l‿r ← 𝕩 ⋄ (Walk l) ∾ ⟨v⟩ ∾ Walk r}
   Walk tree
⟨ 1 2 3 4 5 ⟩
   Depth ← {0 = ≠𝕩 ? 0 ; 1 + ⌈´ Depth¨ 1↓𝕩}
   Depth tree
3
```

## Greedy steps

Some problems take the largest piece that fits, and solve the rest the same way:

```bqn
   values ← 10‿5‿1
   Coins ← {𝕩 = 0 ? ⟨⟩ ; c ← ⊑(values ≤ 𝕩)/values ⋄ c ∾ Coins 𝕩-c}
   Coins 27
⟨ 10 10 5 1 1 ⟩
```

## Trying every choice

A search tries each choice, and calls itself to solve what is left.
Here a left argument says which total the numbers on the right must reach, each used once at most:

```bqn
   Reach ← {t 𝕊 ⟨⟩: t = 0 ; t 𝕊 l: (t 𝕊 1↓l) ∨ (t - ⊑l) 𝕊 1↓l}
   13 Reach 3‿5‿8
1
   10 Reach 3‿5‿8
0
```

## How deep

Each call waits for the one it makes, and CBQN stops a recursion that goes too deep.

```bqn
   Length ↕100000
Error: Stack overflow
```

For long lists, a fold, a scan or a primitive is the better tool: `≠` gives the length at once.
