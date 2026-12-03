---
name: musiton-new-song
description: Write and build a complete new song in Musiton with every agent it needs — genre expert, the four theory coaches, preset-designer, drumkit-designer and effect-chain-designer — and check it against the owner's song rules before presenting. Use whenever the owner asks for a new song.
---

# New song

Read `.claude/music-basics.md` first, especially "Rules for every new song". The rules apply to the first draft, not only to fixes.

1. **Brief**: genre, tempo, key, length, mood, and a reference track if the owner gives one. Ask only what you cannot decide sensibly yourself.
2. **Draft** (genre expert for the genre, e.g. `edm-expert`): section map, chords per section, melody for every section (hook, variations, intro/break/outro lines), layers per section, sound list, mix targets. Write it to `song-notes/<song>/spec.md`.
3. **Review the draft in parallel**, before anything is built: `melody-coach`, `harmony-coach`, `groove-coach`, `arrangement-coach`. Merge their notes (drop what contradicts owner decisions, resolve conflicts), update the spec.
4. **Sounds in parallel**:
   - `preset-designer`: the sounds. If there is a reference track, use its reference-matching workflow.
   - `drumkit-designer`: the kit.
   - `effect-chain-designer`: channel chains, Kick sidechain on every non-drum track, master chain.
   Use existing factory presets and chain presets where they fit.
5. **Build plan**: one JSON with tracks, devices, params, routing, clips and notes. Validate it:
   - note ranges;
   - melody chord tones on strong beats;
   - a melodic onset in every bar;
   - a silent beat before each drop;
   - last bar.
6. **Build over MCP** in stages: tracks and devices, mix, bus and routing, sidechains, clips. Read back with `get_song` after each stage and fix mismatches.
7. **Check against the rules**:
   - no stray solo or mute;
   - section levels (drops about −8 to −6 dB, intro and break 3–5 dB lower);
   - not too bright, lead register, fullness, grit.
   Fix, then save under the song's own folder.
8. **Present** to the owner in German: path, key, form, hook, what to listen for. Iterate on their ear feedback, which overrides measurements.
