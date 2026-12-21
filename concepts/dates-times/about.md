# About

[`std.datetime`][ref-phobos-std-datetime] has types for dates, times of day and lengths of time.
Import them with `import std.datetime;`.

## `Date`

A [`Date`][ref-phobos-date] is a day, in the Gregorian calendar, with no time of day:

```d
import std.datetime;

auto date = Date(2024, 3, 15);   // year, month, day

date.year      // => 2024
date.month     // => Month.mar
date.day       // => 15
date.dayOfWeek // => DayOfWeek.fri
```

A date that does not exist is an error: `Date(2023, 2, 30)` throws a `DateTimeException`, with the message "30 is not a valid day in feb in 2023".
`DateTimeException` is another name for `TimeException`, which is the name that an error message shows.
The [Exceptions concept][concept-exceptions] covers exceptions.

`Date.fromISOExtString("2024-12-25")` makes a date from text in the ISO format, `year-month-day`, and throws `DateTimeException` when the text is not one.
`date.toISOExtString()` gives the text back: `"2024-03-15"`.
`writeln` shows a date in another form, as `2024-Mar-15`.

Other members tell about the year and the month:

```d
date.isLeapYear   // => true
date.daysInMonth  // => 31
date.endOfMonth   // => Date(2024, 3, 31)
```

## Comparing and calculating

Dates compare with `==`, `<` and the others:

```d
Date(2024, 3, 15) < Date(2024, 12, 25) // => true
```

The difference of two dates is a *duration*, from [`core.time`][ref-phobos-duration]:

```d
auto gap = Date(2024, 12, 25) - Date(2024, 3, 15);
gap.total!"days"  // => 285
```

`dur!"days"(20)`, or `days(20)`, is a duration, and can be added to a date or subtracted from it:

```d
date + days(20)  // => Date(2024, 4, 4)
date - days(15)  // => Date(2024, 2, 29)
```

`add!"months"(n)` changes a date in place by whole months.
When the day does not exist in the new month, the date rolls over to the next: adding a month to 31 January 2024 gives 2 March:

```d
auto end = Date(2024, 1, 31);
end.add!"months"(1);
end // => Date(2024, 3, 2)
```

## `TimeOfDay` and `DateTime`

`TimeOfDay(10, 30, 15)` is a time, from hour to second, and a [`DateTime`][ref-phobos-datetime] joins a date and a time:

```d
auto dt = DateTime(2024, 3, 15, 10, 30, 0);

dt.date        // => Date(2024, 3, 15)
dt.timeOfDay   // => TimeOfDay(10, 30, 0)
dt + hours(5)  // => 2024-Mar-15 15:30:00
```

## Durations

A `Duration` is a length of time, made with `dur!"unit"(n)`, or one of the short functions `weeks`, `days`, `hours`, `minutes`, `seconds` and `msecs`:

```d
auto d = dur!"hours"(2) + dur!"minutes"(30);

d.total!"minutes"  // => 150
d.total!"seconds"  // => 9000
```

`total!"unit"` gives the whole duration in the unit, with any fraction discarded.
Durations are compared and added like numbers.

## `SysTime`

A [`SysTime`][ref-phobos-systime] is a moment in time, with a time zone.
`Clock.currTime` is the time now, which is different each time that the code runs, so a test cannot expect one particular result from it.
Give such code the time as an argument, so that a test can supply a fixed one:

```d
bool isOver(SysTime end, SysTime now)
{
    return now > end;
}
```

```d
auto end = SysTime(DateTime(2024, 3, 15, 10, 30, 0), UTC());

end.toISOExtString()          // => "2024-03-15T10:30:00Z"
isOver(end, end + minutes(1)) // => true
isOver(end, Clock.currTime)   // => true, as that day has passed
```

## Time zones

`std.datetime` also has types for time zones, in `std.datetime.timezone`.
They are beyond this syllabus: a `Date` has none, and `UTC()` is enough to make a `SysTime`.

[concept-exceptions]: https://exercism.org/tracks/d/concepts/exceptions
[ref-phobos-date]: https://dlang.org/phobos/std_datetime_date.html#.Date
[ref-phobos-datetime]: https://dlang.org/phobos/std_datetime_date.html#.DateTime
[ref-phobos-duration]: https://dlang.org/phobos/core_time.html#.Duration
[ref-phobos-std-datetime]: https://dlang.org/phobos/std_datetime.html
[ref-phobos-systime]: https://dlang.org/phobos/std_datetime_systime.html#.SysTime
