#!/usr/bin/env bash
# Baut das fertige Paket fuer das System, auf dem es laeuft (--export bindet
# die Laufzeit des eigenen Systems ein).
#
#   paket/packen.sh <dhrt> <fassung> <system>     z. B.  dhrt 1.0 linux-x86_64
#
# Ergebnis: dist/Circuit-Runner-<fassung>-<system>.zip bzw. .tar.gz
set -euo pipefail
dhrt="$1"; fassung="$2"; system="$3"
cd "$(dirname "$0")/.."

# Mitgepackt wird der Ordner levels/ -- fremde Sets duerfen nicht hinaus.
if [ -n "$(git status --porcelain --ignored -- levels assets)" ]; then
    echo "levels/ oder assets/ enthaelt Dateien, die git nicht kennt:" >&2
    git status --short --ignored -- levels assets >&2
    exit 1
fi

name="Circuit-Runner-$fassung-$system"
ziel="dist/$name"
[ -e "$ziel" ] && { echo "$ziel gibt es schon" >&2; exit 1; }
mkdir -p "$ziel"

case "$system" in
windows-*)
    "$dhrt" --export circuitrunner.dh "$ziel/CircuitRunner.exe" --symbol bilder/symbol.png
    "$dhrt" --export convert_dat.dh "$ziel/LevelKonverter.exe"
    ;;
*)
    "$dhrt" --export circuitrunner.dh "$ziel"
    "$dhrt" --export convert_dat.dh "$ziel"
    mv "$ziel/circuitrunner" "$ziel/CircuitRunner"
    mv "$ziel/convert_dat" "$ziel/LevelKonverter"
    ;;
esac

cp paket/LIESMICH.txt LICENSE-MIT LICENSE-APACHE "$ziel/"
cp "$(dirname "$dhrt")/THIRD-PARTY-NOTICES-IDE.txt" "$ziel/THIRD-PARTY-NOTICES.txt"

cd dist
case "$system" in
windows-*) 7z a -bso0 "$name.zip" "$name" ;;
*)         tar -czf "$name.tar.gz" "$name" ;;
esac
ls -la
