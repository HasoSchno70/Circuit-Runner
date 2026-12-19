# Circuit Runner

**English** · [Deutsch](README.de.md)

[![Tests](https://github.com/HasoSchno70/Circuit-Runner/actions/workflows/pruefen.yml/badge.svg)](https://github.com/HasoSchno70/Circuit-Runner/actions/workflows/pruefen.yml)
[![Made with Drachenhauch](https://img.shields.io/badge/made%20with-Drachenhauch-e8590c)](https://github.com/HasoSchno70/Drachenhauch)
[![Licence: MIT or Apache-2.0](https://img.shields.io/badge/licence-MIT%20or%20Apache--2.0-2b8a8a)](#licence-and-credits)

A tile puzzle in the spirit of **Chip's Challenge**, written entirely in
[**Drachenhauch**](https://github.com/HasoSchno70/Drachenhauch), a modern BASIC
for games and desktop applications. Collect every data chip, open the socket,
reach the exit. In between: water, fire, ice, conveyor belts, teleporters,
thieves and nine kinds of robots.

![A run through INFESTED](bilder/lauf.gif)

Circuit Runner reads the **original level format**: the large collection of
fan-made level sets (`.dat`/`.ccl`) can be converted and played.

| | |
|---|---|
| ![Menu](bilder/menue.jpg) | ![LOCKED](bilder/locked.jpg) |
| **Menu** with all level sets and your progress | **Keys and doors** in four colours; green keys last forever |
| ![FLOODED](bilder/flooded.jpg) | ![SLIPPERY](bilder/slippery.jpg) |
| **Water**: push blocks in to build a path, or find the flippers | **Ice and conveyor belts**: you slide until something stops you |

## Playing

**Windows and Linux:** download the game from the
[release page](https://github.com/HasoSchno70/Circuit-Runner/releases/latest),
unpack it, start `CircuitRunner`. Nothing is installed. The Windows program is
not signed; if SmartScreen steps in, choose *More info* and *Run anyway*.

**From the source, also on macOS:**

1. Get **Drachenhauch 2026.62 or newer** from its
   [download page](https://github.com/HasoSchno70/Drachenhauch/releases/latest)
   (Windows, macOS, Linux). It contains the runtime `dhrt` and the IDE.
2. Get this repository: *Code → Download ZIP*, or
   `git clone https://github.com/HasoSchno70/Circuit-Runner.git`.
3. Start it in the folder of the game, or open `circuitrunner.dh` in the
   Drachenhauch IDE and press F5:

```
dhrt run circuitrunner.dh
```

To build a program of its own from it, like the ones on the release page:

```
dhrt --export circuitrunner.dh dist
```

The game runs in borderless full screen. Its interface is in German.

| Key | |
|---|---|
| Arrows / WASD | move and push |
| Space / Enter | confirm, next |
| R | restart the level |
| P | enter a password and jump to its level (menu) |
| C | continue at the highest level reached (menu) |
| T | robot speed (menu): *ruhig* (calm) or *original* |
| F5 / F6 | record a solution / play it back |
| M, F1–F4 | music on/off, volume of music and effects |
| Esc | back |

A **gamepad** works as well: D-pad moves, A or Start confirms, B goes back, Y
restarts.

**Recording solutions.** F5 restarts the level and writes down every move; when
you reach the exit, the solution is saved. F6 makes the runner walk it again by
itself, until you press a key and take over.

## More levels

Five levels of its own are included. For more, download a set, for example the
freely available *Chip's Challenge Level Packs* from
[bitbusters.club](https://bitbusters.club/). In the downloaded game, drop the
`.dat` file onto `LevelKonverter` (on Linux: `./LevelKonverter CCLP1.dat`). From
the source:

```
dhrt run convert_dat.dh -- path/to/CCLP1.dat
```

The set then appears in the menu. Level sets belong to their authors, so this
repository contains none; put them into `levels/_downloaded/`, which git
ignores.

For levels of your own, `make_demo_levels.dh` builds the included ones from
text maps and is a good template. It checks every level: all chips and keys
must be reachable, and the exit only through the socket.

## Made with Drachenhauch

There is no engine underneath and no other language involved: the game, the
tile generator, the level converter and the downloaders are about 5,000 lines of
Drachenhauch. It reads like BASIC and has classes, inheritance and strict types.
A robot is a class, and its behaviour is what it overrides:

```basic
' Fireball: straight on, else right, left, back. Fire does not hurt it.
CLASS Feuerball EXTENDS Monster
    FUNCTION art() AS INTEGER
        RETURN 1
    END FUNCTION
    FUNCTION ertraegt(t AS INTEGER) AS BOOLEAN
        RETURN t = T_FIRE
    END FUNCTION
    SUB waehlen()
        der_reihe_nach(richtung, turn_right(richtung), turn_left(richtung), turn_back(richtung))
    END SUB
END CLASS
```

| File | |
|---|---|
| [`circuitrunner.dh`](circuitrunner.dh) | the game |
| [`make_tiles.dh`](make_tiles.dh) | draws the whole tile set, not a single tile is painted by hand |
| [`make_demo_levels.dh`](make_demo_levels.dh) | text maps → level set, with validation |
| [`convert_dat.dh`](convert_dat.dh) | `.dat`/`.ccl` → level set |
| [`download_sfx.dh`](download_sfx.dh), [`download_music.dh`](download_music.dh) | fetch sound effects and music again |
| [`docs/technik.md`](docs/technik.md) | rules, level format and graphics in detail (German) |

![All tiles](assets/_contact.png)

The rules (thin walls, traps, cloners, ice corners, the order in which robots
move …) are covered by test collections, which run with

```
dhrt test tests/pruef
```

**Curious about the language?**
[Website](https://hasoschno70.github.io/Drachenhauch/) ·
[Try it in your browser](https://hasoschno70.github.io/Drachenhauch/spielwiese/) ·
[Source code](https://github.com/HasoSchno70/Drachenhauch)

More made with Drachenhauch:
[Nachtflug](https://github.com/HasoSchno70/Nachtflug) and
[Lichterglanz](https://github.com/HasoSchno70/Lichterglanz) (demos, in the
browser),
[Glutfaden](https://github.com/HasoSchno70/Glutfaden) (cross-stitch editor),
[Funkenflug](https://github.com/HasoSchno70/Funkenflug) (circuit diagrams),
[Rauchzeichen](https://github.com/HasoSchno70/Rauchzeichen) (writing),
[Ahnenglut](https://github.com/HasoSchno70/Ahnenglut) (family trees).

## Licence and credits

By Hans Schnorrenberger. Code and graphics are available under
[MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), whichever you prefer.

* **Music:** Juhani Junkala, CC0 ([details](assets/music/CREDITS.txt))
* **Sound effects:** Kenney, *Interface Sounds*, CC0 ([details](assets/sfx/CREDITS.txt))
* **Font:** Roboto, Apache-2.0 ([details](assets/CREDITS_font.txt))

"Chip's Challenge" is a trademark of its respective owners. This is an
independent project with its own name and graphics and is not affiliated with
them.

The game was developed inside the Drachenhauch repository and is still included
there under
[`spiele/circuitrunner`](https://github.com/HasoSchno70/Drachenhauch/tree/main/spiele/circuitrunner);
its history came along, so references like `HasoSchno70/Drachenhauch#153` in the
commits point to the pull requests there.
