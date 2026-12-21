# Instructions

In this exercise you will be processing log lines.

Each log line is a string of the form `[<LVL>]: <MESSAGE>`, where `<LVL>` is always three characters.

The file declares an enum, `LogLevel`, with a member for each level, and one more, `unknown`, for a line whose level is none of these:

| Member    | Code in the log | Number |
| --------- | --------------- | ------ |
| `unknown` |                 | 0      |
| `trace`   | `TRC`           | 1      |
| `debug_`  | `DBG`           | 2      |
| `info`    | `INF`           | 4      |
| `warning` | `WRN`           | 5      |
| `error`   | `ERR`           | 6      |
| `fatal`   | `FTL`           | 42     |

The member for debug is called `debug_`, because `debug` is a keyword in D.

## 1. Give the log levels their numbers

To save disk space, each level is to be stored as a number.
Change the declaration of `LogLevel`, so that each member has the number in the table as its value.
Keep the members in the same order.

```d
int number = LogLevel.fatal; // => 42
```

## 2. Parse the log level

Complete the `parseLogLevel` function, which takes a log line, `logLine`, a `string`.
It returns the line's level, a `LogLevel`.
If the line's code is none of the six in the table, it returns `LogLevel.unknown`.
The codes are case-sensitive, so `inf` is unknown too.

```d
parseLogLevel("[INF]: File deleted") // => LogLevel.info
```

## 3. Get the short code of a level

Complete the `shortCode` function, which takes a level, `level`, a `LogLevel`, and returns its number, an `int`.

```d
shortCode(LogLevel.error) // => 6
```

## 4. Get the level of a short code

Complete the `fromShortCode` function, which takes a number, `code`, an `int`, and returns the level with that number, a `LogLevel`.
If no level has the number, it returns `LogLevel.unknown`.

```d
fromShortCode(5) // => LogLevel.warning
fromShortCode(3) // => LogLevel.unknown
```

## 5. Spot the problems

The levels from warning to fatal mean that something has gone wrong.

Complete the `isProblem` function, which takes a level, `level`, a `LogLevel`, and returns a `bool`.
It returns `true` for `warning`, `error` and `fatal`, and `false` for the other levels, including `unknown`.

```d
isProblem(LogLevel.error) // => true
isProblem(LogLevel.info)  // => false
```

## 6. Escalate a log level

When a problem keeps happening, its log lines are to be given the next, more serious level.

Complete the `escalateLevel` function, which takes a level, `level`, a `LogLevel`, and returns the next level up, a `LogLevel`.
`fatal` is already the most serious level, so it stays `fatal`, and `unknown` stays `unknown`.

```d
escalateLevel(LogLevel.info)  // => LogLevel.warning
escalateLevel(LogLevel.fatal) // => LogLevel.fatal
```
