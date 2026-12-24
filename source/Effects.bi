'-----------------------------------------------------------------------------------------------------------------------
' Effects - Public visual effects and power-up API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

CONST EFFECTS_POWER_UP_SHIELD~& = &H0~& 'Constant for the shield powerup
CONST EFFECTS_POWER_UP_WEAPON~& = &H20~& 'Constant for the weapon powerup
CONST EFFECTS_POWER_UP_BOMB~& = &H40~& 'Constant for the bomb powerup
CONST EFFECTS_POWER_UP_INVULNERABILITY~& = &H60~& 'Constant for the invulnerability powerup
CONST EFFECTS_POWER_UP_HEIGHT& = 17& 'Height of the powerups
CONST EFFECTS_POWER_UP_WIDTH& = 16& 'Width of the powerups

TYPE Effects_PowerUp
    x AS SINGLE
    y AS SINGLE
    kind AS _UNSIGNED LONG
    isActive AS _BYTE
END TYPE

DIM Effects_PowerUps(0 TO 3) AS Effects_PowerUp

''' @brief Marks all power-up slots inactive.
DECLARE SUB Effects_ClearPowerUps ()

''' @brief Marks all explosion slots inactive.
DECLARE SUB Effects_ClearExplosions ()

''' @brief Clears active power-ups, explosions and hit flashes while preserving destruction credit.
DECLARE SUB Effects_ClearTransient ()

''' @brief Resets the collectible progress and transient effects for a new run.
DECLARE SUB Effects_ResetRun ()

''' @brief Spawns earned power-ups in free slots, then moves and queues each active pickup once.
DECLARE SUB Effects_UpdatePowerUps ()

''' @brief Creates an explosion in a free slot and updates kill counters when credit is enabled.
''' @param centerX Horizontal center of the explosion in pixels.
''' @param centerY Vertical center of the explosion in pixels.
''' @param explosionType Index of the explosion sprite to display.
''' @param skipDestructionCredit _TRUE to skip kill credit and power-up progress.
DECLARE SUB Effects_CreateExplosion (centerX AS LONG, centerY AS LONG, explosionType AS _UNSIGNED _BYTE, skipDestructionCredit AS _BYTE)

''' @brief Advances and queues active explosions, deactivating completed animations.
DECLARE SUB Effects_UpdateExplosions ()

''' @brief Spawns a hit flash with its sound or advances existing hit flashes.
''' @param spawnHit _TRUE to create a new hit or _FALSE to update existing hits.
''' @param x Horizontal pixel position of a new hit.
''' @param y Vertical pixel position of a new hit.
DECLARE SUB Effects_UpdateHits (spawnHit AS _BYTE, x AS LONG, y AS LONG)
