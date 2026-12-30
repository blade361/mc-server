#!/bin/sh
# GAMEMODE=skyblock|oneblock|acidisland|caveblock, applied to Paper servers already started once
case "${GAMEMODE:-}" in
  skyblock) a=BSkyBlock v=1.21.1;; oneblock) a=AOneBlock v=1.30.0;;
  acidisland) a=AcidIsland v=2.2.0;; caveblock) a=CaveBlock v=1.24.0;;
  "") exit 0;; *) echo "Unknown GAMEMODE: $GAMEMODE"; exit 0;;
esac
get() { [ -f "$2" ] || { curl -fsSL -o "$2.part" "https://github.com/BentoBoxWorld/$1" && mv "$2.part" "$2"; }; }
find "${DATA:-/data}" -name server.properties | while read -r f; do
  p="$(dirname "$f")/plugins"; [ -d "$p" ] || continue
  mkdir -p "$p/BentoBox/addons"
  get BentoBox/releases/download/3.27.0/BentoBox-3.27.0.jar "$p/BentoBox-3.27.0.jar"
  get "$a/releases/download/$v/$a-$v.jar" "$p/BentoBox/addons/$a-$v.jar"
  echo "Installed $a in $p"
done
