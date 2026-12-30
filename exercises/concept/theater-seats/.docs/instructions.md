# Instructions

A theater gets new seats, and you make a plan of them.
The plan is a table, with a row for each row of seats.

## 1. Make a plan

The architect sends the plan as a list of strings, one for each row. All of them have the same length.

Write the function `Make_plan rows`:

- `rows`: the list of strings

The result is the plan, as a table of characters.

```bqn
   Make_plan "abc"‿"def"
┌─
╵"abc
  def"
      ┘
```

## 2. Measure the plan

Write the function `Plan_size plan`:

- `plan`: the plan

The result is a list with the number of rows and the number of columns.

```bqn
   Plan_size 2‿3 ⥊ "abcdef"
⟨ 2 3 ⟩
```

## 3. Number the seats

The first seat is number 1, and the numbers go on from one row to the next.

Write the function `Number_seats rows‿columns`:

- `rows‿columns`: the number of rows and the number of columns

The result is a table with the number of each seat.

```bqn
   Number_seats 2‿3
┌─
╵ 1 2 3
  4 5 6
        ┘
```

## 4. List the columns

The people who clean the theater go from the front to the back.

Write the function `Columns plan`:

- `plan`: the plan

The result is a list with the columns, each of them as a list.

```bqn
   Columns 2‿3 ⥊ "abcdef"
⟨ "ad" "be" "cf" ⟩
```
