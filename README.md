# SPACE SHOOTER 2000

This is a [QB64-PE](https://www.qb64phoenix.com) source port of the [Space Shooter 2000](https://github.com/a740g/SpaceShooter2K) game originally written in [Visual Basic 6](https://winworldpc.com/product/microsoft-visual-bas/60) and distributed with Microsoft's [DirectX 7 SDK](https://github.com/oxiKKK/dx7sdk).

![Screenshot](screenshots/screenshot1.png)
![Screenshot](screenshots/screenshot2.png)
![Screenshot](screenshots/screenshot3.png)
![Screenshot](screenshots/screenshot4.png)

The original [Visual Basic 6](https://winworldpc.com/product/microsoft-visual-bas/60) source code is available [here](https://github.com/oxiKKK/dx7sdk/tree/main/dx7sdk-700.1/samples/multimedia/vbsamples/dxmisc/src/spaceshooter) and [here](https://github.com/orbitersim/orbiter/tree/main/Extern/mssdk_dx7/samples/Multimedia/VBSamples/DXMisc/src/SpaceShooter).

## FEATURES

- Native support for Windows, Linux, and macOS.
- No dependencies on [DirectX](https://en.wikipedia.org/wiki/DirectX).
- Leverages native [QB64-PE](https://www.qb64phoenix.com) graphics and sound functions.
- Runs in 32-bit color (32bpp) mode, unlike the original 8-bit color (8bpp) mode.
- MIDI playback handled using QB64-PE's built-in MIDI support.
- No sound buffer copy limitations, unlike the original version.
- Supports fullscreen toggle with `Alt + Enter`.
- Supports keyboard, native game controller, and optional relative mouse controls.
- Uses the original transformation sprite sheets for the ship's upper weapon-upgrade tiers.
- Rewards extra shield and weapon pickups at maximum strength with temporary, stackable protection.

## USAGE

1. Clone the repository to your desired directory:

    ```sh
    git clone https://github.com/a740g/SpaceShooter2K.git
    ```

2. Open a terminal and navigate to the repository directory.
3. Compile and run the game with GNU Make and QB64-PE:

    ```sh
    make run
    ```

    Alternatively, open `SpaceShooter2k.bas` in the QB64-PE IDE and press `F5`.

## TESTS

Run the Catch-based regression suite using the same QB64-PE toolchain as the game.

```sh
make test
make test ARGS="Collectibles"
```

The second command runs cases matching the supplied filter. Tests use an offscreen scene and isolated configuration fixtures in `scratch/test_main`. GitHub Actions builds, tests and packages the game for Linux x64, Windows x64 and arm64, and macOS arm64.

## CONTROLS

Enable controller input with `J` and mouse input with `C` on the title screen. These preferences are saved with the game configuration.

| Action | Keyboard | Gamepad | Mouse |
| --- | --- | --- | --- |
| Move | Arrow keys | Left stick or D-pad | Move mouse |
| Fire | Space | A | Left button |
| Bomb | Ctrl | B | Right button |
| Pause | Backspace | Start | Middle button |
| Start or continue | Enter | A or Start | Left button |
| Exit or end a run | Esc | Back | Esc on the keyboard |

Unmapped joysticks use the first two axes and buttons 1–4 for fire, bomb, pause and exit. The mouse is captured during active gameplay and released during menus, pauses and focus changes. Type high-score names using the keyboard. Use `M` to toggle music, `F` to toggle the frame-rate display and `X` to toggle the frame-rate limit on the title screen.

## COLLECTIBLES

| Pickup | Effect |
| --- | --- |
| I | Grants 15 seconds of invulnerability to shield damage and weapon downgrades. |
| B | Adds a bomb to the four-bomb inventory. An extra bomb detonates automatically. |
| S | Restores 20 shield points up to 100%. At full shields, grants 15 seconds of shield-damage protection. |
| W | Adds one weapon upgrade. At maximum weapon level, grants 15 seconds of protection against weapon downgrades. |

Additional qualifying pickups extend their own protection by 15 seconds. All three timers run independently, appear at the bottom of the HUD, and warn in orange-red during the last three seconds. Shield protection also highlights the shield-bar outline. Pausing freezes the timers. Losing a life, advancing to a new level, and ending a run clear every protection.

Every 25 qualifying enemy or obstacle destructions earns a collectible. If all four slots are occupied, the drop waits for a free slot. Partial destruction credit and waiting drops carry across lives and levels, and a new run resets the credit. All overlapping pickups are collected before hostile contact is resolved. Extra bombs collected during a bomb flash detonate in sequence as each flash completes.

The ship flies over background obstacles. Their projectiles can damage the player, consistent with the original collision rules.

## NOTES

- Requires [QB64-PE 4.8.1 or newer](https://github.com/QB64-Phoenix-Edition/QB64pe/releases/latest).
- The [QB64-PE coding style guide](docs/CODING_STYLE.md) describes the project's source conventions and compiler workarounds.
- Outstanding gameplay improvements and the source refactor checklist are documented in [TODO.md](TODO.md).

## ASSETS

Icon designed by [Everaldo / Yellowicon](https://iconarchive.com/artist/everaldo.html).

## CREDITS

Special thanks to [David Coleman](https://www.youtube.com/user/TheFieryDreamer) for his [YouTube Playthrough](https://www.youtube.com/watch?v=LnUwmS-mYPA), which greatly assisted in the porting process.

## ORIGINAL CREDITS

Main programming, graphics, and MIDI music are by Adam "Gollum" Lonnberg.

Force Feedback implementation and conversion to DirectX 7 by Dominic "DirectX" Riccetti.

The following graphics are by Robert Barry:

- Enemy1.gif
- Enemy2.gif
- Enemy3.gif
- Enemy4.gif
- Ship.gif
- Blocker.gif

All sound effects created by Gordon Duclos.

Many thanks go out to the both of them.
