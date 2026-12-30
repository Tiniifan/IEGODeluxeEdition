# Inazuma Eleven Go Deluxe

<p align="center">
  <img src="images/title-screen.png" width="600">
</p>

## Overview

Inazuma Eleven Go Deluxe is a mod designed to enhance the experience of the game Inazuma Eleven Go.

This repository contains the source of the mod: the code injected into the game, and the game files it adds or replaces. It targets the **European (EUR)** version of Inazuma Eleven Go Light.

### What's new

- **Revamped story:** story matches follow the timer instead of mission objectives, and always use the highest AI level.
- **Expanded roster:** the player reserve grows from 112 to 336. The players and special moves added in *Chrono Stones* and *Galaxy* are available, along with the *Chrono Stones* Fighting Spirits and some special moves from the *Strikers* series.
- **Gacha and kits:** obtain players and special moves through a new gacha system, and switch between home, away, *Chrono Stones* and *Galaxy* kits.
- **Everything in one version:** downloadable content unlocks as the story progresses, and content exclusive to *Shadow* or requiring a connection between the two versions is accessible.
- **New content:** new locations, Level 99 Competitive Match Routes, improved shops and a new coach function.
- **Gameplay improvements:** faster Fighting Spirit evolution (50 uses instead of 250), better drop rates, cheaper PalPack cards, no more waiting after mini-battles, visible action power, reworked scout movesets and an option to recruit players at the team's level.

And much more to discover! See the [Inazuma Eleven Go Deluxe guide](iegodeluxeguide.pdf) for all the details.

### Screenshots

| | |
|:---:|:---:|
| <img src="images/fighting-spirit.webp" width="400"> | <img src="images/special-move.webp" width="400"> |
| <img src="images/new-locations.png" width="400"> | <img src="images/dark-emperors-match.png" width="400"> |
| <img src="images/aphrodite-event.png" width="400"> | |

### Compatibility

The mod can be played on:

- **A 3DS emulator** that supports LayeredFS patching.
- **A 3DS console running custom firmware.** If you play on console, a **New** model (New 3DS, New 3DS XL or New 2DS XL) is recommended.

### Save data location

The mod saves the game **on the SD card**, in the `iegodx/saves` folder:

```
SD card/
└── iegodx/
    └── saves/
        ├── game.ie4                 # Full save of the game
        └── head.ie4                 # Summary shown on the title screen
```

On an emulator, this folder is in the virtual SD card of the emulator (its `sdmc` folder). To back up your progress, copy the `iegodx` folder.

### Built on projectz

The code is based on [projectz](https://github.com/Tiniifan/projectz), the Inazuma Eleven Go Light/Shadow modding template, at commit [`d0eb6f5`](https://github.com/Tiniifan/projectz/commit/d0eb6f5e5c1b8a5bc06c20b854209a56f7c3b685).

On top of projectz, this repository adds code that **stores the save data on the SD card**:

- The game saves to the `iegodx/saves` folder of the SD card (see [Save data location](#save-data-location)) instead of its own save data, so the save of the original game is never modified.
- The save of the original game can be imported once, from the title screen.

This code is in the `ie4fs`, `ie4sdsave` and `ie4saveimport` files, along with their entries in `source/hook.hks` and `symbols.ld`.

## Requirements

### Required Files

Due to copyright restrictions, the following files are **not included** in this repository and must be obtained separately:

- `code.bin`
- `exheader.bin`
- `ie_a.fa`, the main archive of the game

### Tools

- [Magikoopa](https://github.com/RicBent/Magikoopa), to build the modified `code.bin` and `exheader.bin`
- An ARM toolchain providing `arm-none-eabi-gcc`, and `make`
- A `.fa` archive manager, to add the files of the mod to `ie_a.fa`. Use either:
  - [Pingouin](https://github.com/Tiniifan/Pingouin/releases/tag/1.7.0.0)
  - [Kuriimu2](https://github.com/FanTranslatorsInternational/Kuriimu2-ImGuiForms-Update)

## Setup Instructions

### 1. Build the code

1. Place the original `code.bin` and `exheader.bin` in the root directory of the project.
2. Open the project with Magikoopa.
3. Run **Make and Insert**. `code.bin` and `exheader.bin` are now the modified versions.

### 2. Build the romfs

The `romfs/data` folder is **not** used as is: everything it contains must go inside the original `ie_a.fa`.

1. Open the original `ie_a.fa` with Pingouin or Kuriimu2.
2. Add the whole content of `romfs/data` to the archive, keeping the same folder structure. Replace the files that already exist and add the new ones.
3. Save the modified `ie_a.fa`.

The `.nut` and `.txt` files are readable sources, and the game does not need them. You can leave them out of the archive.

The `romfs/snd` folder stays outside the archive. The final romfs therefore contains only `ie_a.fa` and `snd`:

```
romfs/
├── ie_a.fa                          # Original archive + content of romfs/data
└── snd/                             # Copied from this repository
```

## Project Structure

```
IEGODeluxeEdition/
├── images/                          # Screenshots of this README
├── include/                         # Header files
│   ├── clib/                        # Standard C lib functions of the game
│   ├── inazuma/                     # Game-specific modules
│   │   └── squirrel/                # Custom Squirrel command headers
│   ├── squirrel-2.2.3/              # Squirrel scripting engine
│   │   ├── sqstdlib/                # Standard library headers
│   │   └── squirrel/                # Core Squirrel headers
│   └── utils/                       # Helpers (CRC32)
├── loader/                          # Game loader components
├── romfs/                           # Game files of the mod
│   ├── data/                        # Must be added to the original ie_a.fa
│   └── snd/                         # Stays in the romfs, next to ie_a.fa
├── source/                          # Source code
│   ├── hook.hks                     # Hook definitions
│   └── inazuma/                     # Game modification source
│       ├── ie4fs.cpp                # SD card access (added to projectz)
│       ├── ie4sdsave.cpp            # Save data on the SD card (added to projectz)
│       ├── ie4saveimport.cpp        # Original save import (added to projectz)
│       ├── ie4sq.cpp                # Inazuma-Squirrel bridge
│       ├── ...                      # Other projectz modules
│       └── squirrel/                # Custom Squirrel commands
├── iegodeluxeguide.pdf              # Guide of the mod
├── Makefile                         # Build configuration
├── README.md
└── symbols.ld                       # Addresses of the game's functions
```

### The `romfs` folder

```
romfs/
├── data/                            # -> goes INSIDE the original ie_a.fa
│   ├── avatar_name/                 # Fighting Spirit name images, per language
│   ├── bustup/                      # 2D portraits
│   │   ├── avatar/                  # Fighting Spirits
│   │   ├── face/                    # Character faces
│   │   ├── skin/                    # Bodies
│   │   └── uniform/                 # Uniforms
│   ├── chr/                         # 3D characters
│   │   ├── model/                   # Models
│   │   │   ├── ksn/                 # Fighting Spirits
│   │   │   ├── rpg/                 # Exploration models
│   │   │   │   ├── body/
│   │   │   │   ├── face/
│   │   │   │   ├── glove/
│   │   │   │   ├── npc/
│   │   │   │   └── shoes/
│   │   │   └── waza/                # Special technique models
│   │   │       ├── body/
│   │   │       ├── face/
│   │   │       ├── glove/
│   │   │       ├── npc/
│   │   │       └── shoes/
│   │   └── motion/
│   │       └── waza/                # Special technique animations and cameras
│   ├── effect/                      # Visual effects
│   ├── emblem/                      # Team emblems
│   ├── icon/                        # Item icons, per language
│   ├── img/                         # Font images
│   ├── map/                         # Maps, one folder per map (models, environment, NPCs, dialogue triggers)
│   ├── menu/
│   │   └── script/                  # Menu scripts (.xq)
│   ├── menu_custom/                 # Images of the menus created for the mod
│   │   ├── gacha_player/            # Player gacha
│   │   ├── gacha_technique/         # Technique gacha
│   │   ├── gacha_type/              # Gacha selection
│   │   └── value/                   # Number images
│   ├── res/                         # Game database (.cfg.bin)
│   │   ├── character/               # Characters, stats and learned techniques
│   │   ├── extra/                   # Passwords
│   │   ├── font/                    # Font configuration
│   │   ├── formation/               # Formations
│   │   ├── item/                    # Items
│   │   ├── shop/                    # Shops
│   │   ├── skill/                   # Special techniques
│   │   ├── soccer/                  # Match configuration
│   │   ├── team/                    # Teams
│   │   └── text/                    # Names, descriptions and system texts, per language
│   ├── script/                      # Squirrel scripts (.nut source, .nutb compiled)
│   │   ├── event/                   # Story and side events
│   │   ├── map/                     # Maps
│   │   ├── soccer/                  # Matches
│   │   ├── system/                  # Shared event functions
│   │   └── waza/                    # Special techniques
│   ├── team_name/                   # Team name images, per language
│   ├── txt/                         # Event dialogues, per language
│   ├── emb_small.xb                 # Small team emblems
│   └── mini.xb                      # Small character icons
└── snd/                             # -> stays in the romfs, NOT in ie_a.fa
    └── product/
        ├── product_*.bcsar          # Sound archives, one per language
        └── stream/                  # Audio streams (.bcstm)
```

Files ending in `_de`, `_en`, `_es`, `_fr` or `_it` are the German, English, Spanish, French and Italian versions of the same file.

## Disclaimer

Inazuma Eleven is a work of **LEVEL-5 Inc.** The Inazuma Eleven games, their characters, names, music and all related assets belong to LEVEL-5 and their respective owners.

Inazuma Eleven Go Deluxe is an unofficial fan project. It is not affiliated with, endorsed by or supported by LEVEL-5 or Nintendo. Use it at compliance with your local laws regarding game modification.
