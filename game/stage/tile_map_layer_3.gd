class_name UpdatableTileMap
extends TileMapLayer

# Lista de itens antes de serem queimados e depois
# Exemplo: arbusto normal -> arbusto queimado
@export var burn_map: Dictionary[Vector2i, Vector2i] = {
	Vector2i(0, 0): Vector2i(0, 1), 
}

# Stores cached data so we don't recalculate positions or repaint every frame
var _burnable_cells: Array[Dictionary] = []

func _ready() -> void:
	_cache_burnable_cells()

func _cache_burnable_cells() -> void:
	_burnable_cells.clear()
	for cell in get_used_cells():
		var atlas_coords := get_cell_atlas_coords(cell)
		if burn_map.has(atlas_coords):
			_burnable_cells.append({
				"coords": cell,
				"source_id": get_cell_source_id(cell),
				"normal_atlas": atlas_coords,
				"burned_atlas": burn_map[atlas_coords],
				"world_x": to_global(map_to_local(cell)).x,
				"is_burned": false,
			})

# Call this whenever your fire's x_value changes (e.g., in _process or a setter)
func update_burn_line(x_value: float) -> void:
	for data in _burnable_cells:
		var should_be_burned: bool = data["world_x"] < x_value
		if should_be_burned != data["is_burned"]:
			data["is_burned"] = should_be_burned
			var target_atlas: Vector2i = data["burned_atlas"] if should_be_burned else data["normal_atlas"]
			set_cell(data["coords"], data["source_id"], target_atlas)
