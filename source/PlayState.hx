package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.group.FlxGroup;
import flixel.group.FlxSpriteGroup;
import flixel.math.FlxRect;
import flixel.tile.FlxTilemap;

class PlayState extends FlxState
{
	var player:Player;
	var collisionMaps:FlxGroup;

	// Tracks visual container + collision tilemap + world rect per level
	var levelChunks:Array<{container:FlxSpriteGroup, tilemap:FlxTilemap, bounds:FlxRect}> = [];

	// How many pixels beyond the camera edge to keep loaded
	static inline var LOAD_MARGIN = 256;

	override public function create()
	{
		super.create();

		var project = new LdtkProject();
		var world = project.all_worlds.Default;
		collisionMaps = new FlxGroup();

		var depthZeroLevels = world.levels.filter(l -> l.worldDepth == 0);

		for (level in depthZeroLevels)
		{
			var container = new FlxSpriteGroup();
			container.x = level.worldX;
			container.y = level.worldY;
			level.l_Background.render(container);
			level.l_Collisions.render(container);
			level.l_Wall_shadows.render(container);
			container.exists = false;
			add(container);

			var collisionLayer = level.l_Collisions;
			var mapData:Array<Int> = [];
			for (cy in 0...collisionLayer.cHei)
				for (cx in 0...collisionLayer.cWid)
					mapData.push(collisionLayer.hasValue(cx, cy) ? 1 : 0);

			var tilemap = new FlxTilemap();
			tilemap.loadMapFromArray(mapData, collisionLayer.cWid, collisionLayer.cHei, "assets/images/SunnyLand_by_Ansimuz-extended.png", 16, 16);
			tilemap.x = level.worldX;
			tilemap.y = level.worldY;
			tilemap.visible = false;
			tilemap.exists = false;
			collisionMaps.add(tilemap);

			levelChunks.push({
				container: container,
				tilemap: tilemap,
				bounds: FlxRect.get(level.worldX, level.worldY, level.pxWid, level.pxHei)
			});
		}

		add(collisionMaps);

		var minX = Math.POSITIVE_INFINITY, minY = Math.POSITIVE_INFINITY;
		var maxX = Math.NEGATIVE_INFINITY, maxY = Math.NEGATIVE_INFINITY;
		for (level in depthZeroLevels)
		{
			if (level.worldX < minX)
				minX = level.worldX;
			if (level.worldY < minY)
				minY = level.worldY;
			if (level.worldX + level.pxWid > maxX)
				maxX = level.worldX + level.pxWid;
			if (level.worldY + level.pxHei > maxY)
				maxY = level.worldY + level.pxHei;
		}
		FlxG.worldBounds.set(minX, minY, maxX - minX, maxY - minY);

		player = new Player(100, 128);
		add(player);

		FlxG.camera.follow(player, PLATFORMER, 1);
		FlxG.camera.targetOffset.y = -60;
		FlxG.camera.setScrollBoundsRect(minX, minY, maxX - minX, maxY - minY);
	}

	override public function update(elapsed:Float)
	{
		#if debug
		if (FlxG.keys.justPressed.R)
			FlxG.switchState(PlayState.new);
		#end
		// Stream levels in/out based on camera proximity
		var cam = FlxG.camera;
		var camX = cam.scroll.x - LOAD_MARGIN;
		var camY = cam.scroll.y - LOAD_MARGIN;
		var camW = cam.width + LOAD_MARGIN * 2;
		var camH = cam.height + LOAD_MARGIN * 2;

		for (chunk in levelChunks)
		{
			var active = chunk.bounds.x + chunk.bounds.width > camX
				&& chunk.bounds.x < camX + camW
				&& chunk.bounds.y + chunk.bounds.height > camY
				&& chunk.bounds.y < camY + camH;
			chunk.container.exists = active;
			chunk.tilemap.exists = active;
		}

		super.update(elapsed);
		FlxG.collide(player, collisionMaps);
	}
}
