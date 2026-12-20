package content;

import mindustry.world.consumers.ConsumeItemFlammable;
import mindustry.content.Liquids;
import mindustry.world.draw.DrawLiquidRegion;
import mindustry.world.draw.DrawRegion;
import mindustry.world.draw.DrawDefault;
import mindustry.world.draw.DrawMulti;
import mindustry.world.blocks.power.ConsumeGenerator;
import mindustry.world.meta.BuildVisibility;
import arc.util.Log;
import mindustry.type.ItemStack;
import mindustry.world.blocks.production.GenericCrafter;
import mindustry.type.Category;
import mindustry.content.Items;

class ModBlocks {
	public static var kiln: GenericCrafter;
	public static var concreteMixer: GenericCrafter;
	public static var steamDynamo: ConsumeGenerator;

	public static inline function secToTick(seconds: Float) : Float {
		return seconds * 60;
	}

	public static inline function tickToSec(ticks: Float) : Float {
		return ticks / 60;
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

		steamDynamo = new ConsumeGenerator("steam-dynamo");
		steamDynamo.hasItems = true;
		steamDynamo.hasLiquids = true;
		steamDynamo.consume(new ConsumeItemFlammable());
		steamDynamo.consumeLiquid(Liquids.water, tickToSec(25.0));
		steamDynamo.powerProduction = tickToSec(65.0);
		steamDynamo.size = 2;
		steamDynamo.explosionFireballs = 4;
		steamDynamo.explosionScorchSize = 3; // Int of doom and despair
		steamDynamo.explosionShake = 2.0;
		var turbine = new DrawRegion("-turbine");
		turbine.rotateSpeed = 10.5;
		steamDynamo.drawer = new DrawMulti(
			arc.struct.Seq.with( // The shit mobile
				new DrawDefault(),
				new DrawLiquidRegion(),
				turbine,
				new DrawRegion("-cover"),
			)
		);
		steamDynamo.requirements(
			Category.power,
			BuildVisibility.shown,
			ItemStack.with(ModItems.iron, 35),
		);
	}
}