module weighing_machine;

import std.exception : enforce;
import std.format : format;

class WeighingMachine
{
    private int _precision;
    private double _weight = 0;
    private double _tareAdjustment = 5;

    this(int precision)
    {
        _precision = precision;
    }

    int precision() const
    {
        return _precision;
    }

    double weight() const
    {
        return _weight;
    }

    void weight(double value)
    {
        enforce(value >= 0, "weight cannot be negative");
        _weight = value;
    }

    double tareAdjustment() const
    {
        return _tareAdjustment;
    }

    void tareAdjustment(double value)
    {
        _tareAdjustment = value;
    }

    string displayWeight() const
    {
        return format("%.*f kg", _precision, _weight - _tareAdjustment);
    }
}
