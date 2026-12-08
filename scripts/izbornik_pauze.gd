extends CanvasLayer

signal izbornik_zatrazen
var aktivna: bool = true

func _ready() -> void:
    hide()
    $Centar/Gumbi/Nastavi.pressed.connect(_prebaci_pauzu)
    $Centar/Gumbi/Izbornik.pressed.connect(_na_izbornik)

func _input(dogadaj: InputEvent) -> void:
    if aktivna and dogadaj.is_action_pressed("ui_cancel"):
        _prebaci_pauzu()
        get_viewport().set_input_as_handled()

func _prebaci_pauzu() -> void:
    get_tree().paused = not get_tree().paused
    visible = get_tree().paused
    if visible:
        $Centar/Gumbi/Nastavi.grab_focus()
    else:
        $Centar/Gumbi/Nastavi.release_focus()
        $Centar/Gumbi/Izbornik.release_focus()

func _na_izbornik() -> void:
    izbornik_zatrazen.emit()
