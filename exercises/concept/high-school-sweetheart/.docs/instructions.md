# Instructions

It is the last day of school, and you write names and initials on everything: books, tables and trees.

## 1. Split a name

Write the function `Split_name full_name`:

- `full_name`: the first name and the last name, with a space between them

The result is a list with the two names.

```bqn
   Split_name "Jane Kim"
⟨ "Jane" "Kim" ⟩
```

## 2. Find the initials

Write the function `Initials full_name`:

- `full_name`: the first name and the last name, with a space between them

The result is the first letter of each name with a dot, and a space between them.

```bqn
   Initials "Jane Kim"
"J. K."
```

## 3. Write the initials of two people

Write the function `first Couple second`:

- `first`: the full name of the first person
- `second`: the full name of the second person

The result is the initials of both, with ` + ` between them.

```bqn
   "Jane Kim" Couple "Bo Al"
"J. K. + B. A."
```

## 4. Write a list of friends

Write the function `Friends names`:

- `names`: a list of names

The result is the names in one text, with a comma and a space between them.

```bqn
   Friends "Ana"‿"Bo"‿"Eva"
"Ana, Bo, Eva"
```
