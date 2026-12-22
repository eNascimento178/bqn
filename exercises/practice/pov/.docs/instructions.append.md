# Instructions append

## Arguments and result

A tree is a list of two values: the label of its root, and the list of the subtrees of its children.
For example, `⟨"parent", ⟨⟨"x", ⟨⟩⟩, ⟨"sibling", ⟨⟩⟩⟩⟩` is a parent with two children.

`From_pov` takes the tree as `𝕨` and a label as `𝕩`, and returns the tree seen from the node with that label.
The children of a node may be in any order: the tests sort them.

`Path_to` takes the tree as `𝕨` and a list of two labels as `𝕩`, `from‿to`.
It returns the labels of the nodes from one to the other, both included.

## Errors

Both functions must fail when a label is not in the tree:

- `From_pov` with the message `"Tree could not be reoriented"`;
- `Path_to` with the message `"No path found"`, whichever of the two labels is missing.
