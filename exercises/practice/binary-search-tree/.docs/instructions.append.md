# Instructions append

## Arguments and result

Both functions take a list of numbers, `𝕩`, and insert them into an empty tree in that order.

`Data` returns the tree.
A tree is either empty, `⟨⟩`, or a list of three values: the data of its root, the left subtree and the right subtree.
For example, inserting `4‿2` gives `⟨4, ⟨2, ⟨⟩, ⟨⟩⟩, ⟨⟩⟩`.

`Sorted_data` returns the data of the tree in order, as a list.
