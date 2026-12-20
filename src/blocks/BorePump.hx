package blocks;

import arc.func.Prov;
import mindustry.gen.Building;
import mindustry.world.Tile;
import mindustry.game.Team;
import mindustry.world.blocks.production.Pump;

class BorePump extends Pump {
	public function new(name: String) : Void {
		super(name);

		buildType = new PumpProvider(this); // RAAAHH IT WORKS
	}

	@:overload
	public override function canPlaceOn(_tile: Tile, _team: Team, _rotation: Int) : Bool {
		return true; // Not restricted to water
	}
}

private class PumpProvider implements Prov<Building> {
	public function new(pump: BorePump) : Void {
		this.pump = pump;
	}

	var pump: BorePump;

	public function get() : Building {
		return new BorePumpBuild(pump);
	}
}