# Instructions

You are writing the code that prints name badges for the employees of a factory.

The file declares the struct `Employee`, with these fields:

- `name`, a `string`;
- `id`, a `Nullable!int`, empty for a new employee who has no ID yet;
- `department`, a `Nullable!string`, empty for the owner, who is above all departments;
- `salary`, an `int`.

## 1. Label the ID

Complete the `idPrefix` function, which takes a `Nullable!int`, `id`, and returns a `string`: `"[<id>] - "` if there is an ID, and `""` if not.

```d
idPrefix(Nullable!int(67)) // => "[67] - "
idPrefix(Nullable!int.init) // => ""
```

## 2. Label the department

Complete the `departmentLabel` function, which takes a `Nullable!string`, `department`, and returns a `string`: the department in capital letters, or `"OWNER"` if there is none.

```d
departmentLabel(Nullable!string("Procurement")) // => "PROCUREMENT"
departmentLabel(Nullable!string.init)           // => "OWNER"
```

## 3. Make a badge

Complete the `badge` function, which takes an `Employee`, `employee`, and returns a `string`: the ID label, the name, `" - "`, and the department label.

```d
badge(Employee("Robert", Nullable!int.init, Nullable!string("Sales")))
// => "Robert - SALES"
```

## 4. Find an employee's ID

Complete the `findId` function, which takes a `const Employee[]`, `employees`, and a `string`, `name`.
It returns, as a `Nullable!int`, the ID of the employee with that name.
It returns an empty value if there is no such employee, or if the employee has no ID.

```d
Employee[] staff = [Employee("Kate", Nullable!int(67)), Employee("Robert")];
findId(staff, "Kate").get      // => 67
findId(staff, "Robert").isNull // => true
```

## 5. Add up the salaries of those with no ID

Complete the `salariesWithoutId` function, which takes a `const Employee[]`, `employees`, and returns, as an `int`, the total salary of those who have no ID.

```d
Employee kate = Employee("Kate", Nullable!int(67), Nullable!string("Sales"), 90);
Employee robert = Employee("Robert", Nullable!int.init, Nullable!string("Sales"), 50);
salariesWithoutId([kate, robert]) // => 50
```

## 6. Revoke an ID

Complete the `revokeId` function, which takes a `ref Employee`, `employee`, and returns nothing.
It removes the employee's ID, and changes nothing else.

```d
Employee kate = Employee("Kate", Nullable!int(67));
revokeId(kate);
kate.id.isNull // => true
```
