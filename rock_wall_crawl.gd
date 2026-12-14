extends Node2D
@onready var rock_scene: PackedScene = preload("res://rock.tscn")
var last_point = Vector2(0, 0)
@onready var tiles = $TileMap
var rock_count = 0
var player: Player

func _ready() -> void :
	player = get_tree().get_first_node_in_group("playerguy")
	generate(20)

func _process(_delta: float) -> void:
	if rock_count < player.score + 6:
		generate(6)

func generate(amount:int):
	print_debug("regenerating more")
	var all_points: Array[Vector2i] = []
	for i in amount:
		rock_count += 1
		var randy = randf_range(0, 135)
		var rock: Rock = rock_scene.instantiate()
		add_child(rock)
		rock.position = last_point + Vector2(48, 0).rotated(deg_to_rad(randy - 135))
		last_point = rock.position

		for j in 5:
			for k in 5:
				all_points += [tiles.local_to_map(rock.position) + Vector2i(j - 2, k - 2)]
	tiles.set_cells_terrain_connect(
		all_points, 
		0, 
		0, 

	)
