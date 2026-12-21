module authentication_system;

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

    string adminEmail()
    {
        assert(false, "Please implement the adminEmail function");
    }

    size_t developerCount()
    {
        assert(false, "Please implement the developerCount function");
    }

    ref Identity admin()
    {
        assert(false, "Please implement the admin function");
    }

    Identity[string] developers()
    {
        assert(false, "Please implement the developers function");
    }

    string[] developerNames()
    {
        assert(false, "Please implement the developerNames function");
    }
}

unittest
{
    // Task 1: Allow reading a const system

    static if (__traits(compiles, {
        const Authenticator auth = makeSystem();
        string email = auth.adminEmail();
        size_t count = auth.developerCount();
    }))
    {
        const Authenticator auth = makeSystem();

        // The admin's email
        assert(auth.adminEmail() == "admin@ex.ism");

        // The number of developers
        assert(auth.developerCount() == 2);
    }
    else
    {
        assert(false, "Please make adminEmail and developerCount const");
    }
}

// A system with an admin and two developers
Authenticator makeSystem()
{
    return new Authenticator(Identity("admin@ex.ism", "green"), [
        "Bertrand": Identity("bert@ex.ism", "blue"),
        "Anders": Identity("anders@ex.ism", "brown"),
    ]);
}

unittest
{
    // Task 2: Protect the admin

    static if (__traits(compiles, {
        const Authenticator auth = makeSystem();
        string color = auth.admin.eyeColor;
    }))
    {
        Authenticator auth = makeSystem();

        // The admin can be read
        assert(auth.admin.eyeColor == "green");

        // A field of the admin cannot be changed
        assert(!__traits(compiles, auth.admin.email = "x"),
            "The admin can still be changed");

        // The admin cannot be replaced
        assert(!__traits(compiles, auth.admin = Identity("x", "y")),
            "The admin can still be replaced");

        // The admin is not copied, so it has an address
        assert(__traits(compiles, &auth.admin()),
            "admin returns a copy: keep the ref");
    }
    else
    {
        assert(false, "Please make admin const");
    }
}

unittest
{
    // Task 3: Protect the developers

    static if (__traits(compiles, {
        const Authenticator auth = makeSystem();
        string color = auth.developers["Anders"].eyeColor;
    }))
    {
        Authenticator auth = makeSystem();

        // The developers can be read
        assert(auth.developers["Anders"].eyeColor == "brown");

        // A developer cannot be added
        assert(!__traits(compiles, auth.developers["Eve"] = Identity("e", "f")),
            "A developer can still be added");

        // A developer cannot be removed
        assert(!__traits(compiles, auth.developers.remove("Anders")),
            "A developer can still be removed");

        // A developer cannot be changed
        assert(!__traits(compiles, auth.developers["Anders"].email = "x"),
            "A developer can still be changed");
    }
    else
    {
        assert(false, "Please make developers const");
    }
}

unittest
{
    // Task 4: List the developers' names

    static if (__traits(compiles, {
        const Authenticator auth = makeSystem();
        immutable(string)[] names = auth.developerNames();
    }))
    {
        const Authenticator auth = makeSystem();
        auto names = auth.developerNames();

        // The names, in order
        assert(names == ["Anders", "Bertrand"]);

        // The list is of immutable strings
        assert(is(typeof(names[0]) == immutable), "The names are not immutable");

        // A name cannot be overwritten
        assert(!__traits(compiles, names[0] = "Eve"),
            "A name can still be overwritten");

        names ~= "Eve";

        // The caller's list may grow
        assert(names.length == 3);

        // The system is not affected
        assert(auth.developerCount() == 2);
    }
    else
    {
        assert(false, "Please make developerNames const, returning immutable(string)[]");
    }
}
