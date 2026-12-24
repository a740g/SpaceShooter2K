'-----------------------------------------------------------------------------------------------------------------------
' Space Shooter 2000 test suite
' Copyright (c) 2026 Samuel Gomes
'-----------------------------------------------------------------------------------------------------------------------

$IF VERSION < 4.8.1 THEN
    $ERROR 'This requires QB64-PE 4.8.1 or newer'
$END IF

OPTION _EXPLICIT
OPTION BASE 1
'$STATIC
$LET TEST_CONSOLE_ONLY = TRUE

'$INCLUDE:'Catch.bi'
'$INCLUDE:'../source/Assets.bm'
'$INCLUDE:'../source/Audio.bm'
'$INCLUDE:'../source/Collision.bm'
'$INCLUDE:'../source/Config.bm'
'$INCLUDE:'../source/Effects.bm'
'$INCLUDE:'../source/Game.bm'
'$INCLUDE:'../source/Graphics.bm'
'$INCLUDE:'../source/Ini.bm'
'$INCLUDE:'../source/Input.bm'
'$INCLUDE:'../source/Level.bm'
'$INCLUDE:'../source/Math.bm'
'$INCLUDE:'../source/Menu.bm'
'$INCLUDE:'../source/Player.bm'
'$INCLUDE:'../source/Time.bm'
'$INCLUDE:'../source/Weapon.bm'
'$INCLUDE:'../source/World.bm'

''' @brief Initializes the offscreen scene and game resources for deterministic tests.
SUB Test_InitializeResources ()
    SHARED Audio_Sounds AS Audio_SoundHandles

    Audio_Initialize
    _SNDVOL Audio_Sounds.powerUp, 0
    _SNDVOL Audio_Sounds.energize, 0
    _SNDVOL Audio_Sounds.alarm, 0
    _SNDVOL Audio_Sounds.laser1, 0
    _SNDVOL Audio_Sounds.explosion, 0
    _SNDVOL Audio_Sounds.missile, 0
    _SNDVOL Audio_Sounds.noHit, 0
    _SNDVOL Audio_Sounds.enemyFire, 0
    _SNDVOL Audio_Sounds.laser2, 0
    _SNDVOL Audio_Sounds.pulseCannon, 0
    _SNDVOL Audio_Sounds.playerDies, 0
    _SNDVOL Audio_Sounds.invulnerability, 0
    _SNDVOL Audio_Sounds.invulnerabilityEnd, 0
    _SNDVOL Audio_Sounds.extraLife, 0

    Assets_Load
    World_Initialize
    Weapon_Initialize
    Menu_Initialize
    Player_Initialize
END SUB

''' @brief Clears the current scene and establishes a fresh player for a test.
SUB Test_ResetScene ()
    SHARED Player_State AS Player
    SHARED World_State AS World_StateData
    SHARED Game_IsStarted AS _BYTE
    SHARED Level_Progress AS Level_ProgressState

    DIM emptyPlayer AS Player
    Player_ClearProtections
    Weapon_CancelBomb
    Player_State = emptyPlayer
    Player_State.x = PLAYER_SPAWN_X
    Player_State.y = PLAYER_SPAWN_Y
    Player_State.shields = PLAYER_MAX_SHIELDS
    Player_State.lives = PLAYER_STARTING_LIVES
    World_ClearEntities
    Effects_ResetRun
    Graphics_BeginScene
    Weapon_Initialize
    Player_Initialize
    Game_IsStarted = _FALSE
    Level_Progress.enemiesDestroyed = 0
    World_State.background.isActive = _FALSE
END SUB

''' @brief Checks rectangle intersection and monotonic time.
SUB Test_MathAndTime ()
    TEST_CASE_BEGIN "Math and time: inclusive bounds and monotonic ticks"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM firstRect AS Math_Rect
    DIM secondRect AS Math_Rect
    DIM sample AS LONG
    DIM index AS LONG
    DIM initialTime AS _INTEGER64
    firstRect.l = 10
    firstRect.r = 20
    firstRect.t = 10
    firstRect.b = 20
    secondRect.l = 20
    secondRect.r = 30
    secondRect.t = 15
    secondRect.b = 25
    TEST_CHECK Math_CheckRectIntersection(firstRect, secondRect), "touching edges intersect"
    secondRect.l = 21
    TEST_CHECK_FALSE Math_CheckRectIntersection(firstRect, secondRect), "separate rectangles"
    FOR index = 1 TO 100
        sample = Math_GetRandomBetween(-5, 7)
        TEST_CHECK sample >= -5 _ANDALSO sample <= 7, "random value within inclusive bounds"
    NEXT
    initialTime = Time_GetMilliseconds
    _DELAY 0.01
    TEST_CHECK Time_GetMilliseconds >= initialTime, "monotonic elapsed milliseconds"
    TEST_CHECK Time_MeasureHertz >= 0, "valid update count"
    TEST_CASE_END
END SUB

''' @brief Verifies every level caption and all binary map slots against their source bytes.
SUB Test_Maps ()
    SHARED __Level_State AS __Level_StateData

    TEST_CASE_BEGIN "Levels: all eight binary maps"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM levelNumber AS LONG
    DIM mapData AS STRING
    DIM caption AS STRING
    DIM bytePosition AS LONG
    DIM sectionIndex AS LONG
    DIM slotIndex AS LONG
    DIM matches AS _BYTE
    FOR levelNumber = 1 TO LEVEL_COUNT
        mapData = _READFILE$("./dat/map/level" + _TOSTR$(levelNumber) + ".bin")
        TEST_REQUIRE LEN(mapData) = __LEVEL_MAP_SIZE, "map length " + _TOSTR$(levelNumber)
        IF TEST_ABORTED THEN EXIT FOR
        caption = __Level_ReadMap(levelNumber)
        TEST_CHECK caption = LEFT$(mapData, __LEVEL_CAPTION_LENGTH), "level caption " + _TOSTR$(levelNumber)
        bytePosition = __LEVEL_CAPTION_LENGTH + 1
        matches = _TRUE
        FOR sectionIndex = 0 TO LEVEL_START_SECTION
            FOR slotIndex = 0 TO __LEVEL_SLOTS_PER_SECTION - 1
                IF __Level_State.enemySlots(sectionIndex, slotIndex) <> ASC(mapData, bytePosition) THEN matches = _FALSE
                bytePosition = bytePosition + 1
            NEXT
        NEXT
        FOR sectionIndex = 0 TO LEVEL_START_SECTION
            FOR slotIndex = 0 TO __LEVEL_SLOTS_PER_SECTION - 1
                IF __Level_State.obstacleSlots(sectionIndex, slotIndex) <> ASC(mapData, bytePosition) THEN matches = _FALSE
                bytePosition = bytePosition + 1
            NEXT
        NEXT
        TEST_CHECK matches _ANDALSO bytePosition = LEN(mapData) + 1, "map slots " + _TOSTR$(levelNumber)
    NEXT
    TEST_CASE_END
END SUB

''' @brief Checks configuration persistence in isolated fixtures.
SUB Test_Configuration ()
    SHARED Config_Profile AS Config_ProfileData
    SHARED __Ini_State AS __Ini_FileState

    TEST_CASE_BEGIN "INI and configuration: quoted values and saved preferences"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM originalDirectory AS STRING
    DIM emptyIni AS __Ini_FileState
    DIM emptyProfile AS Config_ProfileData
    DIM lineEnding AS STRING
    DIM fixtureIndex AS LONG
    originalDirectory = _CWD$
    IF NOT _DIREXISTS("scratch") THEN MKDIR "scratch"
    IF NOT _DIREXISTS("scratch/test_main") THEN MKDIR "scratch/test_main"
    CHDIR "scratch/test_main"
    __Ini_State = emptyIni
    _WRITEFILE "settings.ini", "Global=plain" + _STR_CRLF + "[Alpha]" + _STR_CRLF + "Key=old" + _STR_CRLF + "Quoted=" + _CHR_QUOTE + "Alpha [Beta]" + _CHR_QUOTE + _STR_CRLF + "[Beta]" + _STR_CRLF + "Key=second"
    TEST_CHECK Ini_ReadSetting("settings.ini", _STR_EMPTY, "Global") = "plain", "global key"
    TEST_CHECK Ini_ReadSetting("settings.ini", "alpha", "key") = "old", "case-insensitive key"
    TEST_CHECK Ini_ReadSetting("settings.ini", "Alpha", "Quoted") = "Alpha [Beta]", "quoted bracket value"
    Ini_WriteSetting "settings.ini", "Alpha", "Key", "new"
    TEST_CHECK Ini_ReadSetting("settings.ini", "Alpha", "Key") = "new", "replace existing value"
    TEST_CHECK Ini_ReadSetting("settings.ini", "Beta", "Key") = "second", "other section preserved"

    FOR fixtureIndex = 1 TO 2
        IF fixtureIndex = 1 THEN lineEnding = _STR_CRLF ELSE lineEnding = _STR_LF
        __Ini_State = emptyIni
        _WRITEFILE "settings.ini", "Global=plain" + lineEnding + "[Alpha]" + lineEnding + "Key=old" + lineEnding + "Quoted=" + _CHR_QUOTE + "Alpha [Beta]" + _CHR_QUOTE + lineEnding + "[Beta]" + lineEnding + "Key=second"
        Ini_WriteSetting "settings.ini", "Alpha", "Added", "two words"
        TEST_CHECK Ini_ReadSetting("settings.ini", "Alpha", "Added") = "two words", "insert non-final section"
        TEST_CHECK Ini_ReadSetting("settings.ini", "Alpha", "Quoted") = "Alpha [Beta]", "preceding quoted value preserved"
        TEST_CHECK Ini_ReadSetting("settings.ini", "Beta", "Key") = "second", "following section preserved"
        Ini_WriteSetting "settings.ini", "Beta", "Added", "last"
        TEST_CHECK Ini_ReadSetting("settings.ini", "Beta", "Added") = "last", "insert at end of file"
        Ini_WriteSetting "settings.ini", _STR_EMPTY, "Added", "global"
        TEST_CHECK Ini_ReadSetting("settings.ini", _STR_EMPTY, "Added") = "global", "insert global key"
        Ini_WriteSetting "settings.ini", "Gamma", "Added", "new section"
        TEST_CHECK Ini_ReadSetting("settings.ini", "Gamma", "Added") = "new section", "create new section"
        TEST_CHECK Ini_ReadSetting("settings.ini", "Alpha", "Key") = "old", "original key preserved"
    NEXT

    __Ini_State = emptyIni
    Config_Profile = emptyProfile
    _WRITEFILE "config.ini", "[Configuration]" + _STR_LF + "Version=2" + _STR_LF + "ShowFrameRate=0" + _STR_LF + "EnableMIDI=0" + _STR_LF + "EnableGameController=0" + _STR_LF + "[HighScores]" + _STR_LF + "Name0=Pilot" + _STR_LF + "Score0=100"
    Config_Load
    TEST_CHECK_FALSE Config_Profile.mouseEnabled, "legacy configuration defaults mouse to off"
    Config_Profile.showFrameRate = _TRUE
    Config_Profile.joystickEnabled = _TRUE
    Config_Profile.mouseEnabled = _TRUE
    Config_Profile.highScores(0).text = "Test Pilot"
    Config_Profile.highScores(0).score = 123456
    Config_Save
    __Ini_State = emptyIni
    Config_Profile = emptyProfile
    Config_Load
    TEST_CHECK Config_Profile.showFrameRate _ANDALSO Config_Profile.joystickEnabled _ANDALSO Config_Profile.mouseEnabled, "saved input and FPS preferences"
    TEST_CHECK Config_Profile.highScores(0).text = "Test Pilot" _ANDALSO Config_Profile.highScores(0).score = 123456, "saved high score"
    __Ini_State = emptyIni
    Config_Profile = emptyProfile
    CHDIR originalDirectory
    TEST_CASE_END
END SUB

''' @brief Verifies independent shield, weapon and invulnerability effects on hostile damage.
SUB Test_Protection ()
    SHARED Player_State AS Player

    TEST_CASE_BEGIN "Player: protection combinations and independent deadlines"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM mask AS LONG
    DIM currentTime AS _INTEGER64
    DIM expectedShields AS LONG
    DIM expectedWeapon AS LONG
    currentTime = 1000000000000&&
    FOR mask = 0 TO 7
        Test_ResetScene
        Player_State.weaponLevel = PLAYER_MAX_WEAPON_LEVEL
        IF mask AND 1 THEN Player_State.invulnerableUntil = currentTime + PLAYER_INVULNERABILITY_DURATION_MS
        IF mask AND 2 THEN Player_State.shieldProtectedUntil = currentTime + PLAYER_SHIELD_PROTECTION_DURATION_MS
        IF mask AND 4 THEN Player_State.weaponProtectedUntil = currentTime + PLAYER_WEAPON_PROTECTION_DURATION_MS
        expectedShields = PLAYER_MAX_SHIELDS
        expectedWeapon = PLAYER_MAX_WEAPON_LEVEL
        IF (mask AND 3) = 0 THEN expectedShields = expectedShields - WORLD_ENEMY_FIRE_DAMAGE
        IF (mask AND 5) = 0 THEN expectedWeapon = expectedWeapon - 1
        Player_ApplyHit WORLD_ENEMY_FIRE_DAMAGE, currentTime
        TEST_CHECK Player_State.shields = expectedShields, "shield protection mask " + _TOSTR$(mask)
        TEST_CHECK Player_State.weaponLevel = expectedWeapon, "weapon protection mask " + _TOSTR$(mask)
    NEXT
    Player_ClearProtections
    Player_State.invulnerableUntil = currentTime
    Player_State.shieldProtectedUntil = currentTime + 1000&&
    Player_State.weaponProtectedUntil = currentTime + 2000&&
    Player_PauseProtections currentTime
    Player_ResumeProtections 10000&&
    TEST_CHECK Player_State.invulnerableUntil = 0, "expired I is never revived by pause"
    TEST_CHECK Player_State.shieldProtectedUntil = currentTime + 11000&&, "shield remainder restored"
    TEST_CHECK Player_State.weaponProtectedUntil = currentTime + 12000&&, "weapon remainder restored"
    Player_ExpireProtections currentTime + 12000&&
    TEST_CHECK Player_State.shieldProtectedUntil = 0 _ANDALSO Player_State.weaponProtectedUntil = 0, "exact deadline expiration"
    TEST_CHECK __Collision_ExtendProtection(currentTime + 8000&&, currentTime, 15000&&) = currentTime + 23000&&, "additive protection duration"
    TEST_CHECK __Collision_ExtendProtection(9007199254740993&&, currentTime, PLAYER_SHIELD_PROTECTION_DURATION_MS) = 9007199254755993&&, "stacking stays exact beyond double-precision integer range"
    TEST_CASE_END
END SUB

''' @brief Places a power-up inside the player's collision bounds.
''' @param powerUpKind Sprite offset that identifies the collectible.
''' @param slotIndex Index of the power-up slot.
SUB Test_PlacePickup (powerUpKind AS _UNSIGNED LONG, slotIndex AS LONG)
    SHARED Effects_PowerUps() AS Effects_PowerUp
    SHARED Player_State AS Player

    Effects_PowerUps(slotIndex).isActive = _TRUE
    Effects_PowerUps(slotIndex).kind = powerUpKind
    Effects_PowerUps(slotIndex).x = Player_State.x + 12
    Effects_PowerUps(slotIndex).y = Player_State.y + 5
END SUB

''' @brief Checks ordinary pickup upgrades and additive maximum-capacity protection.
SUB Test_Collectibles ()
    SHARED Player_State AS Player

    TEST_CASE_BEGIN "Collectibles: repair, upgrade, protection and inventory"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM previousDeadline AS _INTEGER64
    DIM index AS LONG
    Test_ResetScene
    Player_State.shields = 80
    Test_PlacePickup EFFECTS_POWER_UP_SHIELD, 0
    Collision_Check
    TEST_CHECK Player_State.shields = 100 _ANDALSO Player_State.shieldProtectedUntil = 0, "repair to full only"
    Test_PlacePickup EFFECTS_POWER_UP_SHIELD, 0
    Collision_Check
    previousDeadline = Player_State.shieldProtectedUntil
    TEST_CHECK previousDeadline > Time_GetMilliseconds, "full shields grant protection"
    Test_PlacePickup EFFECTS_POWER_UP_SHIELD, 0
    Collision_Check
    TEST_CHECK Player_State.shieldProtectedUntil = previousDeadline + PLAYER_SHIELD_PROTECTION_DURATION_MS, "shield protection stacks"
    FOR index = 1 TO PLAYER_MAX_WEAPON_LEVEL
        Test_PlacePickup EFFECTS_POWER_UP_WEAPON, 0
        Collision_Check
        TEST_CHECK Player_State.weaponLevel = index _ANDALSO Player_State.weaponProtectedUntil = 0, "ordinary weapon upgrade"
    NEXT
    Test_PlacePickup EFFECTS_POWER_UP_WEAPON, 0
    Collision_Check
    TEST_CHECK Player_State.weaponProtectedUntil > Time_GetMilliseconds, "maximum weapon protection"
    Test_PlacePickup EFFECTS_POWER_UP_INVULNERABILITY, 0
    Collision_Check
    previousDeadline = Player_State.invulnerableUntil
    Test_PlacePickup EFFECTS_POWER_UP_INVULNERABILITY, 0
    Collision_Check
    TEST_CHECK Player_State.invulnerableUntil = previousDeadline + PLAYER_INVULNERABILITY_DURATION_MS, "I stacks"
    Test_PlacePickup EFFECTS_POWER_UP_BOMB, 0
    Collision_Check
    TEST_CHECK Player_State.bombCount = 1, "ordinary bomb stored"
    Player_ClearProtections
    TEST_CASE_END
END SUB

''' @brief Exercises all collectible slots, deferred drops and destruction credit lifecycle.
SUB Test_DestructionCredit ()
    SHARED __Effects_State AS __Effects_StateData
    SHARED Effects_PowerUps() AS Effects_PowerUp
    SHARED Level_Progress AS Level_ProgressState

    TEST_CASE_BEGIN "Collectibles: full pool and deferred destruction credit"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM index AS LONG
    Test_ResetScene
    FOR index = 1 TO 127
        Effects_CreateExplosion 100, 100, 0, _FALSE
    NEXT
    TEST_CHECK Level_Progress.enemiesDestroyed = 127, "credit independent of explosion slots"
    Effects_UpdatePowerUps
    TEST_CHECK __Effects_State.destructionCredit = 27, "four drops spent, excess remains"
    FOR index = 0 TO UBOUND(Effects_PowerUps)
        TEST_CHECK Effects_PowerUps(index).isActive _ANDALSO Effects_PowerUps(index).y = 1.25!, "every allocated slot used once"
    NEXT
    Effects_UpdatePowerUps
    TEST_CHECK __Effects_State.destructionCredit = 27, "full pool preserves credit"
    FOR index = 0 TO UBOUND(Effects_PowerUps)
        TEST_CHECK Effects_PowerUps(index).y = 2.5!, "each pickup advances once per frame"
    NEXT
    Effects_PowerUps(UBOUND(Effects_PowerUps)).isActive = _FALSE
    Effects_UpdatePowerUps
    TEST_CHECK Effects_PowerUps(UBOUND(Effects_PowerUps)).isActive _ANDALSO Effects_PowerUps(UBOUND(Effects_PowerUps)).y = 1.25!, "deferred pickup uses last slot"
    TEST_CHECK __Effects_State.destructionCredit = 2, "partial credit retained"
    Effects_CreateExplosion 100, 100, 0, _TRUE
    TEST_CHECK __Effects_State.destructionCredit = 2 _ANDALSO Level_Progress.enemiesDestroyed = 127, "visual-only explosion grants no credit"
    Effects_ClearTransient
    TEST_CHECK __Effects_State.destructionCredit = 2, "scene cleanup retains partial credit"
    Effects_ResetRun
    TEST_CHECK __Effects_State.destructionCredit = 0, "new run clears credit"
    TEST_CASE_END
END SUB

''' @brief Exercises simultaneous pickups, all three hostile collision paths and obstacle fly-over.
SUB Test_CollisionOrder ()
    SHARED __Effects_State AS __Effects_StateData
    SHARED Effects_PowerUps() AS Effects_PowerUp
    SHARED Player_State AS Player
    SHARED World_State AS World_StateData
    SHARED Level_Progress AS Level_ProgressState

    TEST_CASE_BEGIN "Collisions: simultaneous pickups and hostile damage"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM index AS LONG, mask AS LONG, hitKind AS LONG
    DIM expectedShields AS LONG, expectedWeapon AS LONG
    DIM currentTime AS _INTEGER64
    Test_ResetScene
    Player_State.weaponLevel = PLAYER_MAX_WEAPON_LEVEL
    Test_PlacePickup EFFECTS_POWER_UP_SHIELD, 0
    Test_PlacePickup EFFECTS_POWER_UP_WEAPON, 1
    Test_PlacePickup EFFECTS_POWER_UP_BOMB, 2
    Test_PlacePickup EFFECTS_POWER_UP_INVULNERABILITY, 3
    World_State.enemies(0).hasActiveFire = _TRUE
    World_State.enemies(0).fireX = Player_State.x + 12
    World_State.enemies(0).fireY = Player_State.y + 5
    Collision_Check
    FOR index = 0 TO UBOUND(Effects_PowerUps)
        TEST_CHECK_FALSE Effects_PowerUps(index).isActive, "overlapping pickup consumed"
    NEXT
    TEST_CHECK Player_State.invulnerableUntil > 0 _ANDALSO Player_State.shieldProtectedUntil > 0 _ANDALSO Player_State.weaponProtectedUntil > 0, "all protections activated before hit"
    TEST_CHECK Player_State.bombCount = 1 _ANDALSO Player_State.score = __COLLISION_SHIELD_SCORE + 2 * __COLLISION_UPGRADE_SCORE + __COLLISION_INVULNERABILITY_SCORE, "all pickup rewards granted"
    TEST_CHECK_FALSE World_State.enemies(0).hasActiveFire, "hostile shot consumed in same pass"

    FOR index = 0 TO 2
        Test_ResetScene
        Player_State.weaponLevel = PLAYER_MAX_WEAPON_LEVEL
        SELECT CASE index
            CASE 0: Test_PlacePickup EFFECTS_POWER_UP_SHIELD, 0
            CASE 1: Test_PlacePickup EFFECTS_POWER_UP_WEAPON, 0
            CASE 2: Test_PlacePickup EFFECTS_POWER_UP_BOMB, 0
        END SELECT
        World_State.enemies(0).hasActiveFire = _TRUE
        World_State.enemies(0).fireX = Player_State.x + 12
        World_State.enemies(0).fireY = Player_State.y + 5
        Collision_Check
        expectedShields = PLAYER_MAX_SHIELDS
        expectedWeapon = PLAYER_MAX_WEAPON_LEVEL
        IF index <> 0 THEN expectedShields = expectedShields - WORLD_ENEMY_FIRE_DAMAGE
        IF index <> 1 THEN expectedWeapon = expectedWeapon - 1
        TEST_CHECK Player_State.shields = expectedShields _ANDALSO Player_State.weaponLevel = expectedWeapon, "single pickup affects only its intended damage type"
        TEST_CHECK_FALSE World_State.enemies(0).hasActiveFire, "single pickup does not skip hostile collision"
    NEXT

    FOR hitKind = 1 TO 3
        FOR mask = 0 TO 7
            Test_ResetScene
            Player_State.weaponLevel = PLAYER_MAX_WEAPON_LEVEL
            currentTime = Time_GetMilliseconds
            IF mask AND 1 THEN Player_State.invulnerableUntil = currentTime + PLAYER_INVULNERABILITY_DURATION_MS
            IF mask AND 2 THEN Player_State.shieldProtectedUntil = currentTime + PLAYER_SHIELD_PROTECTION_DURATION_MS
            IF mask AND 4 THEN Player_State.weaponProtectedUntil = currentTime + PLAYER_WEAPON_PROTECTION_DURATION_MS
            expectedShields = PLAYER_MAX_SHIELDS
            expectedWeapon = PLAYER_MAX_WEAPON_LEVEL
            IF (mask AND 3) = 0 THEN expectedShields = expectedShields - WORLD_ENEMY_FIRE_DAMAGE
            IF (mask AND 5) = 0 THEN expectedWeapon = expectedWeapon - 1
            SELECT CASE hitKind
                CASE 1
                    World_State.enemies(0) = World_State.enemyTemplates(0)
                    World_State.enemies(0).x = Player_State.x
                    World_State.enemies(0).y = Player_State.y
                    World_State.enemies(0).collisionDamage = WORLD_ENEMY_FIRE_DAMAGE
                    World_State.enemies(0).isActive = _TRUE
                    World_State.enemies(0).isInvulnerable = _FALSE
                CASE 2
                    World_State.enemies(0).hasActiveFire = _TRUE
                    World_State.enemies(0).fireX = Player_State.x + 12
                    World_State.enemies(0).fireY = Player_State.y + 5
                CASE 3
                    World_State.obstacles(0).hasActiveFire = _TRUE
                    World_State.obstacles(0).fireX = Player_State.x + 12
                    World_State.obstacles(0).fireY = Player_State.y + 5
            END SELECT
            Collision_Check
            TEST_CHECK Player_State.shields = expectedShields _ANDALSO Player_State.weaponLevel = expectedWeapon, "hostile path " + _TOSTR$(hitKind) + " protection mask " + _TOSTR$(mask)
            IF hitKind = 1 THEN
                TEST_CHECK NOT World_State.enemies(0).isActive _ANDALSO __Effects_State.destructionCredit = 1 _ANDALSO Level_Progress.enemiesDestroyed = 1, "ram destroys enemy and earns one credit"
            END IF
        NEXT
    NEXT

    Test_ResetScene
    World_State.enemies(0) = World_State.enemyTemplates(0)
    World_State.enemies(0).isActive = _TRUE
    World_State.enemies(0).isInvulnerable = _TRUE
    World_State.enemies(0).x = Player_State.x
    World_State.enemies(0).y = Player_State.y
    Collision_Check
    TEST_CHECK World_State.enemies(0).isActive _ANDALSO Player_State.score = 0 _ANDALSO __Effects_State.destructionCredit = 0 _ANDALSO Level_Progress.enemiesDestroyed = 0, "invulnerable ram grants no rewards"
    Test_ResetScene
    World_State.obstacles(0) = World_State.obstacleTemplates(0)
    World_State.obstacles(0).isActive = _TRUE
    World_State.obstacles(0).x = Player_State.x
    World_State.obstacles(0).y = Player_State.y
    Collision_Check
    TEST_CHECK Player_State.shields = PLAYER_MAX_SHIELDS, "obstacle body remains fly-over scenery"
    TEST_CASE_END
END SUB

''' @brief Checks automatic bomb scheduling, kill credit and cancellation.
SUB Test_Bombs ()
    SHARED __Weapon_BombState AS __Weapon_BombStateData
    SHARED __Effects_State AS __Effects_StateData
    SHARED Player_State AS Player
    SHARED World_State AS World_StateData
    SHARED Game_IsStarted AS _BYTE

    TEST_CASE_BEGIN "Bombs: queued overflow, damage and cancellation"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM index AS LONG
    Test_ResetScene
    Game_IsStarted = _TRUE
    Player_State.bombCount = PLAYER_MAX_BOMBS
    Weapon_CollectBomb
    Weapon_CollectBomb
    Weapon_CollectBomb
    Weapon_FireBomb
    TEST_CHECK Player_State.isBombActive _ANDALSO Player_State.bombCount = PLAYER_MAX_BOMBS, "overflow detonates without spending inventory"
    TEST_CHECK __Weapon_BombState.pendingBombs = 2, "additional overflow queued once"
    FOR index = 0 TO 2
        World_State.enemies(index) = World_State.enemyTemplates(0)
        World_State.enemies(index).isActive = _TRUE
        World_State.enemies(index).hasActiveFire = _TRUE
        World_State.enemies(index).isInvulnerable = _FALSE
    NEXT
    World_State.enemies(0).hitsToDestroy = 40
    World_State.enemies(1).hitsToDestroy = 1
    World_State.enemies(2).isInvulnerable = _TRUE
    FOR index = 1 TO 13
        Weapon_AdvanceBomb
    NEXT
    TEST_CHECK NOT __Weapon_BombState.whiteFlash _ANDALSO __Weapon_BombState.opacity = GRAPHICS_MAX_ALPHA, "damage applied at flash peak"
    TEST_CHECK World_State.enemies(0).isActive _ANDALSO World_State.enemies(0).hitCount = __WEAPON_BOMB_DAMAGE, "strong enemy survives bomb"
    TEST_CHECK NOT World_State.enemies(1).isActive _ANDALSO __Effects_State.destructionCredit = 1, "only destroyed enemy earns credit"
    TEST_CHECK World_State.enemies(2).isActive _ANDALSO World_State.enemies(2).hitCount = 0, "invulnerable enemy spared"
    TEST_CHECK_FALSE World_State.enemies(0).hasActiveFire, "survivor projectile cleared"
    FOR index = 1 TO 52
        Weapon_AdvanceBomb
    NEXT
    TEST_CHECK __Weapon_BombState.whiteFlash _ANDALSO __Weapon_BombState.opacity = 0 _ANDALSO __Weapon_BombState.pendingBombs = 1, "next automatic bomb starts after previous flash"
    FOR index = 1 TO 13
        Weapon_AdvanceBomb
    NEXT
    TEST_CHECK NOT World_State.enemies(0).isActive _ANDALSO __Effects_State.destructionCredit = 2, "second bomb kills survivor and credits exactly once"
    FOR index = 1 TO 117
        Weapon_AdvanceBomb
    NEXT
    TEST_CHECK NOT Player_State.isBombActive _ANDALSO __Weapon_BombState.pendingBombs = 0, "all queued bombs finish"
    TEST_CHECK __Effects_State.destructionCredit = 2 _ANDALSO Player_State.bombCount = PLAYER_MAX_BOMBS, "third bomb neither repeats credit nor spends inventory"
    Weapon_FireBomb
    TEST_CHECK Player_State.isBombActive _ANDALSO Player_State.bombCount = PLAYER_MAX_BOMBS - 1, "manual bomb consumes one stored bomb"
    Game_IsStarted = _FALSE
    Weapon_AdvanceBomb
    TEST_CHECK __Weapon_BombState.opacity = 0, "ended run cannot advance flash"
    Weapon_CancelBomb
    TEST_CHECK NOT Player_State.isBombActive _ANDALSO __Weapon_BombState.pendingBombs = 0, "cancellation clears animation and queue"
    TEST_CASE_END
END SUB

''' @brief Verifies scene cleanup, respawning, extra-life reset and deadline behavior in real frames.
SUB Test_Lifecycle ()
    SHARED __Effects_State AS __Effects_StateData
    SHARED __Weapon_BombState AS __Weapon_BombStateData
    SHARED __Player_State AS __Player_StateData
    SHARED __Game_State AS __Game_StateData
    SHARED Player_State AS Player
    SHARED World_State AS World_StateData
    SHARED Weapon_Projectiles AS Weapon_ProjectilePool
    SHARED Effects_PowerUps() AS Effects_PowerUp
    SHARED Level_Progress AS Level_ProgressState
    SHARED Game_IsStarted AS _BYTE
    SHARED Config_Profile AS Config_ProfileData

    TEST_CASE_BEGIN "Lifecycle: transitions, respawn, protection timing and restart"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM index AS LONG
    DIM currentTime AS _INTEGER64
    Test_ResetScene
    Game_IsStarted = _TRUE
    Player_State.bombCount = PLAYER_MAX_BOMBS
    Weapon_CollectBomb
    Weapon_CollectBomb
    World_State.enemies(0).isActive = _TRUE
    World_State.enemies(0).hasActiveFire = _TRUE
    World_State.obstacles(0).isActive = _TRUE
    World_State.obstacles(0).hasActiveFire = _TRUE
    World_State.background.isActive = _TRUE
    Weapon_Projectiles.guidedMissiles(0).isActive = _TRUE
    Weapon_Projectiles.guidedMissiles(0).hasTarget = _TRUE
    Weapon_Projectiles.laser3Shots(0).isStillColliding = _TRUE
    Test_PlacePickup EFFECTS_POWER_UP_SHIELD, 0
    Effects_CreateExplosion 100, 100, 0, _FALSE
    Effects_UpdateHits _TRUE, 100, 100
    currentTime = Time_GetMilliseconds
    Player_State.invulnerableUntil = currentTime + 15000&&
    Player_State.shieldProtectedUntil = currentTime + 15000&&
    Player_State.weaponProtectedUntil = currentTime + 15000&&
    __Level_ClearScene
    TEST_CHECK NOT World_State.enemies(0).isActive _ANDALSO NOT World_State.enemies(0).hasActiveFire, "level clears enemies and shots"
    TEST_CHECK NOT World_State.obstacles(0).isActive _ANDALSO NOT World_State.obstacles(0).hasActiveFire _ANDALSO NOT World_State.background.isActive, "level clears obstacles, shots and background"
    TEST_CHECK NOT Weapon_Projectiles.guidedMissiles(0).isActive _ANDALSO NOT Weapon_Projectiles.guidedMissiles(0).hasTarget _ANDALSO NOT Weapon_Projectiles.laser3Shots(0).isStillColliding, "level clears projectile state"
    TEST_CHECK NOT Effects_PowerUps(0).isActive _ANDALSO NOT __Effects_State.explosions(0).isActive _ANDALSO NOT __Effects_State.hits(0).isActive, "level clears transient effects"
    TEST_CHECK Player_State.invulnerableUntil = 0 _ANDALSO Player_State.shieldProtectedUntil = 0 _ANDALSO Player_State.weaponProtectedUntil = 0, "level clears protections"
    TEST_CHECK NOT Player_State.isBombActive _ANDALSO __Weapon_BombState.pendingBombs = 0 _ANDALSO Player_State.bombCount = PLAYER_MAX_BOMBS, "level cancels bomb but retains inventory"
    TEST_CHECK __Effects_State.destructionCredit = 1, "level carries partial credit"

    Player_State.score = __PLAYER_EXTRA_LIFE_SCORE + 1
    Player_UpdateExtraLife
    TEST_CHECK Player_State.lives = PLAYER_STARTING_LIVES + 1 _ANDALSO __Player_State.extraLifeMessageUntil > 0, "extra life awarded"
    Player_Initialize
    TEST_CHECK __Player_State.nextExtraLifeScore = __PLAYER_EXTRA_LIFE_SCORE _ANDALSO __Player_State.extraLifeMessageUntil = 0, "new run resets threshold and notification"
    Player_State.lives = PLAYER_STARTING_LIVES
    Player_UpdateExtraLife
    TEST_CHECK Player_State.lives = PLAYER_STARTING_LIVES + 1, "first extra life available again"

    Level_Progress.currentLevel = 1
    Level_Progress.currentSection = LEVEL_START_SECTION
    Level_Progress.frameCount = 0
    __Game_State.fadeInPending = _FALSE
    Weapon_CollectBomb
    Weapon_CollectBomb
    currentTime = Time_GetMilliseconds
    Player_State.invulnerableUntil = currentTime + 30&&
    Player_State.shieldProtectedUntil = currentTime + 30&&
    Player_State.weaponProtectedUntil = currentTime + 30&&
    __Game_State.isFrameRateUncapped = _FALSE
    __Game_UpdateFrame
    _DELAY 0.04
    __Game_UpdateFrame
    TEST_CHECK Player_State.invulnerableUntil = 0 _ANDALSO Player_State.shieldProtectedUntil = 0 _ANDALSO Player_State.weaponProtectedUntil = 0, "capped bomb frames expire all timers"
    currentTime = Time_GetMilliseconds
    Player_State.invulnerableUntil = currentTime + 30&&
    Player_State.shieldProtectedUntil = currentTime + 30&&
    Player_State.weaponProtectedUntil = currentTime + 30&&
    __Game_State.isFrameRateUncapped = _TRUE
    __Game_UpdateFrame
    _DELAY 0.04
    __Game_UpdateFrame
    TEST_CHECK Player_State.invulnerableUntil = 0 _ANDALSO Player_State.shieldProtectedUntil = 0 _ANDALSO Player_State.weaponProtectedUntil = 0, "uncapped bomb frames expire all timers"
    __Game_State.isFrameRateUncapped = _FALSE

    Player_State.lives = 2
    Player_State.shields = 0
    Weapon_Projectiles.guidedMissiles(0).hasTarget = _TRUE
    __Game_UpdateFrame
    TEST_CHECK Player_State.lives = 1 _ANDALSO Player_State.shields = PLAYER_MAX_SHIELDS _ANDALSO Player_State.weaponLevel = 0, "life loss resets ship"
    TEST_CHECK NOT Player_State.isBombActive _ANDALSO __Weapon_BombState.pendingBombs = 0 _ANDALSO NOT Weapon_Projectiles.guidedMissiles(0).hasTarget, "respawn cancels bombs and clears shots"
    TEST_CHECK __Effects_State.destructionCredit = 1, "respawn retains partial destruction credit"
    __Game_UpdateFrame
    __Game_DrawFrame 1!
    TEST_CHECK POINT(__GAME_HUD_SHIELD_X + 1, __GAME_HUD_TOP + 1) = _RGB32(0, 0, _UBYTE_MAX), "next frame has fully rendered shield HUD"

    FOR index = 0 TO UBOUND(Config_Profile.highScores)
        Config_Profile.highScores(index).score = _LONG_MAX
    NEXT
    Player_State.bombCount = PLAYER_MAX_BOMBS
    Weapon_CollectBomb
    Weapon_CollectBomb
    __Game_Reset
    TEST_CHECK NOT Game_IsStarted _ANDALSO NOT Player_State.isBombActive _ANDALSO __Weapon_BombState.pendingBombs = 0, "confirmed run reset cancels active and queued bombs"
    TEST_CHECK __Effects_State.destructionCredit = 0, "run reset clears destruction credit"
    __Game_State.fadeInPending = _FALSE
    TEST_CASE_END
END SUB

''' @brief Verifies fixed-step timing across short, long and irregular display intervals.
SUB Test_FixedStepClock ()
    TEST_CASE_BEGIN "Timing: fixed ticks, fractional progress and clock reset"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM clock AS Time_Clock
    DIM index AS LONG, updates AS LONG
    Time_ResetClock clock, 100#
    TEST_CHECK Time_AdvanceClock(clock, 100#, GAME_UPDATES_PER_SECOND) = 0, "no time elapsed"
    TEST_CHECK Time_AdvanceClock(clock, 100.125#, GAME_UPDATES_PER_SECOND) = 6, "catch up on a slow render"
    TEST_CHECK clock.fraction = 0.5#, "interpolation retains half a tick"
    TEST_CHECK Time_AdvanceClock(clock, 101#, GAME_UPDATES_PER_SECOND) = 46, "all remaining updates are due"
    Time_ResetClock clock, 300#
    TEST_CHECK clock.fraction = 0 _ANDALSO clock.completedTicks = 0, "pause discards earlier elapsed time"
    FOR index = 1 TO 10000
        updates = updates + Time_AdvanceClock(clock, 300# + index / 1000#, GAME_UPDATES_PER_SECOND)
    NEXT
    TEST_CHECK updates = 10 * GAME_UPDATES_PER_SECOND, "no drift over ten seconds of fast rendering"
    TEST_CASE_END
END SUB

''' @brief Verifies that rendering interpolates positions without mutating the recorded scene.
SUB Test_SceneInterpolation ()
    SHARED __Graphics_ItemCount AS LONG

    TEST_CASE_BEGIN "Timing: interpolated positions and scene reuse"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM index AS LONG
    Graphics_BeginScene
    Graphics_QueuePoint 10, 20, 8, White
    FOR index = 1 TO 700
        Graphics_QueuePoint 40, 80, 0, Cyan
    NEXT
    CLS
    Graphics_DrawScene 0!
    TEST_CHECK POINT(10, 12) = White, "previous tick position"
    CLS
    Graphics_DrawScene 0.5!
    TEST_CHECK POINT(10, 16) = White, "halfway between ticks"
    CLS
    Graphics_DrawScene 1!
    TEST_CHECK POINT(10, 20) = White _ANDALSO POINT(40, 80) = Cyan, "current position and final draw item"
    TEST_CHECK __Graphics_ItemCount = 701, "drawing preserves the scene across buffer growth"
    Graphics_BeginScene
    TEST_CHECK __Graphics_ItemCount = 0, "next tick replaces the previous scene"
    TEST_CASE_END
END SUB

''' @brief Runs identical gameplay against different display schedules and both limit modes.
SUB Test_GameTiming ()
    SHARED __Game_State AS __Game_StateData
    SHARED __Player_State AS __Player_StateData
    SHARED __Weapon_BombState AS __Weapon_BombStateData
    SHARED __Level_State AS __Level_StateData
    SHARED Game_IsStarted AS _BYTE
    SHARED Level_Progress AS Level_ProgressState
    SHARED Effects_PowerUps() AS Effects_PowerUp
    SHARED Player_State AS Player
    SHARED Weapon_Projectiles AS Weapon_ProjectilePool

    TEST_CASE_BEGIN "Timing: identical gameplay at different display rates"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    DIM emptyGame AS __Game_StateData
    DIM sectionIndex AS LONG, slotIndex AS LONG
    DIM scenario AS LONG, displayRate AS LONG, frame AS LONG
    DIM initialTime AS DOUBLE
    FOR sectionIndex = LEVEL_START_SECTION - 2 TO LEVEL_START_SECTION - 1
        FOR slotIndex = 0 TO __LEVEL_SLOTS_PER_SECTION - 1
            __Level_State.enemySlots(sectionIndex, slotIndex) = __LEVEL_EMPTY_SLOT
            __Level_State.obstacleSlots(sectionIndex, slotIndex) = __LEVEL_EMPTY_SLOT
        NEXT
    NEXT

    FOR scenario = 1 TO 4
        SELECT CASE scenario
            CASE 1: displayRate = 30
            CASE 2: displayRate = 60
            CASE 3: displayRate = 144
            CASE 4: displayRate = 1000
        END SELECT
        Test_ResetScene
        __Game_State = emptyGame
        Game_IsStarted = _TRUE
        Level_Progress.currentLevel = 1
        Level_Progress.currentSection = LEVEL_START_SECTION
        Level_Progress.frameCount = 0
        Player_State.bombCount = PLAYER_MAX_BOMBS
        Weapon_CollectBomb
        Player_State.invulnerableUntil = Time_GetMilliseconds + PLAYER_INVULNERABILITY_DURATION_MS
        Effects_PowerUps(0).isActive = _TRUE
        Effects_PowerUps(0).x = 20
        Effects_PowerUps(0).y = 10
        Effects_PowerUps(0).kind = EFFECTS_POWER_UP_SHIELD
        Weapon_Projectiles.laser1Shots(0).isActive = _TRUE
        Weapon_Projectiles.laser1Shots(0).x = 50
        Weapon_Projectiles.laser1Shots(0).y = 450
        __Game_State.frameReady = _TRUE
        initialTime = 100#
        Time_ResetClock __Game_State.clock, initialTime
        IF scenario = 4 THEN Game_ToggleFrameRateLimit
        FOR frame = 1 TO displayRate
            __Game_AdvanceTime initialTime + frame / CDBL(displayRate)
            __Game_DrawFrame __Game_State.clock.fraction
        NEXT
        TEST_CHECK Level_Progress.currentSection = LEVEL_START_SECTION - 2 _ANDALSO Level_Progress.frameCount = 12, "52 gameplay ticks at " + _TOSTR$(displayRate) + " FPS"
        TEST_CHECK Effects_PowerUps(0).y = 10 + GAME_UPDATES_PER_SECOND * __EFFECTS_POWER_UP_SPEED, "pickup movement follows ticks"
        TEST_CHECK_FALSE Weapon_Projectiles.laser1Shots(0).isActive, "laser travels the same distance"
        TEST_CHECK __Weapon_BombState.opacity = 60 _ANDALSO NOT __Weapon_BombState.whiteFlash, "bomb advances at the simulation rate"
        TEST_CHECK __Game_State.bombFrame = 6 _ANDALSO __Player_State.invulnerabilityFrame = 2, "HUD and protection animation follow ticks"
        TEST_CHECK Player_State.invulnerableUntil > Time_GetMilliseconds, "rendering preserves protection"
        TEST_CHECK __Game_State.isFrameRateUncapped = (scenario = 4), "display mode stays independent"
    NEXT
    Game_RequestClockReset
    __Game_PresentFrame
    TEST_CHECK __Game_State.clock.completedTicks = 0 _ANDALSO __Game_State.clock.fraction = 0, "resume discards time spent waiting"
    __Game_AdvanceTime __Game_State.clock.startTime + 0.01#
    TEST_CHECK Level_Progress.frameCount = 12, "no catch-up burst after a pause"
    Game_ToggleFrameRateLimit
    TEST_CHECK_FALSE __Game_State.isFrameRateUncapped, "restore the display limit"
    __Game_AdvanceTime __Game_State.clock.startTime + 0.125#
    TEST_CHECK Level_Progress.frameCount = 18 _ANDALSO __Game_State.clock.fraction = 0.5#, "switching display modes preserves the simulation clock"
    Test_ResetScene
    TEST_CASE_END
END SUB

''' @brief Checks the protection timer display and shield bar pixels.
SUB Test_Hud ()
    SHARED Player_State AS Player

    TEST_CASE_BEGIN "HUD: compact countdowns and shield gradient"
    IF TEST_ABORTED THEN TEST_CASE_END: EXIT SUB

    Test_ResetScene
    TEST_CHECK __Game_FormatProtectionTime(1&&) = "1s", "fractional seconds round up"
    TEST_CHECK __Game_FormatProtectionTime(65000&&) = "1m 5s", "minute display"
    TEST_CHECK __Game_FormatProtectionTime(3660000&&) = "1h 1m", "hour display"
    TEST_CHECK __Game_FormatProtectionTime(_INTEGER64_MAX) = "106751991167d", "large signed deadline"
    Player_State.shields = 50
    CLS
    __Game_DrawHud
    TEST_CHECK POINT(__GAME_HUD_SHIELD_X + 1, __GAME_HUD_TOP + 1) = _RGB32(_UBYTE_MAX - _UBYTE_MAX * 50 / PLAYER_MAX_SHIELDS, 0, _UBYTE_MAX * 50 / PLAYER_MAX_SHIELDS), "shield gradient"
    TEST_CASE_END
END SUB

IF NOT _DIREXISTS("dat/map") _ANDALSO _DIREXISTS("../dat/map") THEN CHDIR ".."
TEST_SET_RNG_SEED 2000~&&
TEST_BEGIN_ALL

DIM testImage AS LONG
testImage = _NEWIMAGE(GRAPHICS_SCREEN_WIDTH, GRAPHICS_SCREEN_HEIGHT, 32)
_DEST testImage
_SOURCE testImage
_PRINTMODE _KEEPBACKGROUND
Test_InitializeResources

Test_MathAndTime
Test_Maps
Test_Configuration
Test_Protection
Test_Collectibles
Test_DestructionCredit
Test_CollisionOrder
Test_Bombs
Test_Lifecycle
Test_Hud
Test_FixedStepClock
Test_SceneInterpolation
Test_GameTiming

Player_ClearProtections
Audio_UnloadEffects
Assets_Unload
_DEST 0
_SOURCE 0
_FREEIMAGE testImage
TEST_END_ALL

