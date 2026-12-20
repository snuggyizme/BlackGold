# Change this i guess if u really wanna
MOD_DIR="$HOME/.steam/debian-installation/steamapps/common/Mindustry/saves/mods"
NAME="BlackGold"

echo "---- 1. building"
mkdir -p bin
haxe build.hxml

echo "---- 2. copying to mods folder..."
mkdir -p "$MOD_DIR"
cp -f bin/Mod.jar "$MOD_DIR/$NAME.jar"

echo "---- done!"
