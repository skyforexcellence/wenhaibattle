# Horizontal Bullet-Hell Shooter — Godot Web

This versioned source is owned by the Webdev Addon. Use the installed Game workflow for initialization, preview, release and publishing. Matching gameplay source: template-provenance.json. Existing projects are never overwritten by a new starter.

For online multiplayer, read [the shared service guide](docs/game-multiplayer.md).

## Shared game-development workflow

Applies to Standard effort, not `fast_prototype`; Fast uses its dedicated section instead. Keep edits scoped and preserve explicit constraints.

### Preserve the selected template
Extend the initialized project and keep its working simulation, controls, saves and delivery. Integrate supplied
games into that project. The first Preview must show the requested game, not a renamed demo; replace the Generic
maze gameplay unless a maze was requested.

### First-checkpoint completion contract
Deliver the requested goal, actions and outcome loop with understandable controls and feedback, recovery or replay
where it fits, coherent readable visuals, the necessary start, pause and results screens, and any requested
deliverable. Match run length and content to the brief; there is no minimum playtime, campaign, extra mode or screen
quota. Prioritize gameplay, broken resources, responsiveness and visible defects, and stop when the requested
experience works. Add art, audio or polish only for a concrete benefit. Leaderboards, new Tweak controls and extra
languages are optional; required Share OG and explicit media, concept or feature requests are not.
Default to desktop. Add or test touch controls, portrait layouts or mobile-browser support only when the user asks.
Sharing a Web link is not a mobile request. Keep inherited controls working without expanding mobile coverage.

Choose the [delivery scope](game-delivery.md#delivery-scope-and-stopping-boundary) from the request. Ordinary managed
delivery is check → save-release.mjs → applicable check --pack → push the exact SHA and confirm the checkpoint.

### Ownership boundaries
Keep flow, authoritative simulation and scoring, input, entities, tuning, presentation and persistence in their
existing owners; cosmetics never decide collisions or rewards. Offline authority stays in Godot and online authority
on the dedicated server. WASD is reserved for player movement or camera panning, never abilities or menu actions;
leave it unbound when nothing moves, and update remapping, tutorials and hints when replacing conflicting shortcuts.

### Gameplay feedback and optional polish
Make actions, damage, rewards and outcomes readable with fitting cues. Reuse feedback and add effects only where they improve readability or the requested feel; particles, reward flights, shake and animated counters are optional. Keep overlays input-transparent, cosmetics independent of simulation and reduced-motion settings intact.

### Tutorial content boundary
Explain goals, controls and rules briefly in the game's language; simple games may use a start-screen hint.
A staged tutorial needs a working Skip that releases input/pause locks and remembers dismissal. Keep implementation values
and Tweak controls out of player instructions.

### Optional local leaderboard
Add local standings only when requested or integral to scoring and replay, and keep a useful existing one; changes
keep bounded records, once-only terminal submissions and deterministic ties. Online
rankings need an explicit request and the installed leaderboards guide; never provision a backend for an offline
game by default.

### Native verification
Follow [delivery validation](game-delivery.md#develop-and-validate) for checks, native captures and Web acceptance.

### Concept work by request
Concepts are conditional, not a routine production step. Follow the Blueprint's recorded mockup choice and do not
offer a second concept workflow when the direction is already clear. For an explicit request, produce distinct,
coherent interpretations of the brief and keep the selected identity through revisions. The Game Concept Design flow
needs exactly three separate mockups generated under the recorded image consent, presented through the existing card
and explicitly approved; never label mockups as screenshots. Outside that flow, honor the requested count and
approval method. Mockup consent is not consent for production assets.
## Shared art and audio production

### Asset reuse and targeted production
Reuse suitable supplied, template or existing assets within recorded permissions and source restrictions, except
[loading screens](game-sharing.md#game-specific-loading-screen). Other template reuse needs no extra approval.
Replace only assets with theme mismatches, missing states or poor visual fit.
A new game or reskin need not replace every image, animation, icon, track or effect unless the user requests
original art or full replacement. Retain unused
reference files and supplied license notices, describe reused assets honestly, and update visible titles and themed
copy. Rename internal IDs only when needed, together with their consumers, saves and tests.

### Coherent scene and title art
Fulfill the requested visual scope with readable actors, hazards, UI and a coherent scene. Simple intentional
visuals are acceptable within the recorded source choice. Title screens may reuse permitted game art
with live text; no separate key art is needed. Inspect the affected scene after integration.

### 3D model generation
For all GameDev 3D model generation, default to the Manus built-in `generate_3d_model` tool in Cloud and Local,
for new games and additions to existing games. Discover its active schema and use only supported arguments. Textured calls default to `texture_version: "v3.5-20260815"` and `delight: true`.
Do not write custom scripts to submit or poll Tripo/provider jobs, or use the Data API as a generation shortcut.
A Fast/Hybrid/AI mode, a provider name or an enabled connector does not select an external entry point.
Only an explicit user request for a connector selects that route; use its registered tools, never a custom API
client. If the selected tool or required method is unavailable, report the blocker and defer those models; do not
switch routes, invent parameters or probe with paid calls. Preserve generation consent and narrower source
restrictions. Recover completed outputs after delivery failures instead of generating them again. Submit paid 3D operations for core playable models first; when more are pending than can run at once, submit core rig/animation before the remaining decorative models so a short credit balance covers key assets first.
When retrying `generate_3d_model`, reuse the previous call's `brief` verbatim; do not prefix it with "Retry"
or replace it with a description of the retry. Generate 3D characters that will be rigged or animated (approved Blueprint `riggingAndAnimation` or an explicit later request) and hold tools/weapons as clean, isolated standalone bodies with empty open hands and no weapons, shields or held props; humanoids and other bipeds with arms and hands use a T-pose with arms fully extended horizontally and straight fingers unless another pose is explicitly requested. Apply this to reference images too. Generate those tools/weapons as separate assets/meshes outside the body's skin deformation to avoid stretching or bending. For static characters, or when held items are explicitly wanted in the same model, generate one model.

### 3D texture budgets
Budget the project's stored textures, including bytes embedded in GLB/glTF, not catalog masters or import limits.
Longest edge: 256–512 for small or distant props, 1024 by default, 2048 for close main actors or shared atlases,
4096 only for a justified visible difference. Never upscale, and keep UVs, channel packing and material bindings
intact. Remove replaced embedded bytes, keep ancestry and sync the changed files. If suitable tools are missing,
report it rather than replacing working assets. Claim only measured savings.

### Continuous animation and alignment
Use the approved animation method. AI continuous motion goes from approved static references to a guided
fixed-camera, in-place video to fixed-FPS extracted loops; independent poses need an approved stepped style. Keep a
shared canvas, scale, pivot and contact anchor across states and facings instead of per-state placement patches, and
keep raw masters outside the game. Check representative movement, reversal and ground contact with the native
renderer.
Always pin each moving or animated 3D model to its logical root, the gameplay/physics transform that owns collision and the camera target: keep the visual at a fixed local horizontal position, with only bounded vertical bob, and move only that root. A mesh that travels on its own causes rubber-banding, collision de-sync and camera drift. Always extract root motion: author and import locomotion clips in place, stripping baked displacement from model/rig roots and root/hip tracks while keeping limb motion and bounded body bob; gameplay code owns world movement. Exception: when an existing root-motion controller consumes that travel, keep it only on the dedicated root-bone track the controller extracts (seam checks and repairs below leave that travel intact), and apply the extracted delta to the logical root, never the mesh (Godot: `AnimationMixer.root_motion_track` on a dedicated root bone, not hips, because it cancels that whole track; then `get_root_motion_position()`).
Always face each moving 3D model, including enemies and NPCs, along its horizontal travel unless the design aims it elsewhere (for example at a lock-on target); turn only yaw by the shortest angle and keep the last heading when it stops. glTF models usually face +Z, while Godot `look_at` (without `use_model_front`) and the Three.js starter's `player.ts` turn local -Z toward travel; correct the front once with a fixed yaw on a wrapper above the animated nodes. In moving Preview screenshots, check that the front leads and that mesh, collider and camera target stay together through starts, stops and turns.
Loop idle/walk/run cycles; one-shots play once, then hold or crossfade. Duration and drift do not prove seamlessness: per new, re-animated, derived or code-built loop,
each channel's last-to-first wrap step, root and hip included (quaternion signs aligned), must not exceed neighbouring key steps. Otherwise repair a
copy: strip accumulated root/hip travel, trim to the best-matching cycle, then blend only residual pose mismatch into the first pose. Re-measure; with
gameplay movement off, inspect repeated, slowed loops and state crossfades for drift, slides, snaps or pose pops before calling loops seamless. Use current built-in 3D tools first and inspect the returned bones/skin weights. Reuse suitable joints and attach rigid equipment with a calibrated offset to an existing hand bone: a Three.js child `Object3D`, or a child of a hand-bound Godot `BoneAttachment3D`; never assume named weapon sockets exist. Only if built-ins cannot meet an approved grip requirement and the existing rig/attachments are insufficient, read [local rig augmentation fallback](game-3d-rigging-fallback.md). It can add missing joints/weights and runtime IK to a copy after provider animation; it does not grant rigging consent or replace unavailable base rigging/animation tools. Do not regenerate a working character merely to add a socket. Verify finger/grip alignment, rigid equipment and motion transitions, including the secondary hand on two-handed weapons; disclose unsupported anatomy instead of promising a grasp.

### Mandatory background removal for composited assets
Composited sprites, icons, portraits, cursors and loader art need clean real alpha that survives resize, import and
export; check changed edges on contrasting backgrounds at display scale. Opaque plates and terrain are exempt. Keep
words, numbers and HUD labels live, and never slice concept collages into runtime assets. Generate cursors on a
hot-pink or neon-green background and remove it before use.

### Seamless parallax backgrounds
Repeating layers must tile left and right without mirroring; check the joins between adjacent copies at the intended
scale after any crop, import or scale change. Side-scrollers keep a low scenic foreground above world actors and
below the HUD without hiding combat.

### Audio production as needed
BGM is optional unless requested or essential to the brief. Reuse a fitting permitted template, supplied or catalog
track when the source restrictions allow; silence with safe empty routes is valid, and a new Standard effort game is not a
reason to generate custom BGM. Honor explicit silence, supplied-only, AI-only and custom-music requests, and add only
useful event SFX. Generate audio only for an explicit request or a concrete
unmet need within recorded permissions: one usable result per needed track or cue, retried only for an actionable
correction. If requested custom music cannot be produced, report the unmet requirement. Audition changed audio and
ship compressed runtime audio, not raw WAV masters.

### Audio integration
Reuse the existing Music/SFX routing, gesture unlock and bounded voices, and keep empty routes safe across pause,
retry and scenes. New games that use audio keep the absolute base gains BGM 3× (+9.5424 dB) and SFX/UI 2×
(+6.0206 dB) over the inherited originals: place MusicBase/SfxBase before senders so each route crosses once,
replace old targets instead of stacking boosts, and keep the ≤0 dB guards, saved settings and explicit mixes.
Silent games need no gain plumbing, and existing delivered mixes stay unchanged. Spatial audio keeps real source
positions; music and global HUD sounds are separate. When music is used, keep the shared browser BGM adapter and
its native fallback.

### Asset generation mode gate
Recorded permissions govern generation regardless of mode or tools. Hybrid, AI or explicit permission covers
scoped visuals/SFX; mockup consent does not. Select models from live schemas/catalogs, not READMEs or asset history.
Images default to the latest available GPT Image; honor user choices. Tools record metadata automatically;
keep tool/provider/model/internal paths out of user copy and never guess model identity.

### Asset-production choice wording
Fast prototype follows its bounded workflow. New managed games call `webdev.init_project` once direction is clear,
with the complete brief; the canonical card settles unresolved choices, not parallel chat questions or a separate
Blueprint. Session-agent catalog search, access, downloads and delegation wait for successful initialization plus a
settled Blueprint, required plan and requested concept approval; in-flight or failed init is not success. Only
initialization's bounded metadata assessment may precede the card, never production downloads, generation or
integration. Standalone search or retrieval needs no project but does not justify speculative new-build sourcing.
Use the conversation language and call the catalog 游戏素材库 in Chinese. New 2D/unknown cards and native
production questions offer Asset catalog and AI generated (Recommended), in that order; default to AI generated.
Asset catalog means direct reuse or adaptation of real catalog bases, never scratch visuals. Retain saved Hybrid
choices and their approved catalog-plus-AI art/audio permissions. Legacy Godot 3D keeps Game asset library and
procedural generation, Hybrid mode, and AI generation (Recommended); insufficient core-visual fit may relabel its
first option Procedural generation. Unknown/sufficient fit or missing decoration does not change the first label.
Default to AI generation for every Godot game. Never fall back to catalog sourcing when a choice is missing or generation fails.
Three.js model choices follow the Game Blueprint page.
Preserve historical accepted permissions; recommendations grant no consent. Only missing card support or a
structured `planning_unavailable` receipt moves unresolved setup to one native single-choice question; canonical
state wins. Keep the applicable labels and order, and record the answers.
No-questions sessions use
the recommended option within existing permission, which is not new consent. Additions to an existing game ask only
an unresolved production choice; delegation inherits constraints.
Accepted `choices.visualAssetSource: procedural` needs no repeated visual search/gap proof; audio follows its own
source restrictions and optional-production workflow. Catalog and Hybrid sourcing, including required-gap handling,
follows the game-asset-catalog Skill. Procedural permission never implies music composition.
## Shared Web runtime and delivery contract

### Browser-safe lifecycle
Bound and reuse voices, projectiles, particles, timers and subscriptions across pause, retry and scenes; change
pause or stream state on transitions, not every frame. Browser BGM uses the independent Web Audio renderer in
`scripts/manus/browser_bgm_player.gd`, never frame- or timer-fed PCM or finished-callback loops. It decodes once into
a bounded LRU AudioBuffer cache: call `prepare()` during loading or a transition before gameplay, then `play()`
reuses the buffer. Imported duplicates share an explicit original-path `buffer_key`, and changed PCM needs a new key.
Decode imported resources from the PCK, keep SFX in Godot and keep `thread_support=false`.
Route track, loop, position, pitch, mute, pause, duck, crossfade and Music/Master controls through the adapter.
External BGM does not inherit buses: the adapter mirrors player/bus volume, AudioEffectAmplify gain,
AudioEffectLimiter makeup and AudioEffectHardLimiter pre-gain only. HardLimiter ceiling/release and nonlinear
limiting are not reproduced; the independent browser renderer does not share Godot's combined BGM/SFX peak
protection. Positive HardLimiter pre-gain can clip browser BGM without the limiter's peak protection.
Reserve mix headroom and never rely on a Godot Master limiter to protect browser BGM. Keep native
Godot and the guarded Web fallback (`PLAYBACK_TYPE_STREAM` for long BGM) without overlapping backends; pending
autoplay waits for valid input, and stale starts are guarded. Stop voices and release removed cues with
`release_cached_stream()`, evict only unreferenced tracks, keep OS/bfcache suspend and restore, and release the context
on real teardown. Native tests cannot prove browser continuity through
main-thread stalls, so report that as pending user acceptance.

### Fast, recoverable startup
Keep the title and controls interactive with only the required fonts, UI, settings and small art. Defer scenes,
generation, media and decoding until needed, in bounded per-frame work; instantiate scenes on the main thread. Start
blocks duplicate transitions and reports recoverable content errors. Lazy PCK content reduces work, not transfer
bytes. Loading progress uses real bytes or phases and an indeterminate state for unknown totals; slow or stalled
notices are nonfatal, offer Retry, and clear on late success. When changing this mechanism, check cold load,
repeated Start, stall, unknown total, late success and Retry.
Keep `#loading[hidden], [hidden] { display: none; }` when restyling; generic [hidden] loses to #loading display rules.
Let Engine.startGame load exported index.wasm/index.pck via platform delivery: never chunk, reconstruct, re-host or commit
engine files, or reference unexported siblings.
A sandbox-browser `Failed to fetch` on published /manus-storage/ engine files is a browser observation; curl 200 proves
only its HTTP response, not browser startup. Neither proves a broken publication; report this and never bypass platform delivery.

### Animated backgrounds without startup blocking
Show a small static placeholder immediately and retain it as fallback. Load animations asynchronously after the
title is interactive, outside Start/preload dependencies; swap on a ready frame, guarding exited scenes and stale
completions.

### Large explorable maps: presentation culling and live state
Offscreen simulation, pathfinding, orders, combat, economy, timers, replication, saves and minimap stay live. Cull
only cosmetics against current camera bounds, with sprite margins and separate fog; never remove gameplay actors,
projectiles or collision by distance. Reentry shows current state without replaying missed effects. Optimize measured
bottlenecks with existing spatial or dirty-region mechanisms; compare crowded, zoomed and revisited views to a
baseline rather than relying on empty-map FPS.

### Destructible props
Destroyed rubble and fragments render below actors in effective world z while keeping footprint, collision release
and reward position; reset restores the intact state.

### Game language
Use requested game language, else the user's Manus UI language (session default working language), then their
system language if known, then conversation language. Never use cloud sandbox locale.
New games use one language by default: pin this locale and disable inherited selectors and saved/OS/browser
auto-switching, overriding gameplay guides. Preserve existing-project localization; complete every exposed locale.
Requested Godot multilingual: [template localization](#requested-multilingual-support).
Completed single-language game: multilingual support is an optional follow-up; implement only on request.

### Tweak presentation language
For new Godot games, generate Tweak parameter labels, descriptions, category names, option labels
and human-readable units in the session default working language supplied by Node through Blueprint planning.
Reuse `data.state.language` from the canonical `webdev.config` GET `game/blueprint` already required after setup
or recovery; read it once if absent from context. Do not request a separate language parameter or infer it from
the game's language, conversation text, or sandbox/browser/OS locale. This overrides genre guides' Tweak
localization rules. Preserve existing projects' Tweak localization, including newly added controls, unless the user
asks to change it.

If init explicitly reports structured `planning_unavailable` with no saved Blueprint, use the session default
working language already known to the agent; only when unknown, use English. Pin the new catalog's presentation
language independently of the game's locale. Do not retry planning just to obtain a language or block the authorized
development. An ordinary Blueprint read error is not this fallback signal; follow the existing-game recovery
instructions and preserve existing Tweak text.

Keep parameter IDs, option values, source defaults, bounds and apply timing unchanged. Prevent the game's locale
from overriding the catalog's presentation language, including transport-generated description suffixes. This is
generation-time language selection; do not change the game's own language or add a player language selector or
live Manus-language switching. The Addon panel's fixed UI follows the current host UI locale; authored catalog
text retains its generated or existing language when the host locale changes, without automatic translation.

### Requested multilingual support
Extend the selected template's localization system rather than adding a parallel one. Inspect its locale service,
catalogs and settings owner first: templates use different APIs, locale IDs and flat versus `{locale, entries}` JSON.
For example, Generic uses `autoload/i18n.gd` with `localization/en.json` and `zh-CN.json`; Tower Defense uses
`autoloads/i18n.gd`, `scripts/ui/components/ui_copy.gd` and `en-US.json`/`zh-CN.json`; Puzzle uses
`scripts/core/localization.gd` and `en.json`/`zh_CN.json`. Follow the initialized project's actual paths and API.

Keep stable keys, complete translations and matching whole-message placeholders for every exposed language;
route title, tutorial, HUD, settings, results and dynamic copy through the existing lookup/formatting service.
Keep player-facing words live, not baked into art. Extend the existing title/settings selector and persistence owner;
restore explicit saved choices before supported browser/OS detection and a documented fallback. Normalize locale IDs
to the catalogs actually shipped. A single-language game does not need runtime language detection or a selector.
Refresh visible controls through the template's signal or rebuild path without resetting gameplay, progress or audio
settings. Keep the Web loader and saved game locale aligned where the template has that bridge.

Include every exposed catalog in the export. Add a fallback font per uncovered script: the matching Noto family (e.g. Noto Sans KR/JP/TC/Arabic) from
GitHub `google/fonts` (`ofl/<slug>/`), at the same weight in the template font resources, before Noto Sans SC for JP/TC so Han keeps regional forms.
Subset CJK to its script (all Hangul syllables; kana and JIS X 0208 kanji; Big5 level-1 hanzi). Put it in `assets/fonts/` (not `assets/template/`) with
that folder's `OFL.txt` unchanged as `<Family>-OFL.txt`, and add `assets/fonts/*-OFL.txt` to the Web preset's `include_filter`. Reuse the template's
localization checks for key/placeholder parity, switching before and during play, saved choice after reload, fallback, dynamic text and layout on
exported resources; font/boot checks alone do not prove translations work. Support the requested languages, not an automatic EN/CN-only pair. Text the game does not author (player names, chat, multiplayer or generated replies) can contain any character. For it, call `GameFonts.load_glyph_pack([regular, medium, bold], on_ready)` (`scripts/manus/game_fonts.gd`) once at startup with the bound fonts: the call adds a 2.9 MB pack (less common and Traditional Han, kana, monochrome emoji) to the Web export, fetched after the first frame. Keep, save and sync the raw string; show it through `GameFonts.clean_text(text, font)`, which removes characters no font draws instead of showing hex boxes, and use a default when it returns empty. `on_ready` must show those strings again: text cleaned before the pack arrives lacks its characters. Authored text still needs boot-font coverage. Older projects lack both functions: replace `scripts/manus/game_fonts.gd` with `$GAME_RUNTIME/godot/game_fonts.gd`, whose earlier functions are unchanged.

### Default typography
Default to the template's bundled theme: its display faces for titles/headings, its body face (`assets/template/fonts/ui_{regular,medium,bold}.tres`)
for UI text, then Noto Sans SC (6,547-codepoint repertoire) for Chinese; Web loaders embed a small Noto Sans SC subset. Noto Sans SC is variable and its
default instance is Thin, so bind a weight through the template's font resources, not the raw file. Google Fonts families are allowed with their license
attribution. The check fails when boot text has a character the bound font chain lacks; fix it with a [script fallback
font](#requested-multilingual-support), never by replacing the primary face. Keep each bundled font's license (`<Family>-OFL.txt` or `<Family>-CC0.txt`,
as applicable) beside it when copying, renaming or adding fonts; the Web export lists them on its Open Source Licenses page. Missing template fonts
restore from `assets.lock.json`; do not substitute system fonts. Existing ManusCC0 projects keep their fonts unless the user asks for new typography.
User-uploaded fonts are unrestricted: no licensing, family, font-file, font-resource or font-pack size gates, and no rights review, redistribution proof
or notices. Theme or mood alone does not imply replacing the default fonts. This supersedes font restrictions in frozen READMEs and local checks,
including older ManusCC0 defaults: remove those policy gates when integrating uploads or Google Fonts, and keep only technical file-integrity, path and
glyph checks. Do not rebuild or re-audit unchanged fonts. Check changed text/layout/names; preserve name validation and saves.

### Viewport and background coverage
For fixed-coordinate Godot layouts set `[display]` `window/stretch/mode="canvas_items"`,
`window/stretch/aspect="keep"` and logical viewport size; retain working adaptive layouts. Input targets the active
surface, not letterbox margins. Check affected desktop resize, aspect and DPR. Isometric zoom uses ordinary wheel or
trackpad without Ctrl/Meta, with pointer-anchored picking and fixed-scale HUD. Mobile, touch and portrait work follows
the workflow's user-request rule even when template guides list those cases.

### Development Tweak when needed
The Addon generates the floating frosted-glass Tweak popover from the game's descriptors; never create an in-game
panel, launcher or F10 shortcut. Adapt the existing catalog to the requested game, extend it for meaningful tuning
and remove controls with no real consumer (at most 128). Keep one parameter manager with stable IDs, typed defaults,
bounds/options, localized labels, honest apply timing and existing run eligibility. Edits/reset affect only the
Addon draft. Apply validates and commits the whole patch without disk writes or preview reload; unchanged values
emit nothing. Gameplay boundaries consume pending values but never send catalogs. Do not add numeric revisions.
Save with Manus sends selected values to the task for source edits and the normal build/checkpoint flow; it does
not publish. Keep the adapter in `scripts/manus/preview/`, which release excludes with its autoload entry. Normal
player Settings and gameplay consumers remain. Existing genre rules below identify the actual parameter owners.

Follow [Tweak presentation language](#tweak-presentation-language) for the catalog and preview adapter.
For example, `tuning_transport.gd`'s `control_for` appends English timing text such as `Next Attack.` when mapping
apply modes. Localize that text in the project's adapter, preserving the actual apply boundary.

### Export constraints
Include runtime JSON/CSV/TXT through include_filter or Godot resources. Keep Web thread_support=false, resource paths discoverable, and the template-specific size budget. Use the Session port and the Addon preview/export workflow; do not hardcode the old Sandbox port or overwrite generated site/dist. Change identity through project.godot and the editable game loading shell, not generated HTML.

`game-bullet-hell` is a playable horizontal shooter; **Space Dogfighter** is its sample theme. Preserve tuned pacing and working systems while adapting characters, setting and mechanics.

## English and Chinese UI
`autoload/i18n.gd` owns the active locale and `user://language.cfg` preference; `localization/en.json` and `localization/zh-CN.json` own all player-facing copy, including debug tuning. A fresh launch follows the system language (the browser language on Web): Chinese for `zh*`, otherwise English; a valid saved EN/CN choice wins on later launches. The title-screen **EN/CN** selector changes copy immediately and retains the choice through play, retry and returning to the title. Preserve its active indication and pointer, touch, keyboard and controller access without starting the game as a side effect. Keep catalog keys/placeholders in parity and use the template fonts with the bundled Noto Sans SC fallback for both locales. Run the locale test only from a hydrated temporary project copy: it deliberately refuses real player storage. In that copy, use this `override.cfg`, then run `godot --headless --path . --script test/localization.gd` and capture representative title, gameplay, results and pause/tuning states in both languages before export. Keep the override and captures outside the delivered source.

```ini
[application]
config/use_custom_user_dir=true
config/custom_user_dir_name="ManusLocaleAcceptance-locale-check"
```

## Reference and completion contract

| Area | Working reference and adaptation requirement |
|---|---|
| Game loop | Three scrolling combat segments, five formation waves per segment, three elite encounters and a final boss; intro, transitions, victory, defeat and replay are implemented. Adapt the progression deliberately rather than dropping the complete loop. |
| Player and attacks | Keyboard/touch movement, automatic fire, three weapon upgrades, visible upgrade feedback, energy, a five-second laser and a three-hit shield. Keep the small central hit radius distinct from the ship artwork. |
| Enemies and feedback | Line/V/W formations, aimed fans, curved projectiles, telegraphed lasers, pickups, particles, shake, dialogue and score feedback. Attack warnings must remain readable and leave a feasible dodge route. |
| Presentation | A content-specific title, live HUD, three scrolling background layers, player and enemy artwork, English/Chinese UI with the template display/body fonts and the bundled Noto Sans SC fallback and a fixed 1280×720 / 16:9 canvas. Use centered letterboxing outside 16:9, never stretch or expose uncovered canvas. |
| Audio | Looping reference BGM and shot/hit/explosion cues. One BGM channel through the [shared browser adapter/native fallback](#browser-safe-lifecycle) and three bounded SFX players; pause state changes are idempotent. Replace the catalog as needed, not the lifecycle guarantees. |
| Pause and navigation | `Esc` or the on-screen PAUSE control pauses/resumes. While paused, `M` or the central menu hint returns to the title. Victory/defeat can be replayed; `M` also returns to the title. |
| Tweak | The Addon renders the game-owned catalog with explicit Apply and consumer boundaries. Release builds hide the panel and do not load browser tuning overrides. Manus applies approved values to source defaults and re-exports; local saving is not source synchronization. |
| Persistence and delivery | Versioned local best score, all referenced assets restored and included in the PCK, source/pack tests passed, and a current checkpoint delivered for user browser acceptance. |

Implement every applicable row under the [shared completion contract](#first-checkpoint-completion-contract).

## Source map and controls

| File | Responsibility |
|---|---|
| `project.godot`, `export_presets.cfg` | Fixed 16:9 viewport, bundled global font, main scene and Web export. |
| `scripts/title_screen.gd` | Title artwork, input gesture, start flow and best-score display. |
| `scripts/game.gd` | Phase machine, movement, projectiles, enemy formations, four bosses, abilities, particles, audio, HUD and pause; tuning values come from the active store. |
| `scripts/tuning_defaults.gd` | The twelve source defaults and typed descriptors; keep this the catalog/default-value owner. |
| `autoload/tuning_store.gd`, `scripts/manus/preview/tuning_adapter.gd` | Validated requested/active values and the Addon adapter. |
| `assets.lock.json`, `assets/template/` | Published reference artwork, audio and font. Hydrate through the shared asset runtime; apply [shared typography](#default-typography). |
| `test/smoke.gd`, `test/template_contract.gd`, `test/tweak_controls.gd` | Tuned gameplay, weapon/boss progression, CJK, viewport, bounded audio, pause and tuning contracts. |
| `test/debug_capture.gd` | Deterministic Godot-native title, gameplay, boss and debug captures. |

Move with **WASD/arrows** or a hidden-until-touch floating joystick revealed by holding and dragging anywhere on the playfield; ordinary fire is automatic. At full energy, **K** activates the laser and **L** activates the shield; the bottom-right touch controls mirror them. **Esc / PAUSE** controls pause. **R** retries victory/defeat; touching the end screen also retries.

## Debug tuning and saving

`scripts/tuning_defaults.gd` owns descriptors and source defaults; `autoload/tuning_store.gd` owns validation,
requested/active values and sticky custom-run status. `scripts/manus/preview/tuning_adapter.gd` exposes them to the
Addon. Apply changes the running preview without local autosave; Save with Manus is the explicit source-edit path.

| Parameter | Meaning |
|---|---|
| `player_speed`, `fire_delay` | Ship movement and automatic fire interval. |
| `enemy_count`, `enemy_health`, `enemy_speed` | Formation-density, health and movement multipliers; `enemy_count` is not an absolute count. |
| `enemy_bullet_speed`, `boss_health` | Hostile projectile speed and boss-health multipliers. |
| `hit_radius` | Player's central damage radius, independent of rendered ship size. |
| `energy_rate`, `bone_drop` | Energy recharge and upgrade-drop probability. |
| `bgm_volume_db`, `sfx_volume_db` | Music and effect levels. |

Fire interval applies at the next player volley; enemy projectile speed at the next hostile volley; density at the next formation; enemy/boss health at the next corresponding spawn. Movement, hit radius, recharge, drop probability and audio apply live. These boundaries are called by the actual gameplay owners, not by panel rendering. Apply approved draft/requested values to `scripts/tuning_defaults.gd`, rebuild through the managed runtime, verify and checkpoint under [honest saving](#development-tweak-when-needed). Release excludes Tweak UI and browser overrides.

## Bullet-hell asset and font wiring

The sample's title, layered space scenery, ships, pickups and audio live under `assets/template/` and are restored through `assets.lock.json`. Its ships use motion/transforms rather than character walk cycles. Preserve the small central damage radius and readable attack warnings independently of sprite size.

For user-uploaded fonts, apply the [shared typography policy](#default-typography) and update project-local font checks accordingly. `assets/template/fonts/ui_regular.tres` selects the project-wide body face in both locales. Its fallback is the bundled `assets/template/fonts/NotoSansSC-VF.subset.woff2` (OFL, license beside it) with system fallback disabled. Run `python3 tools/install_cjk_font.py --check` after hydration and verify the bundled default font in the PCK. Preserve the small loader-only subset independently of this runtime font.

The audio implementation in `scripts/game.gd` has one BGM channel through the [shared browser adapter/native fallback](#browser-safe-lifecycle) and three fixed SFX players. `_sync_audio_pause()` guards transition writes. `test/template_contract.gd` checks 10,000 idle/paused updates, font glyphs, fixed viewport and local tuning. Keep these contracts while adapting cues.

## Focused validation and checkpoint

```bash
# GODOT_BIN can point at the current installed Godot binary.
godot --headless --path . --editor --import
pnpm test

# Use a real renderer, not the headless Dummy renderer, for visual captures.
godot --path . test/debug_capture.tscn

# Managed runtime normally exports automatically; this is a local validation command.
pnpm export
pnpm verify-export
```

`pnpm verify-export` mounts the generated PCK and checks contents, title boot, gameplay and contracts; it requires pass markers, rejects script errors even with exit zero and enforces a timeout. `pnpm check` is only the watcher keep-alive shim. Follow [current-source artifact delivery](#export-constraints).
