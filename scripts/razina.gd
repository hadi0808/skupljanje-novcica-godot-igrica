extends Node2D

var bodovi: int = 0
var zivoti: int = 3
var zavrseno: bool = false
var prijelaz: bool = false
@onready var pocetni_polozaj: Vector2 = $Igrac.position

func _ready() -> void:
    for novcic in get_tree().get_nodes_in_group("novcici"):
        novcic.pokupljen.connect(_na_novcic)
    for opasnost in get_tree().get_nodes_in_group("opasnosti"):
        opasnost.dodirnuta.connect(_izgubi_zivot)
    $Cilj.dosegnut.connect(_na_cilj)
    $HUD.prikazi_bodove(bodovi)
    $HUD.prikazi_zivote(zivoti)
    $Pauza.izbornik_zatrazen.connect(_na_izbornik)
    $EkranKraja.ponovi_zatrazeno.connect(_na_ponovi)
    $EkranKraja.izbornik_zatrazen.connect(_na_izbornik)

func _na_novcic(vrijednost: int) -> void:
    if zavrseno:
        return
    bodovi += vrijednost
    $HUD.prikazi_bodove(bodovi)
    $ZvukNovcica.play()

func _izgubi_zivot() -> void:
    if zavrseno:
        return
    zivoti -= 1
    $HUD.prikazi_zivote(zivoti)
    $ZvukGubitka.play()
    if zivoti <= 0:
        _zavrsi_igru(false)
    else:
        $Igrac.set_deferred("position", pocetni_polozaj)
        $Igrac.velocity = Vector2.ZERO

func _na_cilj() -> void:
    _zavrsi_igru(true)

func _zavrsi_igru(pobjeda: bool) -> void:
    if zavrseno:
        return
    zavrseno = true
    $Pauza.aktivna = false
    get_tree().paused = true
    $EkranKraja.prikazi(pobjeda, bodovi)

func _na_ponovi() -> void:
    if prijelaz:
        return
    prijelaz = true
    if $ZvukGubitka.playing:
        await $ZvukGubitka.finished
    if $ZvukNovcica.playing:
        await $ZvukNovcica.finished
    get_tree().paused = false
    get_tree().reload_current_scene()

func _na_izbornik() -> void:
    if prijelaz:
        return
    prijelaz = true
    if $ZvukGubitka.playing:
        await $ZvukGubitka.finished
    if $ZvukNovcica.playing:
        await $ZvukNovcica.finished
    get_tree().paused = false
    get_tree().change_scene_to_file("res://scenes/glavni_izbornik.tscn")
