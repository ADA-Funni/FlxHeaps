package;

import flixel.system.FlxSplash;
import flixel.FlxG;
import hxd.Res;

class Main extends flixel.FlxGame {
    static function main() {
        Res.initLocal('res');

        // Welcome to a recreational programming session with meesta azozin

        new Main(1280, 720, 60);
    }

    override function init() {
        super.init();

        FlxG.switchState(new FlxSplash());
    }
}
