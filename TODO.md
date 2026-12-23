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
- Version 2.3.3 passes the optimized Windows build with QB64-PE 4.8.1, all 33 source formatter checks and both test-file formatter checks. The persistent Catch suite passes 281 assertions in 10 cases, including the four-slot pickup pool, destruction credit, simultaneous pickups, all hostile hit paths, queued bombs, confirmed run reset, life loss, level cleanup, timer expiration and INI insertion. Case filtering and incremental build checks also pass. A failure probe with 256 intentional assertion failures returned exit status 1. GitHub Actions is configured for the four platform builds and tests. Hosted execution is pending.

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
- [ ] Playtest protection balance, including ramming incentives, high-tier weapon retention and uncapped frame rates. Automated collision scenarios verify the trade-offs: shield protection allows damage-free rams but still downgrades the weapon, weapon protection retains the tier but still takes shield damage, and invulnerability protects both. The capped and uncapped bomb-frame tests verify independent wall-clock expiration. Human gameplay balance assessment remains outstanding.
  - At 52 updates per second, the map data contains approximately 2.5–7.6 qualifying targets per second over the nominal level durations. The 25-destruction drop threshold and existing probabilities yield an average of 56 destructions per S, 113 per W and 225 per I. Under ideal destruction and collection conditions at maximum shield and weapon strength, level eight could award roughly 203% of its elapsed time in shield protection and 101% in weapon protection. Actual coverage depends on collecting drops, reaching maximum capacity, surviving and the timing of pickups. Uncapped updates increase the potential rate of earning protection. Keep the approved durations and probabilities pending human playtesting.

## Collectible and gameplay fixes for the next round

- [x] Correct the collectible pool search bounds and use all four allocated slots. Earned drops wait for a free slot and active pickups advance once per frame.
- [x] Collect all overlapping S, W, B and I pickups before resolving hostile contact in the same collision pass.
- [x] Reset destruction credit for a new run. Retain partial and deferred credit across lives and levels.
- [x] Award collectible and level destruction credit only for qualifying destructions. Bomb hits on surviving enemies and rams against invulnerable targets provide no destruction credit.
- [x] Prevent reentrant bomb activation. Queue maximum-capacity pickups during an active flash and detonate them in order without spending stored bombs.
- [x] Replace the nested bomb update loop with a frame-driven animation. Confirmed end-run requests cancel the flash and pending bombs, and scene transitions and life loss clear the bomb state.
- [x] Confirm physical obstacle contact follows the original fly-over behavior. Remove the unused obstacle collision-damage assignment and retain projectile damage. [Original DirectX sample collision routine](https://github.com/oxiKKK/dx7sdk/blob/0e34cd0ff275f5ed91c82963f75297623714acf3/dx7sdk-700.1/samples/multimedia/vbsamples/dxmisc/src/spaceshooter/spaceshooter.bas#L1270).
- [x] Clear active hostile entities, obstacle projectile flags and player projectiles across level transitions. Release previous background images before reloading the map thumbnails and reset the empty-section counter.
- [x] Reset the extra-life score threshold and notification state when a new run starts.
- [x] Return from the gameplay update after a respawn sequence presents its own frames. Draw the HUD with the next complete gameplay scene.
- [x] Correct INI insertion into non-final sections, preserving the prior value, subsequent sections and CRLF or LF line endings.
