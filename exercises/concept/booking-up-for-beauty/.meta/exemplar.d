module booking_up_for_beauty;

import std.datetime;
import std.format : format;

DateTime scheduleAppointment(string text)
{
    return DateTime.fromISOExtString(text);
}

bool isValidDate(string text)
{
    try
    {
        Date.fromISOExtString(text);

        return true;
    }
    catch (DateTimeException e)
    {
        return false;
    }
}

bool hasPassed(DateTime appointment, DateTime now)
{
    return appointment < now;
}

bool isAfternoonAppointment(DateTime appointment)
{
    return appointment.hour >= 12 && appointment.hour < 18;
}

DateTime followUp(DateTime appointment, int weekCount)
{
    return appointment + weeks(weekCount);
}

string description(DateTime appointment)
{
    return format("You have an appointment on %02d/%02d/%d at %02d:%02d",
        appointment.day, cast(int) appointment.month, appointment.year,
        appointment.hour, appointment.minute);
}

Date anniversaryDate(int year)
{
    return Date(year, 9, 15);
}
