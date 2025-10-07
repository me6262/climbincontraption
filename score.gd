extends Node




var first_run = true


var music: AudioStreamPlayer
@export var score = 0

func _ready() -> void :
    music = AudioStreamPlayer.new()
    add_child(music)
    music.process_mode = Node.PROCESS_MODE_ALWAYS
    music.stream = load("res://8-bit-air-fight-158813.mp3")
    music.play()


func _process(delta: float) -> void :
    if !music.playing:
        music.play()
