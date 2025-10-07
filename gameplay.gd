extends Node2D

var dir = 1
var forward = true
var rock_wall: Node2D
@onready var rock_wall_res = preload("res://rock_wall_crawl.tscn")
@onready var player: PointLight2D = get_tree().get_first_node_in_group("player")



func _ready() -> void :
    rock_wall = $rock_wall
    $AnimationPlayer.play("day_night", -1, 1 * 1.5)
    rock_wall.position = Vector2(28, 23)



















func _process(delta: float) -> void :
    if $DirectionalLight2D.energy < 0.4:

        player.color = Color.WHITE
    else:
        player.color = Color.BLACK


func _on_animation_player_animation_finished(anim_name: StringName) -> void :
    forward = not forward
    dir = - dir
    $AnimationPlayer.play("day_night", -1, dir * 1.5, forward)


func _on_player_lose(score: int) -> void :
    rock_wall.queue_free()
    rock_wall = rock_wall_res.instantiate()
    rock_wall.position = Vector2(28, 23)

    add_child(rock_wall)
