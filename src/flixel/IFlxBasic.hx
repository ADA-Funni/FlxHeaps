package flixel;

import flixel.FlxTypedBasic;
import flixel.FlxBasic;
import flixel.util.typeLimit.OneOfTwo;

typedef IFlxBasic = OneOfTwo<FlxBasic, FlxTypedBasic<Any>>;