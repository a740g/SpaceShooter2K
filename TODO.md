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

## Existing gameplay improvements

- [ ] Review remaining uses of `Math_Rect` and simplify them where coordinates alone are sufficient.
- [ ] Consolidate repeated gameplay literals into named constants.
- [ ] Implement game controller and force-feedback support using the native input APIs.
- [ ] Add mouse controls.
- [ ] Improve the HUD alignment.
- [ ] Review screen transitions for consistent fading.
- [ ] Explore upgrades using the unused ship transformation sprite sheets.
- [ ] Reduce unnecessary repeated time queries within frames.
- [ ] Review the stage-one laser pool and firing interval.
