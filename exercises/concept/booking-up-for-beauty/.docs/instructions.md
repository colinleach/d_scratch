# Instructions

You are writing an appointment scheduler for a beauty salon in New York, which opened on 15 September 2012.
Times use the 24-hour clock.

## 1. Read an appointment

Complete the `scheduleAppointment` function, which takes a `string`, `text`, such as `"2023-07-25T13:45:00"`, and returns the `DateTime` that it describes.

```d
scheduleAppointment("2023-07-25T13:45:00") // => DateTime(2023, 7, 25, 13, 45, 0)
```

## 2. Check a date

Customers type all sorts of things.

Complete the `isValidDate` function, which takes a `string`, `text`, and returns a `bool`: `true` if it is a date that exists, written as `"2023-07-25"`, and `false` otherwise.

```d
isValidDate("2023-02-29") // => false
```

## 3. Has the appointment passed?

Complete the `hasPassed` function, which takes two `DateTime` values, `appointment` and `now`, and returns a `bool`: whether the appointment is before `now`.

```d
hasPassed(DateTime(1999, 12, 31, 9, 0, 0), DateTime(2024, 3, 15, 12, 0, 0)) // => true
```

## 4. Is it in the afternoon?

Complete the `isAfternoonAppointment` function, which takes a `DateTime`, `appointment`, and returns a `bool`.
The afternoon starts at 12:00 and ends before 18:00.

```d
isAfternoonAppointment(DateTime(2023, 3, 29, 15, 0, 0)) // => true
```

## 5. Book a follow-up

Complete the `followUp` function, which takes a `DateTime`, `appointment`, and an `int`, `weekCount`, and returns the `DateTime` that many weeks after the appointment.

```d
followUp(DateTime(2023, 3, 1, 10, 30, 0), 2) // => DateTime(2023, 3, 15, 10, 30, 0)
```

## 6. Describe the appointment

Complete the `description` function, which takes a `DateTime`, `appointment`, and returns a `string` with the date as day, month and year, and the time as hours and minutes.
The day, month, hour and minute always have two digits.

```d
description(DateTime(2023, 3, 29, 15, 0, 0))
// => "You have an appointment on 29/03/2023 at 15:00"
```

## 7. Find the anniversary

Complete the `anniversaryDate` function, which takes an `int`, `year`, and returns the `Date` of the salon's anniversary in that year.

```d
anniversaryDate(2025) // => Date(2025, 9, 15)
```
