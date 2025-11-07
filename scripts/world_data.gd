class_name WorldData extends Resource

var tileCoordArray : Array[Vector2i]




func setTileCoords( map : Node) -> void:
	for t in map.get_children():
		if t is TileNode:
			tileCoordArray.append(t.coordinate)
