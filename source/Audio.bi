'-----------------------------------------------------------------------------------------------------------------------
' Audio - Public sound and music API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$INCLUDEONCE

TYPE Audio_SoundHandles
    laser2 AS LONG
    laser1 AS LONG
    explosion AS LONG
    powerUp AS LONG
    missile AS LONG
    energize AS LONG
    alarm AS LONG
    enemyFire AS LONG
    noHit AS LONG
    pulseCannon AS LONG
    playerDies AS LONG
    invulnerability AS LONG
    invulnerabilityEnd AS LONG
    extraLife AS LONG
END TYPE

DIM SHARED Audio_Sounds AS Audio_SoundHandles

DECLARE SUB Audio_Initialize ()
DECLARE SUB Audio_UnloadEffects ()
DECLARE SUB Audio_PlayMusic (fileName AS STRING)
DECLARE SUB Audio_PauseMusic (isPaused AS _BYTE)
