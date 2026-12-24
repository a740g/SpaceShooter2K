# Space Shooter 2000

Space Shooter 2000 is a vertical shooter for Windows, Linux and macOS. Fight through eight levels, upgrade your weapons and protect your ship from enemy fire.

Samuel Gomes ported the original Visual Basic 6 game from Microsoft's DirectX 7 SDK to [QB64-PE](https://www.qb64phoenix.com/). The port uses native graphics, sound and input and runs without DirectX.

![The player firing at enemy ships in the Green Nebula](screenshots/screenshot3.png)
![The eight levels](screenshots/screenshot2.png)
![The main menu](screenshots/screenshot1.png)

## Play

Download the archive for your platform from [GitHub Releases](https://github.com/a740g/SpaceShooter2K/releases). Extract it and run `SpaceShooter2k.exe` on Windows or `./SpaceShooter2k` on Linux or macOS from the extracted folder. Keep the `dat` folder beside the executable.

Press **Enter** to start. On the title screen, press **J** to enable a controller or **C** to enable mouse controls.

| Action | Keyboard | Gamepad | Mouse |
| --- | --- | --- | --- |
| Move | Arrow keys | Left stick or D-pad | Move mouse |
| Fire | Space | A | Left button |
| Bomb | Ctrl | B | Right button |
| Pause | Backspace | Start | Middle button |
| Start, continue or resume | Enter | A or Start | Left button |
| End a run | Esc, then Y | Back, then A | Esc, then left button |

Press **N** to cancel an end-run request. Press **Esc** on the title screen to quit. Use the keyboard to enter a high-score name.

**Alt+Enter** toggles fullscreen. On the title screen, **M** toggles music and **F** toggles the FPS display. The game saves settings and high scores in `config.ini`.

Gameplay runs at 52 updates per second. Rendering follows the monitor’s refresh rate, with a 60 FPS fallback. Press **X** on the title screen or during play to toggle the rendering limit for debugging.

## Collectibles

You earn a pickup for every 25 enemies or obstacles you destroy. Progress carries across lives and levels. Enemy ships and hostile fire can damage your shields and downgrade your weapons. You can fly over background obstacles.

| Pickup | Effect |
| --- | --- |
| **I** | Protects both shields and weapons. |
| **B** | Adds a bomb. At the four-bomb limit, the extra bomb detonates automatically. |
| **S** | Restores 20 shield points up to 100. At full shields, prevents shield damage. |
| **W** | Upgrades your weapon. At the highest tier, prevents weapon downgrades. |

Each protection pickup adds 15 seconds to its own timer. The HUD shows the remaining time. Pausing freezes all timers. Losing a life, changing levels or ending a run clears them.

## Build from source

Install [QB64-PE 4.8.1 or newer](https://github.com/QB64-Phoenix-Edition/QB64pe/releases/latest) and GNU Make. From the repository root, run the following commands with `qb64pe` on your path or in a sibling `QB64pe` directory. You can also set `QB64PE_PATH` to the compiler directory.

```sh
make run
make test
```

Alternatively, open `SpaceShooter2k.bas` in the QB64-PE IDE and press **F5**. See the [coding style guide](docs/CODING_STYLE.md) for project conventions.

## Credits

- **Adam “Gollum” Lonnberg** wrote the original game and created its graphics and MIDI music.
- **Dominic “DirectX” Riccetti** converted the original game to DirectX 7.
- **Robert Barry** created the first four enemy sprites, the player ship and the blocker.
- **Gordon Duclos** created the sound effects.
- **Everaldo / Yellowicon** designed the [icon](https://iconarchive.com/artist/everaldo.html).

Thanks to David Coleman for the [playthrough](https://www.youtube.com/watch?v=LnUwmS-mYPA) that helped guide the port.

[Original Visual Basic source](https://github.com/oxiKKK/dx7sdk/tree/main/dx7sdk-700.1/samples/multimedia/vbsamples/dxmisc/src/spaceshooter) · [MIT license](LICENSE.txt)
