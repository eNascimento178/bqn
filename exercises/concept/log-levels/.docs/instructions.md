# Instructions

Your program writes what it does to a log, and you make the text of its lines.

## 1. Make a line

A line has the level between square brackets, a colon, a space and the message.

Write the function `level Log_line message`:

- `level`: the level
- `message`: the message

The result is the whole line.

```bqn
   "INFO" Log_line "ready"
"[INFO]: ready"
```

## 2. Compare two messages

The log should not have the same message twice in a row.

Write the function `message Same_message next`:

- `message`: the message
- `next`: the message after it

The result says whether they are the same, as one number (`1` or `0`).

```bqn
   "ready" Same_message "ready"
1
```

## 3. Read a priority

Each line can have a priority from 0 to 9, but it is a character.

Write the function `Priority digit`:

- `digit`: the character

The result is the priority, as a number.

```bqn
   Priority '3'
3
```

## 4. Make a message louder

Important messages are in capital letters.

Write the function `Shout word`:

- `word`: a word in lower case

The result is the word in upper case.

```bqn
   Shout "ready"
"READY"
```
