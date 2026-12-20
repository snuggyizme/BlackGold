package blocks;

import world.ValueNoise;
import mindustry.world.blocks.production.Pump.Pump_PumpBuild;

class BorePumpBuild extends Pump_PumpBuild {
	var boreTimer: Float = 0.0;

	@:overload
	public override function updateTile() : Void {
		if ( efficiency <= 0 ) { return; }

		boreTimer += edelta();

		if ( boreTimer >= BorePump.boreCycleTime ) {
			boreTimer %= BorePump.boreCycleTime;

			// Extract the goo
			var value: Float = ValueNoise.get(
				cast(tile.x, Int), cast(tile.y, Int),
			);
			var amount: Float = Math.abs(value) * (
				( value > 0 ) ? BorePump.boreWaterMultiplier : BorePump.boreBrineMultiplier
			);
		}

		if ( liquidDrop != null ) {
			var space: Float = liquidCapacity - liquids.get(liquidDrop);s
			dumpLiquid(liquidDrop);
		}
	}
}