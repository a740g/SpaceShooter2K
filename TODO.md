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
- The collectible protection update passed the optimized QB64-PE 4.8.1 build, all 33 individual formatter checks and 98 regression checks in a hidden probe with a test-only input-focus fixture. These covered every hostile-hit and protection combination, restoration and upgrade boundaries, additive stacking beyond double-precision integer range, exact expiration, independent pause/resume timing, automatic bombs and bomb-frame collisions, protection audio and HUD rendering, new-game initialization, level transitions, life loss, confirmed quit, game over and victory.
- The byte-access and predefined-constant update passed 313 hidden regression checks covering character codes and assignments, title and exit shortcuts, all eight map files, level loading, resource handles, countdown formatting and HUD colors. Eight before-and-after INI fixture files matched byte for byte, including CRLF and LF settings and configuration save/reload.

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

## Collectible and protection improvements

- [x] Grant independent, additive 15-second shield and weapon protections for pickups collected at maximum capacity. Keep ordinary restoration, weapon upgrades, bomb behavior and scoring.
- [x] Evaluate protection expiration before all three hostile hit paths, including during bomb animations, with a consistently signed monotonic clock.
- [x] Preserve remaining protection durations during pauses and clear all protections on death, level transitions, game over, victory and run reset.
- [x] Display independent protection countdowns, expiration warnings and a protected shield-bar outline. Update the player instructions.
- [x] Verify protection interactions, timing, lifecycle and rendering with the installed QB64-PE compiler.
- [ ] Playtest protection balance, including ramming incentives, high-tier weapon retention and uncapped frame rates.

## Collectible and gameplay fixes for the next round

- [ ] Correct the collectible pool search bounds and allow all four allocated slots to be used. Review what happens to the destruction credit when no free slot is available.
- [ ] Make collectible collision-pass handling consistent across S, W, B and I, including simultaneous pickups and hostile contact.
- [ ] Reset the destruction counter at the start of a new run and define whether partial progress should be retained across lives and levels.
- [ ] Award collectible and level destruction credit only for actual qualifying destructions. Review bomb explosions on surviving enemies and collision credit for invulnerable targets.
- [ ] Prevent reentrant bomb activation when a maximum-capacity bomb pickup or held bomb control overlaps an active bomb animation. Preserve automatic detonation of extra bombs.
- [ ] Preserve a confirmed end-run request during the nested bomb update loop and stop bomb effects safely when gameplay has ended.
- [ ] Clarify whether physical obstacle contact is intended to cause damage. The obstacle template collision-damage field currently has no corresponding player collision path.
- [ ] Audit level transition cleanup of active hostile entities and obstacle projectile flags.
- [ ] Reset the extra-life score threshold and notification state when a new run starts.
- [ ] Review frame presentation after respawning so the resumed gameplay HUD appears on a fully rendered scene.
- [ ] Correct INI insertion of a new key into a non-final section. In both CRLF and LF fixtures, the existing writer concatenates the new key to the preceding value and the new key cannot be read back.
