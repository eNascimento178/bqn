# Instructions

An old spaceship has a control panel with 8 lights, and one number says which of them are on.
Light 0 is worth 1, light 1 is worth 2, light 2 is worth 4, and so on. The number is the sum of the lights that are on.
So with the number 5, the lights 0 and 2 are on.

## 1. Read the door code

The door next to the panel has a code with 4 digits, and you type one digit at a time.

Write the function `Door_digits code`:

- `code`: the code, from 0 to 9999

The result is a list with the 4 digits.

```bqn
   Door_digits 1234
⟨ 1 2 3 4 ⟩
```

## 2. Read the lights

Write the function `Lights panel`:

- `panel`: the number of the panel, from 0 to 255

The result is a list with 8 elements, starting with light 0: `1` if the light is on, and `0` if it is off.

```bqn
   Lights 5
⟨ 1 0 1 0 0 0 0 0 ⟩
```

## 3. Count the lights

Write the function `Lights_on panel`:

- `panel`: the number of the panel, from 0 to 255

The result is the number of lights that are on.

```bqn
   Lights_on 5
2
```

## 4. Set the lights

Write the function `Panel_number lights`:

- `lights`: a list as in the result of the second task, of any length

The result is the number of the panel.

```bqn
   Panel_number 1‿0‿1‿0‿0‿0‿0‿0
5
```
