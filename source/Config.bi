'-----------------------------------------------------------------------------------------------------------------------
' Config - Public settings and high-score data
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST CONFIG_HIGH_SCORE_COUNT& = 10& ' Number of high scores
CONST CONFIG_HIGH_SCORE_NAME_LENGTH& = 14& ' The max length of the name in a high score

TYPE Config_HighScore
    text AS STRING
    score AS LONG
END TYPE

TYPE Config_ProfileData
    showFrameRate AS _BYTE
    joystickEnabled AS _BYTE
    mouseEnabled AS _BYTE
    midiEnabled AS _BYTE
    highScores(0 TO CONFIG_HIGH_SCORE_COUNT - 1) AS Config_HighScore
END TYPE

DIM Config_Profile AS Config_ProfileData

''' @brief Loads game settings and high scores, using defaults if the configuration version is missing or incompatible.
DECLARE SUB Config_Load ()

''' @brief Writes the current settings and high-score table to the configuration file.
DECLARE SUB Config_Save ()
