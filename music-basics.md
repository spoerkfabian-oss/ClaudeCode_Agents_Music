# Musiton basics for the music agents

Read this before working on a song, template or sound. Owner decisions are in `NOTES.md`: **owner-approved songs and sounds change only when the owner asks.** Answers to the owner are in German, plain words, no jargon without a short explanation.

## Reading and writing songs
- Print a song: `cargo run -q -p musiton-app -- --print-song "<template name>"` (or `demo`, or a `.musiton` file). Lines: `bar.beat.sixteenth  notes  length  vel  ×repeats  [chord]`.
- Templates (short starting points): `crates/musiton-app/src/templates.rs` + `templates/*.rs`. Helpers: `hits(bars, key, vel, steps, len)` (sixteenth steps 0–15 per bar, `STEP` = 240 ticks), `automate`, `automate_volume`, `master_bus`.
- Full songs are not shipped (owner decision): builders in `crates/musiton-app/examples/songs/` (e.g. `energy_song.rs`, `phonk_song.rs`), written by `cargo run --example make_songs`; their tests render the song and check levels.
- Running Musiton can be edited live over MCP (`mcp__musiton__*`: get_song, get_catalog, add_track, set_notes, add_effect, set_param, set_mix, play …); every edit is one undo step.
- Time: PPQ 960, a 4/4 bar = 3840 ticks. Tempo map with ramps, time-signature changes, chord lane (`ChordMark`).

## Sound sources (built in)
- Instruments: `polysynth` (subtractive, unison up to 9, presets like "Supersaw"), `wavetable`, `fm` (4 operators, 8 algorithms), `acid` (303-style mono with slide/accent), `organ` (drawbars, rotary), `epiano`, `pluck` (Karplus-Strong), `strings` (ensemble), `mallets`, `drums` (drum synth on GM keys), `sampler`, `sfz` (SFZ player), GM sound set (SF2, downloaded on demand).
- Drum keys (GM): 36 kick, 37 rim, 38 snare, 39 clap, 41/45/48 toms, 42 closed hat, 46 open hat, 49 crash, 56 cowbell.
- Effects: `eq`, `compressor` (sidechain-capable), `ducker`, `gate`, `transient`, `saturation` (2× oversampled), `delay`, `reverb`, `chorus`, `flanger`, `phaser`, `autofilter`, `limiter`, `utility`.
- Device code: `crates/musiton-devices/src/{instruments,effects}/`, factory presets in each device's `PRESETS`, genre environments in `crates/musiton-devices/src/genres.rs`. Adding or changing a device: follow the `musiton-device` skill (golden renders, knob test, docs).

## Working with the other agents
- Theory reviewers: `harmony-coach`, `melody-coach`, `groove-coach`, `arrangement-coach` (skill `musiton-song-review` runs all four).
- Genre experts: `edm-expert`, `hardstyle-expert`, `techno-expert`, `phonk-expert`, `tekk-expert`, `hiphop-expert`, `pop-expert`, `rock-expert`, `powermetal-expert`, `film-classical-expert`.
- Sound makers: `preset-designer`, `instrument-builder`, `effect-chain-designer`, `drumkit-designer`.

## Checking a result
Render and measure (the song tests do this: peak ≤ −0.3 dBFS, RMS per section). Listen-relevant numbers to report: tempo, key, section lengths, peak/RMS, which tracks are loudest. Never claim "it sounds good" without having rendered it; say what you measured.

## Rules for every new song (owner decisions, December 2026)
These come from long fix-up rounds on earlier songs. Build them in from the first draft; do not wait for the owner to complain.
- **Use every agent the song needs** (skill `musiton-new-song`): genre expert writes, the four coaches review the draft *before* building, the sound makers design sounds and chains, then build, check and only then present.
- **Melody throughout**: every section has a melodic element (intro pluck/arp or lead tease, build with the hook teased, drop with the full hook, break with the hook or a counter-melody, outro with the lead or pluck). No section is drums + bass only.
- **Fullness**: drops are layered: lead + a body layer under it (octave down or detuned saw), chords/stabs, pad, pluck/arp, sub + bass, full drums. Nothing thin. Leads sit in the C4–G4 region unless the genre needs higher; a lead an octave too high sounds thin.
- **Not too bright**: lead low-pass about 4–9 kHz, high shelves down on hats, plucks and pads, a gentle high-shelf cut on the master. Warm and dense, not sizzling.
- **Grit**: leads and basses get real saturation (Hard or Tube) and a fast compressor. Distortion must add density, not mud.
- **Energy and loudness**: drops about −8 to −6 dB on `get_state` `master_level_db`; intro and break 3–5 dB lower. Kick and bass carry the drop. A brickwall master limiter does not get louder with more input gain: lower the crest factor first (master saturation before the limiter, stronger kick/bass). Keep limiter Input gain ≤ 18 (24 once crashed Musiton).
- **Sidechain**: every non-drum track gets a compressor sidechained from the Kick, last in its chain.
- **Before measuring**: check no track is soloed or muted by accident.
- **Check before presenting**: render or play, measure every section against these targets, fix, then present. Report measurements, never "it sounds good".

## Models for subagents
Each agent's frontmatter sets its model. Opus for the agents that create (genre experts, `melody-coach`, `preset-designer`, `instrument-builder`); Sonnet for everything else. When spawning a general-purpose helper, use Sonnet. Keep prompts lean: the agent reads this file and `NOTES.md` itself.
