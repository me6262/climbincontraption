extends Area2D

class_name Rock

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void :
    sprite.frame = randf_range(0, 5)
