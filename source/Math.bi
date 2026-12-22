'-----------------------------------------------------------------------------------------------------------------------
' Math - Public math API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------
$INCLUDEONCE

DECLARE FUNCTION Math_GetRandomBetween (minimum AS LONG, maximum AS LONG) AS LONG

TYPE Math_Rect
    left AS LONG
    top AS LONG
    right AS LONG
    bottom AS LONG
END TYPE

DECLARE FUNCTION Math_CheckRectIntersection (firstRect AS Math_Rect, secondRect AS Math_Rect) AS _BYTE
