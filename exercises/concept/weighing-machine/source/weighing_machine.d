module weighing_machine;

class WeighingMachine
{
    // Add the fields and the constructor here

    int precision() const
    {
        assert(false, "Please implement the precision function");
    }

    double weight() const
    {
        assert(false, "Please implement the weight function");
    }

    void weight(double value)
    {
        assert(false, "Please implement the weight function");
    }

    double tareAdjustment() const
    {
        assert(false, "Please implement the tareAdjustment function");
    }

    void tareAdjustment(double value)
    {
        assert(false, "Please implement the tareAdjustment function");
    }

    string displayWeight() const
    {
        assert(false, "Please implement the displayWeight function");
    }
}

unittest
{
    // Task 1: Set the precision

    static if (machineIsDeclared)
    {
        WeighingMachine machine = new WeighingMachine(3);

        // The precision given
        assert(machine.precision == 3);

        WeighingMachine fine = new WeighingMachine(5);

        // Another precision
        assert(fine.precision == 5);

        // The precision is read-only
        assert(!__traits(compiles, machine.precision = 4));
    }
    else
    {
        assert(false, "Please add the fields and the constructor of WeighingMachine");
    }
}

// This checks for the constructor, which the tests use
enum machineIsDeclared = __traits(compiles, {
    WeighingMachine machine = new WeighingMachine(3);
});

unittest
{
    // Task 2: Set the weight

    import std.exception : assertThrown;

    static if (machineIsDeclared)
    {
        WeighingMachine machine = new WeighingMachine(3);

        // A new machine weighs nothing
        assert(machine.weight == 0);

        machine.weight = 60.5;

        // The weight that was set
        assert(machine.weight == 60.5);

        machine.weight = 0;

        // Zero is allowed
        assert(machine.weight == 0);

        machine.weight = 12;

        // A negative weight is refused
        assertThrown!Exception(machine.weight = -10);

        // A refused weight changes nothing
        assert(machine.weight == 12);
    }
}

unittest
{
    // Task 3: Adjust for the tare

    static if (machineIsDeclared)
    {
        WeighingMachine machine = new WeighingMachine(3);

        // The usual adjustment is 5
        assert(machine.tareAdjustment == 5);

        machine.tareAdjustment = -10.5;

        // A negative adjustment is allowed
        assert(machine.tareAdjustment == -10.5);

        machine.tareAdjustment = 0;

        // No adjustment
        assert(machine.tareAdjustment == 0);
    }
}

unittest
{
    // Task 4: Show the weight

    static if (machineIsDeclared)
    {
        WeighingMachine machine = new WeighingMachine(3);
        machine.weight = 60.567;
        machine.tareAdjustment = 10;

        // The adjusted weight, rounded
        assert(machine.displayWeight == "50.567 kg");

        machine.tareAdjustment = -1;

        // A negative adjustment adds weight
        assert(machine.displayWeight == "61.567 kg");

        WeighingMachine coarse = new WeighingMachine(1);
        coarse.weight = 20.26;

        // One digit, with the usual tare
        assert(coarse.displayWeight == "15.3 kg");

        coarse.weight = 2;

        // The result may be negative
        assert(coarse.displayWeight == "-3.0 kg");

        // The text is read-only
        assert(!__traits(compiles, coarse.displayWeight = "1.0 kg"));
    }
}
