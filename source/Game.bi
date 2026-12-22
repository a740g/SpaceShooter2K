'-----------------------------------------------------------------------------------------------------------------------
' Game - Public game lifecycle and frame API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST Game_UPDATES_PER_SECOND& = 52&

DIM SHARED Game_IsStarted AS _BYTE

DECLARE SUB Game_Run ()
DECLARE SUB Game_Start ()
DECLARE SUB Game_Exit ()
DECLARE SUB Game_ToggleFrameRateLimit ()
DECLARE SUB Game_UpdateBombFrame (screenMaxX AS LONG, screenMaxY AS LONG, opacity AS LONG, whiteFlash AS _BYTE)
