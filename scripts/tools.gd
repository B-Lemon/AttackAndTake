@tool
extends EditorScript

# Called when the script is executed (using File -> Run in Script Editor).
func _run() -> void:
	build_map()

func build_map() -> void:
	var root = Node3D.new()
	root.name = "THE_MAP"
	var scene = PackedScene.new()
	var tileScene : PackedScene = preload("res://scenes/tile.tscn")
	
	for j in range(0, 152):
		for i in range( 1 + (j/2) , 81 + (j/2)):
			var new_tile = tileScene.instantiate()
			var tile_data = Tile.new()
			
			tile_data.coordinate = Vector2i(i,j)
			new_tile.position = GridSystem.basisVecI*i + GridSystem.basisVecJ*j 
			new_tile.data = tile_data
			
			# Name and apply Coordinates
			new_tile.name = "tile" + str(j) + "x" + str(i)
			
			# setmesh and rand color
			new_tile.set_mesh(load("res://meshes/hex_tile.mesh"))
			var color = Color(randf(), randf(), randf())
			var mat = StandardMaterial3D.new()
			mat.albedo_color = color
			new_tile.material_override = mat
			
			root.add_child(new_tile)
			new_tile.owner = root
	
	var e1 = scene.pack(root)
	if e1 == OK:
		var e2 = ResourceSaver.save(scene, "res://scenes/map.tscn")
		if e2 != OK:
			push_error("YIKES DIDNT SAVE MAP")
