extends Control


func _ready() -> void :

    get_tree().get_first_node_in_group("playerguy").connect("lose", reset)
    get_tree().paused = true
    if Score.first_run:
        $Label.hide()
        $Label2.hide()
        print(Score.score)
        Score.first_run = false
    else:
        $Label2.text = "Score: %d" % Score.score



func _on_button_pressed() -> void :
    get_tree().paused = false
    hide()
    $Button.disabled = true
    $Button2.disabled = true
    $Label.hide()
    $Label2.hide()


func _on_button_2_pressed() -> void :
    get_tree().quit()

func reset(_int):
    get_tree().paused = true
    show()
    $Button.disabled = false
    $Button2.disabled = false
    $Label2.text = "Score: %d" % Score.score
    $Label.show()
    $Label2.show()
    pass
