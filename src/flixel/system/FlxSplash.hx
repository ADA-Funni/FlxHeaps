package flixel.system;

import hxd.Res;
import h2d.Text;
import h2d.Graphics;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

class FlxSplash extends FlxState {
    public var _gfx:Graphics;
    public var textField:Text;

    final _times = [0.041, 0.184, 0.334, 0.495, 0.636];
	final _colors = [0x00b922, 0xffc132, 0xf5274e, 0x3641ff, 0x04cdfb];
	var _functions:Array<Void->Void>;

    public override function create() {
        super.create();

        _functions = [drawGreen, drawYellow, drawRed, drawBlue, drawLightBlue];

		// TODO: Add Flixel wrapper for Graphics
        _gfx = new Graphics(s2d);
        _gfx.x = 500;
        _gfx.y = 250;

		// TODO: Add FlxText using some font conversion library for bitmap fonts
        textField = new Text(Res.flixel.nokiafc22.toFont(), s2d);
        textField.text = "HaxeFlixel";
        textField.font.resizeTo(16);
        textField.textAlign = Center;

		// TODO: Add FlxSound to prevent me adding this bullshit.
		#if hlminiaudio
        var buffer = Res.flixel.intro.flixel;
        var group = new miniaudio.Miniaudio.SoundGroup();
        var sound = buffer.getStreamSound(group);
        sound.start();

        sound.setOnComplete(() -> {
            sound.dispose();
            group.dispose();
            buffer.dispose();
        });
		#else
		Res.flixel.intro.flixel.play();
		#end

        for (i in 0... _times.length) {
            prepareTimer(_times[i]);
        }
    }

    public override function update(elapsed:Float) {
        super.update(elapsed);

        _gfx.setPosition(s2d.width / 2, s2d.height / 2 - 20);

        textField.maxWidth = s2d.width;
        textField.setPosition(0, _gfx.y + 80);
    }

    private var _curPart:Int = 0;
    function prepareTimer(time:Float) {
        var t = new haxe.Timer(Std.int(time * 1000));
        t.run = function() {
            timerCallback();
            t.stop();
        }
    }

    function timerCallback():Void
	{
		_functions[_curPart]();
		textField.textColor = _colors[_curPart];
		_curPart++;

		if (_curPart == 5)
		{
			// Make the logo a tad bit longer, so our users fully appreciate our hard work :D
			FlxTween.tween(_gfx, {alpha: 0}, 3.0, {ease: FlxEase.quadOut});
			FlxTween.tween(textField, {alpha: 0}, 3.0, {ease: FlxEase.quadOut});
		}
	}

    function drawGreen():Void
	{
		_gfx.beginFill(0x00b922);
		_gfx.moveTo(0, -37);
		_gfx.lineTo(1, -37);
		_gfx.lineTo(37, 0);
		_gfx.lineTo(37, 1);
		_gfx.lineTo(1, 37);
		_gfx.lineTo(0, 37);
		_gfx.lineTo(-37, 1);
		_gfx.lineTo(-37, 0);
		_gfx.lineTo(0, -37);
		_gfx.endFill();
	}

	function drawYellow():Void
	{
		_gfx.beginFill(0xffc132);
		_gfx.moveTo(-50, -50);
		_gfx.lineTo(-25, -50);
		_gfx.lineTo(0, -37);
		_gfx.lineTo(-37, 0);
		_gfx.lineTo(-50, -25);
		_gfx.lineTo(-50, -50);
		_gfx.endFill();
	}

	function drawRed():Void
	{
		_gfx.beginFill(0xf5274e);
		_gfx.moveTo(50, -50);
		_gfx.lineTo(25, -50);
		_gfx.lineTo(1, -37);
		_gfx.lineTo(37, 0);
		_gfx.lineTo(50, -25);
		_gfx.lineTo(50, -50);
		_gfx.endFill();
	}

	function drawBlue():Void
	{
		_gfx.beginFill(0x3641ff);
		_gfx.moveTo(-50, 50);
		_gfx.lineTo(-25, 50);
		_gfx.lineTo(0, 37);
		_gfx.lineTo(-37, 1);
		_gfx.lineTo(-50, 25);
		_gfx.lineTo(-50, 50);
		_gfx.endFill();
	}

	function drawLightBlue():Void
	{
		_gfx.beginFill(0x04cdfb);
		_gfx.moveTo(50, 50);
		_gfx.lineTo(25, 50);
		_gfx.lineTo(1, 37);
		_gfx.lineTo(37, 1);
		_gfx.lineTo(50, 25);
		_gfx.lineTo(50, 50);
		_gfx.endFill();
	}
}
