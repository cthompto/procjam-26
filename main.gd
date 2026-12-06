extends Node3D

@export var hedge: PackedScene

func _on_maze_generated(tilemap: TileMapLayer) -> void:
	for cell in tilemap.get_used_cells():
		if (tilemap.get_cell_atlas_coords(cell) == Vector2i(0,0)):
			var new_hedge: Node3D = hedge.instantiate()
			new_hedge.position = Vector3i(cell.x, 0, cell.y)
			$Hedges.add_child(new_hedge)
