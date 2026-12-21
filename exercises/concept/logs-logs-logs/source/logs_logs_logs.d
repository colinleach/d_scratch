module logs_logs_logs;

enum LogLevel
{
    unknown,
    trace,
    debug_,
    info,
    warning,
    error,
    fatal,
}

LogLevel parseLogLevel(string logLine)
{
    assert(false, "Please implement the parseLogLevel function");
}

int shortCode(LogLevel level)
{
    assert(false, "Please implement the shortCode function");
}

LogLevel fromShortCode(int code)
{
    assert(false, "Please implement the fromShortCode function");
}

bool isProblem(LogLevel level)
{
    assert(false, "Please implement the isProblem function");
}

LogLevel escalateLevel(LogLevel level)
{
    assert(false, "Please implement the escalateLevel function");
}

unittest
{
    // Task 1: Give the log levels their numbers

    // The number of unknown
    assert(LogLevel.unknown == 0, "Please give the log levels their numbers");

    // The number of trace
    assert(LogLevel.trace == 1, "Please give the log levels their numbers");

    // The number of debug
    assert(LogLevel.debug_ == 2, "Please give the log levels their numbers");

    // The number of info
    assert(LogLevel.info == 4, "Please give the log levels their numbers");

    // The number of warning
    assert(LogLevel.warning == 5, "Please give the log levels their numbers");

    // The number of error
    assert(LogLevel.error == 6, "Please give the log levels their numbers");

    // The number of fatal
    assert(LogLevel.fatal == 42, "Please give the log levels their numbers");
}

unittest
{
    // Task 2: Parse the log level

    // Trace
    assert(parseLogLevel("[TRC]: Line 84") == LogLevel.trace);

    // Debug
    assert(parseLogLevel("[DBG]: ; expected") == LogLevel.debug_);

    // Info
    assert(parseLogLevel("[INF]: File deleted") == LogLevel.info);

    // Warning
    assert(parseLogLevel("[WRN]: Low disk space") == LogLevel.warning);

    // Error
    assert(parseLogLevel("[ERR]: Stack overflow") == LogLevel.error);

    // Fatal
    assert(parseLogLevel("[FTL]: Not enough memory") == LogLevel.fatal);

    // An unknown level
    assert(parseLogLevel("[XYZ]: Out of context") == LogLevel.unknown);

    // Small letters are unknown
    assert(parseLogLevel("[inf]: File deleted") == LogLevel.unknown);
}

unittest
{
    // Task 3: Get the short code of a level

    // Unknown
    assert(shortCode(LogLevel.unknown) == 0);

    // Debug
    assert(shortCode(LogLevel.debug_) == 2);

    // Info
    assert(shortCode(LogLevel.info) == 4);

    // Fatal
    assert(shortCode(LogLevel.fatal) == 42);
}

unittest
{
    // Task 4: Get the level of a short code

    // The code of trace
    assert(fromShortCode(1) == LogLevel.trace);

    // The code of info
    assert(fromShortCode(4) == LogLevel.info);

    // The code of warning
    assert(fromShortCode(5) == LogLevel.warning);

    // The code of fatal
    assert(fromShortCode(42) == LogLevel.fatal);

    // Zero
    assert(fromShortCode(0) == LogLevel.unknown);

    // A number between two codes
    assert(fromShortCode(3) == LogLevel.unknown);

    // A number above every code
    assert(fromShortCode(100) == LogLevel.unknown);

    // A negative number
    assert(fromShortCode(-1) == LogLevel.unknown);

    // The code of debug
    assert(fromShortCode(2) == LogLevel.debug_);

    // The code of error
    assert(fromShortCode(6) == LogLevel.error);
}

unittest
{
    // Task 5: Spot the problems

    // Unknown is not a problem
    assert(!isProblem(LogLevel.unknown));

    // Trace is not a problem
    assert(!isProblem(LogLevel.trace));

    // Debug is not a problem
    assert(!isProblem(LogLevel.debug_));

    // Info is not a problem
    assert(!isProblem(LogLevel.info));

    // Warning is a problem
    assert(isProblem(LogLevel.warning));

    // Error is a problem
    assert(isProblem(LogLevel.error));

    // Fatal is a problem
    assert(isProblem(LogLevel.fatal));
}

unittest
{
    // Task 6: Escalate a log level

    // Trace becomes debug
    assert(escalateLevel(LogLevel.trace) == LogLevel.debug_);

    // Debug becomes info
    assert(escalateLevel(LogLevel.debug_) == LogLevel.info);

    // Info becomes warning
    assert(escalateLevel(LogLevel.info) == LogLevel.warning);

    // Warning becomes error
    assert(escalateLevel(LogLevel.warning) == LogLevel.error);

    // Error becomes fatal
    assert(escalateLevel(LogLevel.error) == LogLevel.fatal);

    // Fatal stays fatal
    assert(escalateLevel(LogLevel.fatal) == LogLevel.fatal);

    // Unknown stays unknown
    assert(escalateLevel(LogLevel.unknown) == LogLevel.unknown);
}
