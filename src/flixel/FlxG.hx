package flixel;

class FlxG {
    public static var game:FlxGame;
    public static var state:FlxState;

    public static function switchState(s:FlxState) {
        state?.destroy();

        state = s;
        FlxG.game.setScene(state.s2d);
        state?.create();
    }
}