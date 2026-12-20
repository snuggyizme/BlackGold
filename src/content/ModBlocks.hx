package content;

import mindustry.world.meta.BuildVisibility;
import arc.util.Log;
import mindustry.type.ItemStack;
import mindustry.world.blocks.production.GenericCrafter;
import mindustry.type.Category;
import mindustry.content.Items;

class ModBlocks {
	public static var kiln: GenericCrafter;
	public static var concreteMixer: GenericCrafter;

	public static function secToTick(seconds: Float) : Float {
		return seconds * 60;
	}

	public static function load() : Void {
		Log.info("Black gold - load blocks");

		kiln = new GenericCrafter("kiln"); 
		kiln.craftTime = secToTick(2);
		kiln.hasItems = true;
		kiln.consumeItems(new ItemStack(ModItems.limestone, 3));
		kiln.outputItem = new ItemStack(ModItems.lime, 2);
		kiln.size = 2;
		kiln.requirements(
			Category.crafting,
			BuildVisibility.shown,
			ItemStack.with(ModItems.iron, 15),
		);

		concreteMixer = new GenericCrafter("concrete-mixer");
		concreteMixer.craftTime = secToTick(3);
		concreteMixer.hasItems = true;
		concreteMixer.consumeItems(
			new ItemStack(Items.sand, 9),
			new ItemStack(ModItems.lime, 3),
		);
		concreteMixer.outputItem = new ItemStack(ModItems.concrete, 10);
		concreteMixer.size = 3;
		concreteMixer.requirements(
			Category.crafting,
			BuildVisibility.shown,
			ItemStack.with(ModItems.iron, 55),
		);
	}
}