# Instructions

You play a game about a starship, and you need random values for its adventures.
The results change from one call to the next, so the examples only show one possible result.

## 1. Choose a planet

Each planet belongs to a class, which is a letter.

Write the function `Random_planet classes`:

- `classes`: a string with the letters to choose from

The result is one of the letters, at random.

```bqn
   Random_planet "DHJKLMNRTY"
'K'
```

## 2. Give a ship its number

The registry number of a ship has 4 digits, from 1000 to 9999.

Write the function `Registry_number @`.

The result is a random registry number.

```bqn
   Registry_number @
1701
```

## 3. Choose the away team

Several people leave the ship. The names are chosen one by one, so someone can be chosen more than once.

Write the function `count Away_team crew`:

- `count`: the number of names to choose
- `crew`: the names of the crew

The result is a list with this many random names.

```bqn
   2 Away_team "Data"‿"Troi"‿"Worf"
⟨ "Worf" "Data" ⟩
```
