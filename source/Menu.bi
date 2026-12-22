'-----------------------------------------------------------------------------------------------------------------------
' Menu - Public title, intro, credits and high-score UI
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

DECLARE SUB Menu_Initialize ()
DECLARE FUNCTION Menu_IsEnteringName () AS _BYTE
DECLARE SUB Menu_HandleNameKey (keyCode AS LONG)
DECLARE SUB Menu_ShowTitle ()
DECLARE SUB Menu_CheckHighScore ()
DECLARE SUB Menu_ShowIntro ()
DECLARE SUB Menu_ShowCredits ()
