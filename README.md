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
