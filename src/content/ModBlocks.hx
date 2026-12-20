package content;

import mindustry.world.meta.BuildVisibility;
import arc.util.Log;
import mindustry.type.ItemStack;
import mindustry.world.blocks.production.GenericCrafter;
import mindustry.type.Category;

class ModBlocks {
	public static var kiln: GenericCrafter;

	public static function load() : Void {
		Log.info("Black gold - load blocks");
		kiln = new GenericCrafter("kiln"); 
		kiln.craftTime = 2;
		kiln.hasItems = true;
		kiln.consumeItems(new ItemStack(ModItems.limestone, 3));
		kiln.outputItem = new ItemStack(ModItems.lime, 2);
		kiln.size = 2;
		kiln.requirements(
			Category.crafting,
			BuildVisibility.shown,
			ItemStack.with(ModItems.iron, 15),
		);
	}
}