'-----------------------------------------------------------------------------------------------------------------------
' Time - Public timing API
' Copyright (c) 2026 Samuel Gomes
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST TIME_MILLISECONDS_PER_SECOND~&& = 1000~&&

DECLARE LIBRARY
    ''' @brief Reads the monotonic millisecond counter from the QB64-PE runtime.
    ''' @return Milliseconds elapsed since runtime clock initialization.
    FUNCTION Time_GetMilliseconds ALIAS "::GetTicks" () AS _UNSIGNED _INTEGER64
END DECLARE

''' @brief Measures how often the function is called over successive one-second intervals.
''' @return The most recently measured number of calls per second.
DECLARE FUNCTION Time_MeasureHertz () AS _UNSIGNED LONG
