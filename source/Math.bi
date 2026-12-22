'-----------------------------------------------------------------------------------------------------------------------
' Math - Public math API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

TYPE Math_Rect
    l AS LONG
    t AS LONG
    r AS LONG
    b AS LONG
END TYPE

DECLARE FUNCTION Math_GetRandomBetween (minimum AS LONG, maximum AS LONG) AS LONG
DECLARE FUNCTION Math_CheckRectIntersection (firstRect AS Math_Rect, secondRect AS Math_Rect) AS _BYTE
