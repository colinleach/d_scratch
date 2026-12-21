module authentication_system;

import std.algorithm.sorting : sort;

struct Identity
{
    string email;
    string eyeColor;
}

class Authenticator
{
    private Identity theAdmin;
    private Identity[string] theDevelopers;

    this(Identity admin, Identity[string] developers)
    {
        theAdmin = admin;
        theDevelopers = developers;
    }

    string adminEmail() const
    {
        return theAdmin.email;
    }

    size_t developerCount() const
    {
        return theDevelopers.length;
    }

    ref const(Identity) admin() const
    {
        return theAdmin;
    }

    const(Identity[string]) developers() const
    {
        return theDevelopers;
    }

    immutable(string)[] developerNames() const
    {
        string[] names = theDevelopers.keys;
        sort(names);

        return names.idup;
    }
}
