# Instructions

In this exercise you are going to process lines from a log file.

Each log line is a string of the form `[<LEVEL>]: <MESSAGE>`.
There are three log levels:

- `INFO`
- `WARNING`
- `ERROR`

All the text in this exercise is plain English, with only [ASCII][wiki-ascii] characters.
Each function takes a `string` and returns a `string`.

## 1. Get the log level from a log line

Complete the `logLevel` function, which takes a log line, `line`, and returns its log level, in capital letters as in the line:

```d
logLevel("[ERROR]: Invalid operation") // => "ERROR"
```

## 2. Get the message from a log line

Complete the `message` function, which takes a log line, `line`, and returns its message:

```d
message("[ERROR]: Invalid operation") // => "Invalid operation"
```

Remove any white space at the start and the end of the message:

```d
message("[WARNING]:   Disk almost full\r\n") // => "Disk almost full"
```

The message can contain any other characters, including colons.

## 3. Reformat a log line

Complete the `reformat` function, which takes a log line, `line`, and returns it with the message first, followed by the log level in small letters and in parentheses:

```d
reformat("[INFO]: Operation completed") // => "Operation completed (info)"
```

## 4. Convert to the short format

Another program reads logs in a shorter format: a number in place of the log level, then a colon, then the message.
There is no space after the colon.

| Level     | Number |
| --------- | ------ |
| `INFO`    | 1      |
| `WARNING` | 2      |
| `ERROR`   | 3      |

Complete the `shortFormat` function, which takes a log line, `line`, and returns it in the short format.
The message has no white space at either end, as in task 2.

```d
shortFormat("[ERROR]: Invalid operation") // => "3:Invalid operation"
```

## 5. Convert back to the long format

Complete the `longFormat` function, which takes a log line in the short format, `shortLine`, and returns it in the original format, with one space after the colon:

```d
longFormat("2:Disk almost full") // => "[WARNING]: Disk almost full"
```

[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
