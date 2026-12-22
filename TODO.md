# Space Shooter 2000 source refactor

The game requires QB64-PE 4.8.1 or newer. Preserve the existing gameplay, controls, timing, level data, asset paths, and `config.ini` format while reorganizing the source.

## Refactor checklist

- [x] Inventory the main program, helper libraries, procedure calls, and shared state. Identify the helper code the game actually uses.
- [x] Establish a clean build baseline and verify forward declarations and TYPE array syntax with the installed compiler.
- [x] Slim down the utility modules. Split `Time`, `Math`, `Graphics`, and `Ini` into `.bi` and `.bm` pairs, retain the keyboard functionality required by the game, and remove unused ASCII, input, vector, bounds, sorting, and INI code. Check INI reads and writes against temporary fixtures.
- [x] Rename game procedures, constants, types, shared state, parameters, and local variables to follow the QB64-PE namespace and casing guidelines. Declare variable and function types explicitly and compile the renamed program.
- [x] Extract audio, graphics and asset loading, configuration, menu and high-score handling, and gameplay input into focused modules.
- [x] Extract world entities, background and stars, level loading and progression, and visual effects into modules. Group fixed-size data using static TYPE arrays where appropriate.
- [x] Extract player movement and state, weapons, guided missiles, and collision detection. Preserve frame update order and existing state transitions.
- [x] Move game initialization, reset, shutdown, and the main loop into `Game`. Reduce `SpaceShooter2k.bas` to program metadata, options, relative includes, and the game entry point.
- [x] Audit module ownership and visibility, forward declarations, include guards, identifier lengths, explicit declarations, and unused code. Keep public API declarations in `.bi` and implementation details in `.bm`.
- [x] Perform a clean build, check incremental dependencies, and validate game startup, configuration persistence, and available gameplay smoke checks.
- [x] Document and apply the updated [QB64-PE coding style](docs/CODING_STYLE.md), including direct header dependencies, reserved identifiers, explicit numeric constant types and Doxygen procedure comments.
- [x] Omit suffixes on string constants, consolidate related global state, and restrict global visibility to procedures that explicitly import it with `SHARED`.

Compile after each migration stage before proceeding. Use the QB64-PE wiki MCP as the primary language reference. Update this checklist as each stage is verified.

## Verification

- Windows clean build with QB64-PE 4.8.1 and incremental `.bi`/`.bm` dependency checks passed.
- INI read/write fixtures and configuration save/reload checks passed for new and existing configuration files.
- All eight level captions and 2,016,000 binary map slots matched the original sequential file layout.
- Hidden gameplay smoke checks passed for graphics and audio initialization, level-one spawning, 30 gameplay frames, power-up collection, all five projectile collision categories, destroyed-obstacle state, and the bomb animation.
- The 16 module pairs passed the namespace, visibility, signature, include guard, explicit type, identifier-length, and procedure-reachability audit.
- The coding-style update passed individual QB64-PE formatting checks for all 33 source files, declaration and comment audits, configuration persistence, all eight binary map comparisons, and gameplay checks for entity initialization, spawning, collision and movement.
- The variable-scope update reduced global declarations from 25 to 17 and passed the audit of all 149 procedure-level `SHARED` imports, the individual formatter checks, and regression checks for high-score entry and persistence, level and world state, power-up thresholds, all five projectile collision types, player movement and bomb frames.
- Gameplay improvements passed regression checks for fractional explosion centers, destroyed-obstacle replacement, level-map outlines and all eight map files, sustained laser fire and the last pool slot, high-score persistence, HUD capacities and shield fill, exact fade endpoints and blend-state restoration, ship forms, invulnerability timing, collision and bomb frames. The optimized Windows build, all 33 individual formatter checks, and the namespace, dependency and procedure-level scope audit also passed.
- Native input verification detected one connected controller, checked the analog dead zone and exercised mouse motion, held fire and button-press events through the runtime. Existing version-two configurations and the new mouse preference passed reload checks. Physical controller playtesting remains outstanding.

## Existing gameplay improvements

- [x] Review remaining uses of `Math_Rect` and simplify them where coordinates alone are sufficient. Rectangle records are now confined to collision detection.
- [x] Consolidate repeated gameplay literals into named constants.
- [x] Implement game controller support using the native input APIs.
- [ ] Add controller force feedback when QB64-PE exposes a native vibration or haptic API. The installed 4.8.1 runtime currently lacks a native force-feedback entry point.
- [x] Add mouse controls.
- [x] Improve the HUD alignment. Score, lives, bomb icons, shields and level share one layout and vertical alignment.
- [x] Review screen transitions for consistent fading. Present complete fade-outs and fade-ins for title, level, high-score and credits scenes.
- [x] Explore upgrades using the unused ship transformation sprite sheets. The two 70-by-60-pixel forms now represent weapon tiers two and three, centered on the 35-by-60-pixel gameplay hull.
- [x] Reduce unnecessary repeated time queries within frames. Sample time once for each active notification or invulnerability update, and extend an existing invulnerability deadline directly.
- [x] Review the stage-one laser pool and firing interval. The five-call interval and 15-slot pool support sustained fire with capacity to spare at the maximum ship Y position.
