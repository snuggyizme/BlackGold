import arc.util.Log;
import mindustry.mod.Mod;

class ExampleMod extends Mod {
	public static function main() : Void {
		// Nothing ever happens
	}

	public function new() : Void {
		super();

		Log.info("Hi from haxe! We haxing it. I'm haxing you. Rah");
	}
}