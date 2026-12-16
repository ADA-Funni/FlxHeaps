package flixel;

import flixel.util.FlxTimerManager;
import flixel.tweens.FlxTweenManager;
import hxd.SceneEvents.InteractiveScene;
import flixel.FlxG;
#if hlminiaudio
import miniaudio.Miniaudio;
#end
import hxd.App;

class FlxGame extends App {
    public var width:Int = 640;
    public var height:Int = 480;
    public var fps:Int;

    public var base:FlxBasic;

    public var tweenManager:FlxTweenManager;
    public var timerManager:FlxTimerManager;

    public function new(width:Int = 0, height:Int = 0, fps:Int = 60) {
        super();

        FlxG.game = this;

        if (width != 0)
            this.width = width;

        if (height != 0)
            this.height = height;

        this.fps = fps;
    }

    override function setup() {
        var initDone = false;
        #if hlminiaudio
        Miniaudio.init();
        #end
		engine.onReady = @:privateAccess App.staticHandler;
		engine.onContextLost = onContextLost;
		engine.onResized = function() {
			if( s2d == null ) return; // if disposed
			s2d.checkResize();
			if( initDone ) onResize();
		};
		s3d = new h3d.scene.Scene();
		s2d = new h2d.Scene();
		s2d.mark = mark;
		sevents = new hxd.SceneEvents();
		sevents.addScene(s2d);
		sevents.addScene(s3d);
		loadAssets(function() {
			initDone = true;
			init();
			hxd.Timer.skip();
			mainLoop();
			hxd.System.setLoop(mainLoop);
			engine.driver.present();
			hxd.Key.initialize();
		});
    }

    public override function init() {
        super.init();

        #if hldx
        hxd.Window.getInstance().setPosition(Std.int((hxd.System.width - hxd.Window.getInstance().width) / 2), Std.int((hxd.System.height - hxd.Window.getInstance().height) / 2));
        #end

        hxd.Window.getInstance().onClose = function() {
            // Fucking close OpenAL, PLEASE!
            var sndManager = hxd.snd.Manager.get();
            if (sndManager != null) {
                sndManager.stopAll();
                sndManager.cleanCache();
                sndManager.dispose();
            }
            hxd.System.exit();

            return true;
        };

        base = new FlxBasic();

        tweenManager = new FlxTweenManager();
        base.addChild(tweenManager);
        
        timerManager = new FlxTimerManager();
        base.addChild(timerManager);
    }

    public override function setScene(scene:InteractiveScene, disposePrevious:Bool = true) {
        super.setScene(scene, disposePrevious);
        s2d.scaleMode = LetterBox(width, height, false, Left, Top);

        #if debug
        trace("Switched scene to: " + Type.getClassName(Type.getClass(scene)));
        #end
    }

    override function mainLoop() {
        var fuck = hxd.Timer.lastTimeStamp;
        var fuckOffset = 1 / hxd.Timer.wantedFPS;
        var targetFuck = fuck + fuckOffset;
        // Loop until exact FPS
        while (haxe.Timer.stamp() < targetFuck) {}

        hxd.Timer.update();
		sevents.checkEvents();
		if( isDisposed ) return;
		update(hxd.Timer.dt);
		if( isDisposed ) return;
		var dt = hxd.Timer.dt; // fetch again in case it's been modified in update()
		if( s2d != null ) s2d.setElapsedTime(dt);
		if( s3d != null ) s3d.setElapsedTime(dt);
		engine.render(this);

        #if hlminiaudio
        Miniaudio.update();
        #end
    }

    override function update(dt:Float) {
        super.update(dt);

        base.update(dt);
        FlxG.state?.update(dt);
    }

    override function dispose() {
        super.dispose();

        base.destroy();
        FlxG.state.destroy();
    }
}
