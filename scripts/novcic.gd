extends Area2D

signal pokupljen(vrijednost: int)
@export var vrijednost: int = 1

func _ready() -> void:
    body_entered.connect(_na_ulazak)
    if vrijednost > 1:
        $Slika.modulate = Color(0.55, 1.0, 1.0)

func _na_ulazak(tijelo: Node2D) -> void:
    if tijelo.is_in_group("igrac") and not is_queued_for_deletion():
        pokupljen.emit(vrijednost)
        queue_free()
