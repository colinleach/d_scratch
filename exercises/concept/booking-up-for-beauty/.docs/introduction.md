# Introduction

## Dates and Times

`std.datetime` has types for dates, times of day and lengths of time.
An `import` line with no list of names makes everything in the module available.

A `Date` is a day, and a `DateTime` is a day with a time:

```d
import std.datetime;

auto date = Date(2024, 3, 15);                  // year, month, day
auto moment = DateTime(2024, 3, 15, 10, 30, 0); // and hour, minute, second
```

Their parts are read as members:

```d
date.year     // => 2024
date.day      // => 15
moment.hour   // => 10
moment.minute // => 30
moment.date   // => the Date of the moment
```

`date.month` is a named value, such as `Month.mar`.
`cast(int) date.month` is its number, 3, and `format` shows the number for `%d`, but `mar` for `%s`.

### Text

`fromISOExtString` makes a value from text in the ISO format, and `toISOExtString` gives the text back:

```d
Date.fromISOExtString("2024-03-15")              // => Date(2024, 3, 15)
DateTime.fromISOExtString("2024-03-15T10:30:00") // => the same as moment
date.toISOExtString()                            // => "2024-03-15"
```

A text that is not in the format, or a date that does not exist, such as `Date(2023, 2, 30)`, throws a `DateTimeException`, an [exception][concept-exceptions].
It can be caught by that name, with `catch (DateTimeException e)`, or like any other exception, with `catch (Exception e)`.

### Comparing and calculating

Values of the same type compare with `==`, `<` and the others.

A length of time is a `Duration`, made with functions such as `weeks`, `days`, `hours` and `minutes`.
It can be added to a date and time, or subtracted from it:

```d
date + days(20)     // => Date(2024, 4, 4)
moment + hours(5)   // => 15:30 on the same day
```

[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
