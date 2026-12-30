# Instructions

You are building a robot that welcomes the guests of a party.

## 1. Welcome a guest on their birthday

Some guests have their birthday today. The robot is polite and shows that it knows their age.

Write the function `name Happy_birthday age`:

- `name`: the name of the guest
- `age`: the age, as a number

The result is the greeting.

```bqn
   "Christiane" Happy_birthday 58
"Happy birthday Christiane! You are now 58 years old!"
```

## 2. Label a table

Each table has a label with its number, always with two digits.

Write the function `Table_label table`:

- `table`: the number of the table, from 1 to 99

The result is the text of the label.

```bqn
   Table_label 4
"Table 04"
```

## 3. Read an age

The guests type their age, so the robot gets it as text.

Write the function `Read_age text`:

- `text`: the digits of the age

The result is the age, as a number.

```bqn
   Read_age "58"
58
```

## 4. Print the guest list

The guest list has two columns: the name, 10 characters wide, and the age, 3 characters wide and aligned to the right.

Write the function `name Guest_line age`:

- `name`: the name of the guest, with at most 10 characters
- `age`: the age, as a number

The result is the line of the guest, with 13 characters.

```bqn
   "Xuan" Guest_line 9
"Xuan        9"
```
