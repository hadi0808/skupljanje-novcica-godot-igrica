extends Control

func _ready() -> void:
    $Centar/Gumbi/Igraj.pressed.connect(_na_igraj)
    $Centar/Gumbi/Izlaz.pressed.connect(get_tree().quit)
    $Centar/Gumbi/Igraj.grab_focus()

func _na_igraj() -> void:
    get_tree().change_scene_to_file("res://scenes/razina.tscn")
