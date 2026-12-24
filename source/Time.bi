'-----------------------------------------------------------------------------------------------------------------------
' Time - Public timing API
' Copyright (c) 2026 Samuel Gomes
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST TIME_MILLISECONDS_PER_SECOND&& = 1000&&

TYPE Time_Clock
    startTime AS DOUBLE
    completedTicks AS _INTEGER64
    fraction AS DOUBLE
END TYPE

DECLARE LIBRARY
    ''' @brief Reads the monotonic millisecond counter from the QB64-PE runtime.
    ''' @return Milliseconds elapsed since runtime clock initialization.
    FUNCTION Time_GetMilliseconds ALIAS "::GetTicks" () AS _INTEGER64
END DECLARE

''' @brief Starts a fixed-step clock with no accumulated time.
''' @param clock Clock to reset.
''' @param currentTime Monotonic time in seconds.
DECLARE SUB Time_ResetClock (clock AS Time_Clock, currentTime AS DOUBLE)

''' @brief Counts due simulation ticks and retains the fractional tick for rendering.
''' @param clock Clock to advance.
''' @param currentTime Monotonic time in seconds.
''' @param updatesPerSecond Simulation frequency in hertz.
''' @return Number of simulation ticks due since the previous call.
DECLARE FUNCTION Time_AdvanceClock (clock AS Time_Clock, currentTime AS DOUBLE, updatesPerSecond AS LONG) AS LONG

''' @brief Measures how often the function is called over successive one-second intervals.
''' @return The most recently measured number of calls per second.
DECLARE FUNCTION Time_MeasureHertz () AS _UNSIGNED LONG
