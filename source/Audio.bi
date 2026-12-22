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

''' @brief Loads the MIDI sound bank and game sound effects.
DECLARE SUB Audio_Initialize ()

''' @brief Closes the game sound-effect handles and clears them.
DECLARE SUB Audio_UnloadEffects ()

''' @brief Replaces the current MIDI track with looping playback when music is enabled.
''' @param fileName Path of the MIDI file. An empty string stops the current track.
DECLARE SUB Audio_PlayMusic (fileName AS STRING)

''' @brief Pauses or resumes MIDI playback when music is enabled.
''' @param isPaused _TRUE to pause or _FALSE to resume looping playback.
DECLARE SUB Audio_PauseMusic (isPaused AS _BYTE)
