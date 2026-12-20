package content;

import arc.graphics.Color;
import mindustry.type.Item;

class ModItems {
	public static var limestone: Item;
	public static var lime: Item;

	public static function load() : Void {
		limestone = new Item("limestone", Color.valueOf("b0b0b0")); // bob ? is that u // bobs ur uncle BWAAAAAH AAAH AHH
		limestone.lowPriority = true;

		lime = new Item("lime", Color.valueOf("d8d8d8")); // half bob january
	}
}