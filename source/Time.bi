'-----------------------------------------------------------------------------------------------------------------------
' Time - Public timing API
' Copyright (c) 2026 Samuel Gomes
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

DECLARE LIBRARY
    FUNCTION Time_GetMilliseconds ALIAS "::GetTicks" () AS _UNSIGNED _INTEGER64
END DECLARE

DECLARE FUNCTION Time_MeasureHertz () AS _UNSIGNED LONG
