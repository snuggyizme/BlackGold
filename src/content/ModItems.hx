package content;

import arc.util.Log;
import arc.graphics.Color;
import mindustry.type.Item;

class ModItems {
	public static var limestone: Item;
	public static var lime: Item;
	public static var iron: Item;
	public static var concrete: Item;
	public static var lignite: Item;
	public static var blackCoal: Item;

	public static function load() : Void {
		Log.info("Black gold - load items");
		limestone = new Item("limestone", Color.valueOf("b0b0b0")); // bob ? is that u // bobs ur uncle BWAAAAAH AAAH AHH
		limestone.lowPriority = true;
		limestone.buildable = false;

		lime = new Item("lime", Color.valueOf("d8d8d8")); // half bob january
		lime.buildable = false;

		iron = new Item("iron", Color.valueOf("575757")); // jamiraqui was kinda cool
		iron.cost = 2.5;

		concrete = new Item("concrete", Color.valueOf("7a7b76")); // nuclear option dynamic soundtrack isnt bad yk (i lied its like peak shit holy fuh)
		concrete.cost = 1.5;

		lignite = new Item("lignite", Color.valueOf("4d372c")); // my ears hurt
		lignite.buildable = false;
		lignite.flammability = 1.0;

		blackCoal = new Item("black-coal", Color.valueOf("373737")); // my eye hurts
		blackCoal.buildable = false;
		blackCoal.flammability = 1.6;
	}
}