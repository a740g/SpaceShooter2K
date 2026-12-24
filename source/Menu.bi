'-----------------------------------------------------------------------------------------------------------------------
' Menu - Public title, intro, credits and high-score UI
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

''' @brief Initializes the new-high-score indicator.
DECLARE SUB Menu_Initialize ()

''' @brief Reports whether high-score name entry is active.
''' @return _TRUE during name entry, otherwise _FALSE.
DECLARE FUNCTION Menu_IsEnteringName () AS _BYTE

''' @brief Handles a name-entry key, including letters, digits, spaces, backspace and enter.
''' @param keyCode Key code reported by QB64-PE keyboard input.
DECLARE SUB Menu_HandleNameKey (keyCode AS LONG)

''' @brief Advances the title palette animation by one tick.
DECLARE SUB Menu_UpdateTitle ()

''' @brief Draws the animated title screen, controls and high-score table.
DECLARE SUB Menu_ShowTitle ()

''' @brief Checks score qualification, processes name entry and saves a newly completed high score.
DECLARE SUB Menu_CheckHighScore ()

''' @brief Draws the current high-score name entry prompt.
DECLARE SUB Menu_DrawHighScore ()

''' @brief Displays the opening story and waits for the player to press enter.
DECLARE SUB Menu_ShowIntro ()

''' @brief Displays the closing credits with screen fades.
DECLARE SUB Menu_ShowCredits ()
