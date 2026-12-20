package world;

class ValueNoise {
	public static function get(x: Int, y: Int) : Float {
		// Value noise
		function fract(v: Float) : Float {
			return v - Math.ffloor(v);
		}

		function lerp(a: Float, b: Float, d: Float) : Float {
			return a + d * (b - a);
		}

		function hash(x: Float, y: Float, s: Float) : Float {
			return fract(Math.sin(x * 12.9898 + y * 78.233 + s * 43.123) * 43768.5105);
		}

		var x0: Float = Math.ffloor(x);
		var y0: Float = Math.ffloor(y);
		var x1: Float = x0 + 1.0;
		var y1: Float = y0 + 1.0;

		var fx: Float = x - x0;
		var fy: Float = y - y0;

		var ux: Float = fx * fx * (3.0 - 2.0 * fx);
		var uy: Float = fy * fy * (3.0 - 2.0 * fy);

		var sf: Float = RunData.noiseSeed;

		var h00: Float = hash(x0, y0, sf);
		var h10: Float = hash(x1, y0, sf);
		var h01: Float = hash(x0, y1, sf);
		var h11: Float = hash(x1, y1, sf);

		var nx0: Float = lerp(h00, h10, ux);
		var nx1: Float = lerp(h01, h11, ux);

		return lerp(nx0, nx1, uy);
	}
}