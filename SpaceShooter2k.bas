'-----------------------------------------------------------------------------------------------------------------------
' SPACE SHOOTER 2000!
' Copyright (c) 2026 Samuel Gomes
' Copyright (c) 2000 Adam "Gollum" Lonnberg
'-----------------------------------------------------------------------------------------------------------------------

$IF VERSION < 4.8.1 THEN
    $ERROR 'This requires the latest version of QB64-PE from https://github.com/QB64-Phoenix-Edition/QB64pe/releases/latest'
$END IF

OPTION _EXPLICIT
OPTION BASE 1
'$STATIC
$ASSERTS

$VERSIONINFO:ProductName='Space Shooter 2000'
$VERSIONINFO:CompanyName='Samuel Gomes'
$VERSIONINFO:LegalCopyright='Conversion / port copyright (c) 2026 Samuel Gomes'
$VERSIONINFO:LegalTrademarks='All trademarks are property of their respective owners'
$VERSIONINFO:Web='https://github.com/a740g'
$VERSIONINFO:Comments='https://github.com/a740g'
$VERSIONINFO:InternalName='SpaceShooter2k'
$VERSIONINFO:OriginalFilename='SpaceShooter2k.exe'
$VERSIONINFO:FileDescription='Space Shooter 2000 executable'
$VERSIONINFO:FILEVERSION#=2,2,0,0
$VERSIONINFO:PRODUCTVERSION#=2,2,0,0
$EXEICON:'./SpaceShooter2k.ico'

$RESIZE:SMOOTH
$COLOR:32

'$INCLUDE:'source/Assets.bm'
'$INCLUDE:'source/Audio.bm'
'$INCLUDE:'source/Collision.bm'
'$INCLUDE:'source/Config.bm'
'$INCLUDE:'source/Effects.bm'
'$INCLUDE:'source/Game.bm'
'$INCLUDE:'source/Graphics.bm'
'$INCLUDE:'source/Ini.bm'
'$INCLUDE:'source/Input.bm'
'$INCLUDE:'source/Level.bm'
'$INCLUDE:'source/Math.bm'
'$INCLUDE:'source/Menu.bm'
'$INCLUDE:'source/Player.bm'
'$INCLUDE:'source/Time.bm'
'$INCLUDE:'source/Weapon.bm'
'$INCLUDE:'source/World.bm'

Game_Run
END 1
