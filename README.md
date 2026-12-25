# Genesis demos

Four homebrew demos for the Sega Genesis / Mega Drive, written in C and 68000 assembly with [SGDK](https://github.com/Stephane-D/SGDK).

| ROM | Size | What it is |
|---|---|---|
| `roms/inward-32mb.bin` | 31 MB | **INWARD**: an endless flight through five worlds. |
| `roms/inward-15mb.bin` | 15 MB | The same flight with fewer frames, for carts that stop at 15 MB. |
| `roms/slack.bin` | 256 KB | **SLACK**: a short tale about a spaceman whose tether breaks. |
| `roms/ember.bin` | 3 MB | **EMBER**: a carved face lit live by a torch you move. |
| `roms/glint.bin` | 1.3 MB | **GLINT**: a ray-traced hall you can walk around, with a chrome ball, wet floor and a mirror door. |

INWARD's pictures are rendered ahead of time and streamed from the cartridge, replacing every tile and color on every frame. EMBER's picture never changes: each pixel stores which way the stone faces, and the colors are worked out as the torch moves.

GLINT follows every ray on the console's own processor, with no extra chip and no stored pictures. Turning slides the picture and traces only the edge coming into view, at close to 60 pictures a second. Walking redraws everything, at roughly 10 to 15. Stand still and it sharpens to 256x160 over about 12 seconds.

All sound is generated live by the console's sound chips, with no samples.

## Running them

Open a ROM in a Genesis emulator. These have only been tested in emulators, **not on a real console**. Both INWARD ROMs are bigger than the console can normally address, so they need an emulator or flash cart that supports the SSF2 mapper.

## Controls

| Demo | Buttons |
|---|---|
| INWARD | Up: faster. Down: fly backwards. B: slow motion. A: stop / go. Start: skip the title. |
| SLACK | Plays by itself if left alone. D-pad: kick while drifting. A: act when asked. Start: skip ahead. |
| EMBER | D-pad: move the torch. B: see the trick. Start: skip the title. |
| GLINT | D-pad: walk and turn. B + D-pad: move the lamp. C: roll the ball. A: slide or retrace when turning. Start: alternate lines on / off. |

## Building

Needs Docker; each demo's `build.sh` uses the SGDK 2.11 image.

- SLACK: `slack/build.sh release`
- EMBER: `ember/build.sh`
- GLINT: `glint/build.sh`
- INWARD: run `inward/art/render_all.sh` first to render the frames (needs a Mac), then `inward/build.sh`

The art scripts and INWARD's build also need Python with numpy and Pillow in `.venv` at the top of this repo. Make an empty `out` folder in `ember` before building it.
