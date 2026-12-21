module log_levels;

string logLevel(string line)
{
    assert(false, "Please implement the logLevel function");
}

string message(string line)
{
    assert(false, "Please implement the message function");
}

string reformat(string line)
{
    assert(false, "Please implement the reformat function");
}

string shortFormat(string line)
{
    assert(false, "Please implement the shortFormat function");
}

string longFormat(string shortLine)
{
    assert(false, "Please implement the longFormat function");
}

unittest
{
    // Task 1: Get the log level from a log line

    // An error
    assert(logLevel("[ERROR]: Invalid operation") == "ERROR");

    // A warning
    assert(logLevel("[WARNING]: Disk almost full") == "WARNING");

    // Information
    assert(logLevel("[INFO]: File moved") == "INFO");

    // The message names another level
    assert(logLevel("[ERROR]: No INFO found") == "ERROR");
}

unittest
{
    // Task 2: Get the message from a log line

    // An error
    assert(message("[ERROR]: Stack overflow") == "Stack overflow");

    // White space at both ends is removed
    assert(message("[WARNING]:   Disk almost full  \r\n") == "Disk almost full");

    // The message contains a colon
    assert(message("[INFO]: Time: 12:30") == "Time: 12:30");

    // The message contains quotes and brackets
    assert(message("[INFO]: File \"a[1]\" saved") == "File \"a[1]\" saved");
}

unittest
{
    // Task 3: Reformat a log line

    // Information
    assert(reformat("[INFO]: Operation completed") == "Operation completed (info)");

    // A warning
    assert(reformat("[WARNING]: Low memory") == "Low memory (warning)");

    // An error, with extra white space
    assert(reformat("[ERROR]:  Segmentation fault\n") == "Segmentation fault (error)");
}

unittest
{
    // Task 4: Convert to the short format

    // Information is level 1
    assert(shortFormat("[INFO]: File moved") == "1:File moved");

    // A warning is level 2
    assert(shortFormat("[WARNING]: Low memory") == "2:Low memory");

    // An error is level 3
    assert(shortFormat("[ERROR]: Invalid operation") == "3:Invalid operation");

    // White space is removed
    assert(shortFormat("[ERROR]:  Timeout \r\n") == "3:Timeout");
}

unittest
{
    // Task 5: Convert back to the long format

    // Level 1 is information
    assert(longFormat("1:File moved") == "[INFO]: File moved");

    // Level 2 is a warning
    assert(longFormat("2:Disk almost full") == "[WARNING]: Disk almost full");

    // Level 3 is an error
    assert(longFormat("3:Invalid operation") == "[ERROR]: Invalid operation");

    // The message contains digits and a colon
    assert(longFormat("2:Retry 1: failed") == "[WARNING]: Retry 1: failed");
}
