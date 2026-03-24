package;

import flixel.FlxCamera;
import flixel.FlxG;
import flixel.FlxGame;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		#if debug
		FlxG.debugger.drawDebug = true;
		#end

		super();
		FlxCamera.defaultZoom = 3;
		addChild(new FlxGame(0, 0, PlayState));
	}
}
