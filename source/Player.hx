package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.input.gamepad.FlxGamepad;

class Player extends FlxSprite
{
	var up:Bool = false;
	var down:Bool = false;
	var left:Bool = false;
	var right:Bool = false;
	var space:Bool = false;
	var action = "idle";
	var gamepad:FlxGamepad;
	var gamepad_a:Bool = false;
	var gamepad_dpad_left:Bool = false;
	var gamepad_dpad_right:Bool = false;
	var gamepad_analog_x:Float = 0;

	public function new(x:Float = 0, y:Float = 0)
	{
		super(x, y);

		// FlxG.watch.add(this, "x");
		// FlxG.watch.add(this, "y");

		loadGraphic(AssetPaths.samus__png, true, 48, 48);
		setFacingFlip(LEFT, true, false);
		setFacingFlip(RIGHT, false, false);

		setSize(10, 42);
		offset.set(22, 6);

		acceleration.y = 600; // gravity
		maxVelocity.set(150, 400);
		drag.set(800, 0); // only decelerate on X axis

		animation.add("idle", [0]);
		animation.add("walk", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 10);
	}

	override function update(elapsed:Float)
	{
		gamepad = FlxG.gamepads.lastActive;
		updateMovement();
		super.update(elapsed);
	}

	function updateMovement()
	{
		acceleration.x = 0;
		// acceleration.y is not reset — gravity is always active

		up = FlxG.keys.anyPressed([UP, W]);
		down = FlxG.keys.anyPressed([DOWN, S]);
		left = FlxG.keys.anyPressed([LEFT, A]);
		right = FlxG.keys.anyPressed([RIGHT, D]);
		space = FlxG.keys.anyPressed([SPACE]);
		if (gamepad != null)
		{
			gamepad_a = gamepad.pressed.A;
			gamepad_dpad_left = gamepad.pressed.DPAD_LEFT;
			gamepad_dpad_right = gamepad.pressed.DPAD_RIGHT;
			gamepad_analog_x = gamepad.getXAxis(LEFT_ANALOG_STICK);
		}

		if (up && down)
		{
			up = down = false;
		}

		if (left && right)
		{
			left = right = false;
		}

		if (left || right || gamepad_dpad_left || gamepad_dpad_right)
		{
			if (left || gamepad_dpad_left)
			{
				acceleration.x = -800;
				facing = LEFT;
				offset.x = 14;
			}
			else if (right || gamepad_dpad_right)
			{
				acceleration.x = 800;
				facing = RIGHT;
				offset.x = 22; // pixels from frame left to hitbox left
			}
		}

		if (gamepad_analog_x != 0)
		{
			acceleration.x = 800 * gamepad_analog_x;

			if (gamepad_analog_x < 0)
			{
				facing = LEFT;
				offset.x = 14;
			}
			else if (gamepad_analog_x > 0)
			{
				facing = RIGHT;
				offset.x = 22;
			}
		}

		if ((space || gamepad_a) && isTouching(DOWN))
			velocity.y = -500;

		action = "idle";
		// check if the player is moving, and not walking into walls
		if (velocity.x != 0)
		{
			action = "walk";
		}

		switch (facing)
		{
			case LEFT, RIGHT:
				animation.play(action);
			case _:
		}
	}
}
