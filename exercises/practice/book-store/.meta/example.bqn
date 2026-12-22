prices ← 8×(1+↕5)×100-0‿5‿10‿20‿25          # in cents, for a group of 1 to 5 books

Total ⇐ {
  counts ← ∨+´˘(1+↕5)=⌜𝕩                    # copies of each book, most first
  groups ← counts-1↓counts∾0                 # number of groups of 1 to 5 books
  swap ← (4⊑groups)⌊2⊑groups                 # 5+3 costs more than 4+4
  +´prices×groups+swap×0‿0‿¯1‿2‿¯1
}
