# Instructions append

## Arguments and result

`Tree_from_traversals` takes the preorder traversal as `𝕨` and the inorder one as `𝕩`.
Each is a string, with one character for each node.

It returns the tree.
A tree is either empty, `⟨⟩`, or a list of three values: the character of its root, the left subtree and the right subtree.
For example, `⟨'a', ⟨'i', ⟨⟩, ⟨⟩⟩, ⟨⟩⟩`.

## Errors

`Tree_from_traversals` must fail when the traversals have different lengths, different elements, or repeated elements.

The tests check the message of the error: raise it with `!` and one of these messages:

- `"traversals must have the same length"`
- `"traversals must have the same elements"`
- `"traversals must contain unique items"`
