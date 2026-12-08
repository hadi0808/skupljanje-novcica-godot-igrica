extends Area2D

signal dodirnuta

func _ready() -> void:
    body_entered.connect(_na_ulazak)

func _na_ulazak(tijelo: Node2D) -> void:
    if tijelo.is_in_group("igrac"):
        dodirnuta.emit()
