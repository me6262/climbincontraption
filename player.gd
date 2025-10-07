extends CharacterBody2D

var d = 0.0
var radius = 24
var speed = 2.8
var toggle = true
var last_pos = Vector2(24, 24)
var left_in_boulder = true
var right_in_boulder = false
var score = 0
var offset = 0
var moving = false
var invincible = false

signal lose(score: int)

func _ready() -> void :
    rotation_degrees = 90

func _physics_process(delta: float) -> void :




    if Input.is_action_just_pressed("click") and not get_tree().paused:
        if not moving:
            moving = true
            invincible = false
            return

        toggle = not toggle
        if speed <= 5.5:
            speed += 0.8 * delta
        if toggle:
            last_pos = position + Vector2(-24.0, 0).rotated(rotation)
        else:
            last_pos = position + Vector2(24.0, 0).rotated(rotation)
        $AudioStreamPlayer2D.playing = true
        score += 1
        $CanvasLayer / score.text = "%d" % score
        $CanvasLayer / score2.text = "%s" % speed
    if toggle:
        if !left_in_boulder and not invincible:
            if score > Score.score:
                Score.score = score
            invincible = true
            last_pos = Vector2(24, 24)
            score = 0
            moving = false
            toggle = true
            right_in_boulder = false
            left_in_boulder = true
            d = 0.0
            position = Vector2(27, 49)
            rotation_degrees = 90
            speed = 2.8
            print("lost")
            lose.emit(score)
        rotate_left(delta)


    else:
        if !right_in_boulder and not invincible:
            if score > Score.score:
                Score.score = score
            invincible = true

            last_pos = Vector2(24, 24)
            score = 0
            moving = false
            toggle = true
            right_in_boulder = false
            left_in_boulder = true
            d = 0
            speed = 2.8
            position = Vector2(27, 49)
            rotation_degrees = 90
            print("lost")


            lose.emit(score)
        rotate_right(delta)



func rotate_left(delta) -> void :
    if not moving: return
    d += delta * speed
    rotation -= delta * speed
    position = Vector2(sin(d) * radius, cos(d) * radius) + last_pos

func rotate_right(delta) -> void :
    if not moving: return
    d -= delta * speed
    rotation += delta * speed
    position = Vector2(sin(d) * - radius, cos(d) * - radius) + last_pos


func _on_left_area_entered(area: Area2D) -> void :
    left_in_boulder = true

func _on_left_area_exited(area: Area2D) -> void :
    left_in_boulder = false

func _on_right_area_entered(area: Area2D) -> void :
    right_in_boulder = true


func _on_right_area_exited(area: Area2D) -> void :
    right_in_boulder = false
