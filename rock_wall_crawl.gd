extends Node2D
@onready var rock_scene: PackedScene = preload("res://rock.tscn")
var last_point = Vector2(0, 0)
@onready var tiles = $TileMap

func _ready() -> void :
    generate()


func generate():

    var all_points: Array[Vector2i] = []
    for i in 200:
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
