# Claude music agents

Claude Code subagents for writing, judging and sound-designing music in **Musiton** (a DAW in Rust). They use Musiton's song printer, templates, built-in instruments and effects; `music-basics.md` is the shared context every agent reads first.

- **Music theory** (read-only reviewers): `harmony-coach`, `melody-coach`, `groove-coach`, `arrangement-coach`; skill `musiton-song-review` runs all four and merges their reports.
- **Genre experts**: `edm-expert`, `hardstyle-expert`, `techno-expert`, `phonk-expert` (2020–2024), `tekk-expert`, `hiphop-expert`, `pop-expert`, `rock-expert`, `powermetal-expert`, `film-classical-expert`.
- **Sound makers**: `preset-designer` (factory presets), `instrument-builder` (new DSP instruments), `effect-chain-designer` (mix chains, sidechain, master), `drumkit-designer` (synth and CC0 sample kits).

## Install
`./install.sh /path/to/Musiton` copies the agents, the skill and `music-basics.md` into that repository's `.claude/` (Musiton already carries a copy). The folder is also laid out as a Claude Code plugin.
