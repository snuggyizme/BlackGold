package content;

import mindustry.type.ItemStack;
import mindustry.world.blocks.production.GenericCrafter;

class ModBlocks {
	public static var kiln: GenericCrafter;

	public static function load() : Void {
		kiln = new GenericCrafter("kiln"); 
		kiln.craftTime = 2;
		kiln.consumeItems(new ItemStack(ModItems.limestone, 3));
		kiln.outputItem = new ItemStack(ModItems.lime, 2);
		kiln.size = 2;
	}
}