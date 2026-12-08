extends CharacterBody2D

@export var brzina: float = 220.0
@export var sila_skoka: float = 420.0
@export var gravitacija: float = 900.0

@onready var animacija: AnimatedSprite2D = $Animacija

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y += gravitacija * delta
    if Input.is_action_just_pressed("skok") and is_on_floor():
        velocity.y = -sila_skoka
        $ZvukSkoka.play()
    var smjer = Input.get_axis("ui_left", "ui_right")
    velocity.x = smjer * brzina
    move_and_slide()
    if smjer != 0:
        animacija.flip_h = smjer < 0
    if not is_on_floor():
        animacija.play("skok")
    elif smjer != 0:
        animacija.play("trcanje")
    else:
        animacija.play("mirovanje")
