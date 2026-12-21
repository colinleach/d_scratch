module logs_logs_logs;

enum LogLevel
{
    unknown = 0,
    trace = 1,
    debug_ = 2,
    info = 4,
    warning = 5,
    error = 6,
    fatal = 42,
}

LogLevel parseLogLevel(string logLine)
{
    switch (logLine[1 .. 4])
    {
        case "TRC":
            return LogLevel.trace;
        case "DBG":
            return LogLevel.debug_;
        case "INF":
            return LogLevel.info;
        case "WRN":
            return LogLevel.warning;
        case "ERR":
            return LogLevel.error;
        case "FTL":
            return LogLevel.fatal;
        default:
            return LogLevel.unknown;
    }
}

int shortCode(LogLevel level)
{
    return level;
}

LogLevel fromShortCode(int code)
{
    switch (code)
    {
        case LogLevel.trace, LogLevel.debug_, LogLevel.info:
        case LogLevel.warning, LogLevel.error, LogLevel.fatal:
            return cast(LogLevel) code;
        default:
            return LogLevel.unknown;
    }
}

bool isProblem(LogLevel level)
{
    return level >= LogLevel.warning;
}

LogLevel escalateLevel(LogLevel level)
{
    final switch (level)
    {
        case LogLevel.trace:
            return LogLevel.debug_;
        case LogLevel.debug_:
            return LogLevel.info;
        case LogLevel.info:
            return LogLevel.warning;
        case LogLevel.warning:
            return LogLevel.error;
        case LogLevel.error:
        case LogLevel.fatal:
            return LogLevel.fatal;
        case LogLevel.unknown:
            return LogLevel.unknown;
    }
}
