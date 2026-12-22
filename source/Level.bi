'-----------------------------------------------------------------------------------------------------------------------
' Level - Public level progression API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST LEVEL_START_SECTION& = 999&
CONST LEVEL_COUNT& = 8&

TYPE Level_ProgressState
    currentLevel AS _UNSIGNED _BYTE
    currentSection AS LONG
    frameCount AS LONG
    enemiesDestroyed AS LONG
END TYPE

DIM Level_Progress AS Level_ProgressState

''' @brief Loads level data and images, presents the level transition and resets the player position and transient gameplay state.
''' @param levelNumber One-based level number to load.
DECLARE SUB Level_Load (levelNumber AS LONG)

''' @brief Spawns the entities for the current level section or advances to the next level when the section counter is exhausted.
DECLARE SUB Level_AdvanceSection ()
