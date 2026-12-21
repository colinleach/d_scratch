module name_badges;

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
    assert(false, "Please implement the idPrefix function");
}

string departmentLabel(Nullable!string department)
{
    assert(false, "Please implement the departmentLabel function");
}

string badge(Employee employee)
{
    assert(false, "Please implement the badge function");
}

Nullable!int findId(const Employee[] employees, string name)
{
    assert(false, "Please implement the findId function");
}

int salariesWithoutId(const Employee[] employees)
{
    assert(false, "Please implement the salariesWithoutId function");
}

void revokeId(ref Employee employee)
{
    assert(false, "Please implement the revokeId function");
}

unittest
{
    // Task 1: Label the ID

    // An ID
    assert(idPrefix(Nullable!int(67)) == "[67] - ");

    // Zero is an ID too
    assert(idPrefix(Nullable!int(0)) == "[0] - ");

    // No ID
    assert(idPrefix(Nullable!int.init) == "");
}

unittest
{
    // Task 2: Label the department

    // A department in capitals
    assert(departmentLabel(Nullable!string("Procurement")) == "PROCUREMENT");

    // No department means the owner
    assert(departmentLabel(Nullable!string.init) == "OWNER");
}

unittest
{
    // Task 3: Make a badge

    auto kate = Employee("Katherine", Nullable!int(67), Nullable!string("Strategy"));

    // A full badge
    assert(badge(kate) == "[67] - Katherine - STRATEGY");

    auto rob = Employee("Robert", Nullable!int.init, Nullable!string("Sales"));

    // A new employee
    assert(badge(rob) == "Robert - SALES");

    auto rachel = Employee("Rachel", Nullable!int(204), Nullable!string.init);

    // The owner
    assert(badge(rachel) == "[204] - Rachel - OWNER");

    rachel.id.nullify();

    // An owner with no ID
    assert(badge(rachel) == "Rachel - OWNER");
}

unittest
{
    // Task 4: Find an employee's ID

    const staff = [
        Employee("Ada", Nullable!int(67), Nullable!string("Research"), 100),
        Employee("Bob", Nullable!int.init, Nullable!string("Sales"), 70),
        Employee("Cy", Nullable!int(204), Nullable!string.init, 300),
        Employee("Dee", Nullable!int.init, Nullable!string.init, 50),
    ];

    // An employee with an ID
    assert(findId(staff, "Ada") == Nullable!int(67));

    // An employee later in the list
    assert(findId(staff, "Cy") == Nullable!int(204));

    // An employee with no ID
    assert(findId(staff, "Bob").isNull);

    // A name that is not there
    assert(findId(staff, "Zed").isNull);
}

unittest
{
    // Task 5: Add up the salaries of those with no ID

    const staff = [
        Employee("Ada", Nullable!int(67), Nullable!string("Research"), 100),
        Employee("Bob", Nullable!int.init, Nullable!string("Sales"), 70),
        Employee("Cy", Nullable!int(204), Nullable!string.init, 300),
        Employee("Dee", Nullable!int.init, Nullable!string.init, 50),
    ];

    // Two employees have no ID
    assert(salariesWithoutId(staff) == 120);

    // Nobody is missing an ID
    assert(salariesWithoutId(staff[0 .. 1]) == 0);

    // Nobody at all
    assert(salariesWithoutId([]) == 0);
}

unittest
{
    // Task 6: Revoke an ID

    auto kate = Employee("Katherine", Nullable!int(67), Nullable!string("Strategy"), 90);
    revokeId(kate);

    // The ID is gone
    assert(kate.id.isNull);

    // The rest is unchanged
    assert(kate.name == "Katherine" && kate.department == "Strategy" && kate.salary == 90);

    revokeId(kate);

    // Revoking twice is harmless
    assert(kate.id.isNull);
}
