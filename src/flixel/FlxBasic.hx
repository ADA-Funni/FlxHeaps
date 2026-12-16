package flixel;

import flixel.IFlxBasic;
import flixel.FlxTypedBasic;

/**
 * FlxBasic takes members of type FlxBasic and FlxTypedBasic.
 * FlxTypedBasic is there to replace FlxTypedGroup which expected one specific type for members.
 */
typedef FlxBasic = FlxTypedBasic<IFlxBasic>;