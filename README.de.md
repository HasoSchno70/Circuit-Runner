# Circuit Runner

[English](README.md) · **Deutsch**

[![Prüfungen](https://github.com/HasoSchno70/Circuit-Runner/actions/workflows/pruefen.yml/badge.svg)](https://github.com/HasoSchno70/Circuit-Runner/actions/workflows/pruefen.yml)
[![Geschrieben in Drachenhauch](https://img.shields.io/badge/geschrieben%20in-Drachenhauch-e8590c)](https://github.com/HasoSchno70/Drachenhauch)
[![Lizenz: MIT oder Apache-2.0](https://img.shields.io/badge/Lizenz-MIT%20oder%20Apache--2.0-2b8a8a)](#lizenz-und-dank)

Ein Kachel-Knobelspiel im Geist von **Chip's Challenge**, ganz geschrieben in
[**Drachenhauch**](https://github.com/HasoSchno70/Drachenhauch), einem modernen
BASIC für Spiele und Anwendungen. Sammle alle Daten-Chips, öffne den Sockel,
erreiche den Ausgang. Dazwischen liegen Wasser, Feuer, Eis, Laufbänder,
Teleporter, Diebe und neun Arten von Robotern.

![Ein Lauf durch INFESTED](bilder/lauf.gif)

Circuit Runner liest das **originale Levelformat**: Die vielen Level-Sets der
Fans (`.dat`/`.ccl`) lassen sich umwandeln und spielen.

| | |
|---|---|
| ![Menü](bilder/menue.jpg) | ![LOCKED](bilder/locked.jpg) |
| **Menü** mit allen Level-Sets und deinem Fortschritt | **Schlüssel und Türen** in vier Farben; grüne Schlüssel bleiben dir |
| ![FLOODED](bilder/flooded.jpg) | ![SLIPPERY](bilder/slippery.jpg) |
| **Wasser**: Schieb Blöcke hinein und bau dir einen Weg, oder finde die Flossen | **Eis und Laufbänder**: Du rutschst, bis dich etwas aufhält |

## Spielen

**Windows und Linux:** das Spiel von der
[Release-Seite](https://github.com/HasoSchno70/Circuit-Runner/releases/latest)
herunterladen, entpacken, `CircuitRunner` starten. Installiert wird nichts. Das
Windows-Programm ist nicht signiert; meldet sich SmartScreen, auf *Weitere
Informationen* und *Trotzdem ausführen* klicken.

**Aus dem Quelltext, auch unter macOS:**

1. **Drachenhauch 2026.62 oder neuer** von der
   [Download-Seite](https://github.com/HasoSchno70/Drachenhauch/releases/latest)
   holen (Windows, macOS, Linux). Darin stecken die Laufzeit `dhrt` und die IDE.
2. Dieses Repository holen: *Code → Download ZIP* oder
   `git clone https://github.com/HasoSchno70/Circuit-Runner.git`.
3. Im Ordner des Spiels starten, oder `circuitrunner.dh` in der
   Drachenhauch-IDE öffnen und F5 drücken:

```
dhrt run circuitrunner.dh
```

Ein eigenständiges Programm wie auf der Release-Seite entsteht mit

```
dhrt --export circuitrunner.dh dist
```

Das Spiel läuft im randlosen Vollbild.

| Taste | |
|---|---|
| Pfeile / WASD | bewegen und schieben |
| Leer / Enter | bestätigen, weiter |
| R | Level neu starten |
| P | Passwort eingeben und zu seinem Level springen (Menü) |
| C | beim höchsten erreichten Level weitermachen (Menü) |
| T | Feind-Tempo (Menü): *ruhig* oder *original* |
| F5 / F6 | Lösung aufzeichnen / abspielen |
| M, F1–F4 | Musik an/aus, Lautstärke von Musik und Effekten |
| Esc | zurück |

Ein **Gamepad** geht auch: Steuerkreuz bewegt, A oder Start bestätigt, B geht
zurück, Y startet neu.

**Lösungen aufzeichnen.** F5 startet den Level neu und schreibt jeden Zug mit;
erreichst du den Ausgang, ist die Lösung gespeichert. Mit F6 läuft die Figur sie
von selbst, bis du eine Taste drückst und übernimmst.

## Mehr Level

Fünf eigene Level liegen bei. Für mehr lädst du ein Set herunter, etwa die frei
erhältlichen *Chip's Challenge Level Packs* von
[bitbusters.club](https://bitbusters.club/). Im heruntergeladenen Spiel ziehst
du die `.dat`-Datei auf `LevelKonverter` (Linux: `./LevelKonverter CCLP1.dat`).
Aus dem Quelltext:

```
dhrt run convert_dat.dh -- pfad/zu/CCLP1.dat
```

Danach steht es im Menü. Level-Sets gehören ihren Autoren, darum enthält dieses
Repository keine; leg sie in `levels/_downloaded/` ab, den Ordner übergeht git.

Für eigene Level ist `make_demo_levels.dh` eine gute Vorlage: Es baut die
mitgelieferten aus Textkarten und prüft jeden Level. Alle Chips und Schlüssel
müssen erreichbar sein und der Ausgang nur über den Sockel.

## Geschrieben in Drachenhauch

Darunter liegt keine Engine und keine andere Sprache: Spiel, Kachelgenerator,
Level-Konverter und Downloader sind zusammen rund 5000 Zeilen Drachenhauch. Es
liest sich wie BASIC und kennt Klassen, Vererbung und strenge Typen. Ein Roboter
ist eine Klasse, und sein Verhalten ist das, was er überschreibt:

```basic
' Feuerball: geradeaus, sonst rechts, links, zurueck. Feuer macht ihm nichts.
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

| Datei | |
|---|---|
| [`circuitrunner.dh`](circuitrunner.dh) | das Spiel |
| [`make_tiles.dh`](make_tiles.dh) | zeichnet den ganzen Kachelsatz, keine Kachel ist von Hand gemalt |
| [`make_demo_levels.dh`](make_demo_levels.dh) | Textkarten → Level-Set, mit Prüfung |
| [`convert_dat.dh`](convert_dat.dh) | `.dat`/`.ccl` → Level-Set |
| [`download_sfx.dh`](download_sfx.dh), [`download_music.dh`](download_music.dh) | Soundeffekte und Musik neu laden |
| [`docs/technik.md`](docs/technik.md) | Regeln, Levelformat und Grafik im Einzelnen |

![Alle Kacheln](assets/_contact.png)

Die Regeln (dünne Wände, Fallen, Kloner, Eisecken, Zugfolge der Roboter …)
halten Prüfsammlungen fest:

```
dhrt test tests/pruef
```

**Neugierig auf die Sprache?**
[Website](https://hasoschno70.github.io/Drachenhauch/) ·
[Im Browser ausprobieren](https://hasoschno70.github.io/Drachenhauch/spielwiese/) ·
[Quelltext](https://github.com/HasoSchno70/Drachenhauch)

Mehr aus Drachenhauch:
[Nachtflug](https://github.com/HasoSchno70/Nachtflug) und
[Lichterglanz](https://github.com/HasoSchno70/Lichterglanz) (Demos, im Browser),
[Glutfaden](https://github.com/HasoSchno70/Glutfaden) (Kreuzstich-Editor),
[Funkenflug](https://github.com/HasoSchno70/Funkenflug) (Schaltpläne),
[Rauchzeichen](https://github.com/HasoSchno70/Rauchzeichen) (Schreiben),
[Ahnenglut](https://github.com/HasoSchno70/Ahnenglut) (Stammbäume).

## Lizenz und Dank

Von Hans Schnorrenberger. Code und Grafik stehen wahlweise unter
[MIT](LICENSE-MIT) oder [Apache-2.0](LICENSE-APACHE).

* **Musik:** Juhani Junkala, CC0 ([Einzelheiten](assets/music/CREDITS.txt))
* **Soundeffekte:** Kenney, *Interface Sounds*, CC0 ([Einzelheiten](assets/sfx/CREDITS.txt))
* **Schrift:** Roboto, Apache-2.0 ([Einzelheiten](assets/CREDITS_font.txt))

„Chip's Challenge“ ist eine Marke der jeweiligen Rechteinhaber. Dieses Spiel ist
ein unabhängiges Projekt mit eigenem Namen und eigener Grafik und nicht mit
ihnen verbunden.

Entstanden ist das Spiel im Repository von Drachenhauch und liegt dort weiter
unter
[`spiele/circuitrunner`](https://github.com/HasoSchno70/Drachenhauch/tree/main/spiele/circuitrunner);
die Geschichte ist mitgekommen. Verweise wie `HasoSchno70/Drachenhauch#153` in
den Commits zeigen auf die Pull Requests dort.
