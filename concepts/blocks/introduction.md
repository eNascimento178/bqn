# Introduction

Code between `{` and `}` is a **block**.
A block that mentions `𝕩` or `𝕨` is a function.

```bqn
   Area ← {𝕨 × 𝕩}
   3 Area 4
12
```

A block can have several statements, on separate lines or separated by `⋄`.
The result is the value of the last one, and names defined inside are local.

```bqn
   Average ← {sum ← +´𝕩 ⋄ sum ÷ ≠𝕩}
   Average 2‿4‿9
5
```

## Headers

A header names the arguments. It ends with `:`, and `𝕊` stands for the function itself.

```bqn
   Area ↩ {width 𝕊 height: width × height}
   3 Area 4
12
```

A header can also take a list apart:

```bqn
   Swap ← {𝕊 a‿b: b‿a}
   Swap 1‿2
⟨ 2 1 ⟩
```

## Recursion

Inside a block, `𝕊` calls the block again.
A block can have several bodies, separated by `;`, and a header with a constant applies only to that argument.

```bqn
   Factorial ← {𝕊 0: 1; 𝕩 × 𝕊 𝕩-1}
   Factorial 5
120
```
