# Instructions

The machines of a newspaper factory have sensors, and your program watches them.
When something is wrong, a check stops the program with an error.

## 1. Check the humidity

The paper gets wet when the humidity is more than 70 percent.
In that case, give an error with the message `too humid`.

Write the function `Check_humidity percent`:

- `percent`: the humidity

The result is the same number, when it is 70 or less.

```bqn
   Check_humidity 60
60
   Check_humidity 71
Error: too humid
```

## 2. Check the temperature

A machine must not be colder than 0 degrees, and each one has its own upper limit.
Give an error with the message `too cold` or `too hot`.

Write the function `limit Check_temperature degrees`:

- `limit`: the highest temperature that is allowed
- `degrees`: the temperature

The result is the same temperature, when it is allowed.

```bqn
   80 Check_temperature 50
50
   80 Check_temperature 81
Error: too hot
```

## 3. Calculate an average

A sensor that is broken gives an empty list.
Give an error with the message `no readings` for it.

Write the function `Average_reading readings`:

- `readings`: a list of numbers

The result is the average of the readings.

```bqn
   Average_reading 2‿4‿9
5
   Average_reading ⟨⟩
Error: no readings
```
