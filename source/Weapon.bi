'-----------------------------------------------------------------------------------------------------------------------
' Weapon - Public projectiles and weapon API
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------
$INCLUDEONCE

CONST Weapon_LASER_2_WIDTH = 8 'Width of the stage 2 laser fire
CONST Weapon_LASER_2_HEIGHT = 8 'Height of the stage 2 laser fire
CONST Weapon_MISSILE_SIZE = 4 'The width and height of the missile

TYPE Weapon_Projectile
    x AS SINGLE 'X position of the weapon
    y AS SINGLE 'Y position of the weapon
    velocityX AS SINGLE 'The X velocity of the weapon
    velocityY AS SINGLE 'The Y velocity of the weapon
    damage AS _UNSIGNED _BYTE 'How many points of damage this weapon does
    isStillColliding AS _BYTE 'Flag that is set when the weapon has entered a target, and is still within it
    width AS LONG 'Width of the weapon beam in pixels
    height AS LONG 'Height of the weapon beam in pixels
    isActive AS _BYTE 'Set to true if the weapon exists on screen
    targetIndex AS _UNSIGNED _BYTE 'For guided weapons, sets the enemy target index
    hasTarget AS _BYTE 'Flag that is set once a target has been selected for the guided weapon
END TYPE

TYPE Weapon_ProjectilePool
    laser1Shots(0 TO 14) _STATIC AS Weapon_Projectile
    laser2RightShots(0 TO 6) _STATIC AS Weapon_Projectile
    laser2LeftShots(0 TO 6) _STATIC AS Weapon_Projectile
    laser3Shots(0 TO 2) _STATIC AS Weapon_Projectile
    guidedMissiles(0 TO 2) _STATIC AS Weapon_Projectile
END TYPE

DIM SHARED Weapon_projectiles AS Weapon_ProjectilePool

DECLARE SUB Weapon_Initialize
DECLARE SUB Weapon_Fire
DECLARE SUB Weapon_Update
DECLARE SUB Weapon_FireBomb
