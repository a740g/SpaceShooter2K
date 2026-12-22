'-----------------------------------------------------------------------------------------------------------------------
' Level - Public level progression API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST LEVEL_START_SECTION& = 999&

TYPE Level_ProgressState
    currentLevel AS _UNSIGNED _BYTE
    currentSection AS LONG
    frameCount AS LONG
    enemiesDestroyed AS LONG
END TYPE

DIM SHARED Level_Progress AS Level_ProgressState

DECLARE SUB Level_Load (levelNumber AS LONG)
DECLARE SUB Level_AdvanceSection ()
