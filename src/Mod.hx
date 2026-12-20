import content.*; // hi my friends

import arc.util.Log;

class Mod extends mindustry.mod.Mod {
	public static function main() : Void {
		// Nothing ever happens
	}

	public function new() : Void {
		super();

		Log.info("Hi from haxe! We haxing it. I'm haxing you. Rah");
	}

	@:overload
	public override function loadContent() : Void {
		ModItems.load();
		ModBlocks.load();
	}
}