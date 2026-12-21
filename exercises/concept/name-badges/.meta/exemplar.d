module name_badges;

import std.format : format;
import std.uni : toUpper;
import std.typecons : Nullable;

struct Employee
{
    string name;
    Nullable!int id;
    Nullable!string department;
    int salary;
}

string idPrefix(Nullable!int id)
{
    if (id.isNull)
    {
        return "";
    }

    return format("[%d] - ", id.get);
}

string departmentLabel(Nullable!string department)
{
    return department.get("owner").toUpper;
}

string badge(Employee employee)
{
    return idPrefix(employee.id) ~ employee.name ~ " - " ~ departmentLabel(employee.department);
}

Nullable!int findId(const Employee[] employees, string name)
{
    foreach (employee; employees)
    {
        if (employee.name == name)
        {
            return employee.id;
        }
    }

    return Nullable!int.init;
}

int salariesWithoutId(const Employee[] employees)
{
    int total = 0;

    foreach (employee; employees)
    {
        if (employee.id.isNull)
        {
            total += employee.salary;
        }
    }

    return total;
}

void revokeId(ref Employee employee)
{
    employee.id.nullify();
}
