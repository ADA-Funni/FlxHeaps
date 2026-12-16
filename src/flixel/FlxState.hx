package flixel;

class FlxState extends FlxBasic {
    public var s2d:h2d.Scene;
    public var s3d:h3d.scene.Scene;

    public function new(?createRenderer, ?createLightSystem) {
        super();

        s2d = new h2d.Scene();
        s3d = new h3d.scene.Scene(createRenderer, createLightSystem);
    }

    public function create() {}

    public override function update(elapsed:Float) {
        super.update(elapsed);
    }

    public override function destroy() {
        super.destroy();

        s2d?.dispose();
        s3d?.dispose();
    }
}
