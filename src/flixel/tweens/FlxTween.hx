package flixel.tweens;

// TODO: Add proper tweens
class FlxTween {
    public var manager:FlxTweenManager;

	public function new() {}

	public static function tween(object:Dynamic, properties:Dynamic, duration:Float, options:Dynamic):FlxTween {
	    var t = new FlxTween();
		FlxG.game.tweenManager.addChild(t);
		
		return t;
	}
}
