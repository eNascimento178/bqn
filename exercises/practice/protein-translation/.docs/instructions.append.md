# Instructions append

## Arguments and result

`Proteins` takes an RNA strand, `𝕩`, and returns the list of the names of its proteins.

## Errors

`Proteins` must fail when it meets a codon that is not in the table, or an incomplete one, before a STOP codon.

The tests check the message of the error: raise it with `!` and the message `"Invalid codon"`.
