extends CanvasLayer

signal ponovi_zatrazeno
signal izbornik_zatrazen

func _ready() -> void:
    hide()
    $Centar/Gumbi/Ponovo.pressed.connect(ponovi_zatrazeno.emit)
    $Centar/Gumbi/Izbornik.pressed.connect(izbornik_zatrazen.emit)

func prikazi(pobjeda: bool, bodovi: int) -> void:
    $Centar/Gumbi/Naslov.text = "Pobjeda!" if pobjeda else "Poraz!"
    $Centar/Gumbi/Rezultat.text = "Bodovi: %d" % bodovi
    show()
    $Centar/Gumbi/Ponovo.grab_focus()
