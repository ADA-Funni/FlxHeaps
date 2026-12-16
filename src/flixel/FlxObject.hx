package flixel;

import h2d.Object;

class FlxObject extends FlxBasic {
    public var obj:Object;

	public function new() {
	    super();

		obj = new Object();
	}

    public override function update(elapsed:Float) {
        super.update(elapsed);
    }

    public override function destroy() {
        super.destroy();

        obj.remove();
    }
}
