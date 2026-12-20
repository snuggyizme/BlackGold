package blocks;

import mindustry.world.blocks.production.Pump.Pump_PumpBuild;

class BorePumpBuild extends Pump_PumpBuild {
	@:overload
	public override function onProximityUpdate() : Void {
		super.onProximityUpdate();
	}
}