'-----------------------------------------------------------------------------------------------------------------------
' Effects - Public visual effects and power-up API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------
$INCLUDEONCE

'$INCLUDE:'Math.bi'

CONST EFFECTS_POWER_UP_SHIELD~& = &H0~& 'Constant for the shield powerup
CONST EFFECTS_POWER_UP_WEAPON~& = &H20~& 'Constant for the weapon powerup
CONST EFFECTS_POWER_UP_BOMB~& = &H40~& 'Constant for the bomb powerup
CONST EFFECTS_POWER_UP_INVULNERABILITY~& = &H60~& 'Constant for the invulnerability powerup
CONST EFFECTS_POWER_UP_HEIGHT! = 17! 'Height of the powerups
CONST EFFECTS_POWER_UP_WIDTH! = 16! 'Width of the powerups

TYPE Effects_PowerUp
    x AS SINGLE
    y AS SINGLE
    kind AS _UNSIGNED LONG
    isActive AS _BYTE
END TYPE

DIM SHARED Effects_PowerUps(0 TO 3) AS Effects_PowerUp

DECLARE SUB Effects_ClearPowerUps ()
DECLARE SUB Effects_ClearExplosions ()
DECLARE SUB Effects_UpdatePowerUps (spawnPowerUp AS _BYTE)
DECLARE SUB Effects_CreateExplosion (bounds AS Math_Rect, explosionType AS _UNSIGNED _BYTE, skipScoreCredit AS _BYTE)
DECLARE SUB Effects_UpdateExplosions ()
DECLARE SUB Effects_UpdateHits (spawnHit AS _BYTE, x AS LONG, y AS LONG)
