module booking_up_for_beauty;

import std.datetime;

DateTime scheduleAppointment(string text)
{
    assert(false, "Please implement the scheduleAppointment function");
}

bool isValidDate(string text)
{
    assert(false, "Please implement the isValidDate function");
}

bool hasPassed(DateTime appointment, DateTime now)
{
    assert(false, "Please implement the hasPassed function");
}

bool isAfternoonAppointment(DateTime appointment)
{
    assert(false, "Please implement the isAfternoonAppointment function");
}

DateTime followUp(DateTime appointment, int weekCount)
{
    assert(false, "Please implement the followUp function");
}

string description(DateTime appointment)
{
    assert(false, "Please implement the description function");
}

Date anniversaryDate(int year)
{
    assert(false, "Please implement the anniversaryDate function");
}

unittest
{
    // Task 1: Read an appointment

    // A summer afternoon
    assert(scheduleAppointment("2023-07-25T13:45:00")
        == DateTime(2023, 7, 25, 13, 45, 0));

    // Early on New Year's Day
    assert(scheduleAppointment("2024-01-01T08:05:30")
        == DateTime(2024, 1, 1, 8, 5, 30));
}

unittest
{
    // Task 2: Check a date

    // An ordinary date
    assert(isValidDate("2023-07-25"));

    // 29 February in a leap year
    assert(isValidDate("2024-02-29"));

    // 29 February in another year
    assert(!isValidDate("2023-02-29"));

    // A month that does not exist
    assert(!isValidDate("2023-13-01"));

    // Text that is not a date
    assert(!isValidDate("next Friday"));
}

unittest
{
    // Task 3: Has the appointment passed?

    // Years ago
    assert(hasPassed(DateTime(1999, 12, 31, 9, 0, 0), DateTime(2024, 3, 15, 12, 0, 0)));

    // A second ago
    assert(hasPassed(DateTime(2024, 3, 15, 11, 59, 59), DateTime(2024, 3, 15, 12, 0, 0)));

    // Right now
    assert(!hasPassed(DateTime(2024, 3, 15, 12, 0, 0), DateTime(2024, 3, 15, 12, 0, 0)));

    // Later
    assert(!hasPassed(DateTime(2024, 3, 16, 9, 0, 0), DateTime(2024, 3, 15, 12, 0, 0)));
}

unittest
{
    // Task 4: Is it in the afternoon?

    // At 15:00
    assert(isAfternoonAppointment(DateTime(2023, 3, 29, 15, 0, 0)));

    // At noon
    assert(isAfternoonAppointment(DateTime(2023, 3, 29, 12, 0, 0)));

    // At 17:59
    assert(isAfternoonAppointment(DateTime(2023, 3, 29, 17, 59, 0)));

    // Just before noon
    assert(!isAfternoonAppointment(DateTime(2023, 3, 29, 11, 59, 0)));

    // At 18:00
    assert(!isAfternoonAppointment(DateTime(2023, 3, 29, 18, 0, 0)));
}

unittest
{
    // Task 5: Book a follow-up

    // Two weeks later
    assert(followUp(DateTime(2023, 3, 1, 10, 30, 0), 2)
        == DateTime(2023, 3, 15, 10, 30, 0));

    // Into the next year
    assert(followUp(DateTime(2023, 12, 28, 9, 0, 0), 1)
        == DateTime(2024, 1, 4, 9, 0, 0));

    // No weeks at all
    assert(followUp(DateTime(2024, 3, 15, 12, 0, 0), 0) == DateTime(2024, 3, 15, 12, 0, 0));
}

unittest
{
    // Task 6: Describe the appointment

    // An afternoon
    assert(description(DateTime(2023, 3, 29, 15, 0, 0))
        == "You have an appointment on 29/03/2023 at 15:00");

    // Small numbers have two digits
    assert(description(DateTime(2024, 1, 5, 9, 7, 0))
        == "You have an appointment on 05/01/2024 at 09:07");
}

unittest
{
    // Task 7: Find the anniversary

    // In 2025
    assert(anniversaryDate(2025) == Date(2025, 9, 15));

    // The year that the salon opened
    assert(anniversaryDate(2012) == Date(2012, 9, 15));
}
