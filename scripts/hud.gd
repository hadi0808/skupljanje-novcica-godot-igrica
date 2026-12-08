extends CanvasLayer

func prikazi_bodove(bodovi: int) -> void:
    $Okvir/Redak/Bodovi.text = "Bodovi: %d" % bodovi

func prikazi_zivote(zivoti: int) -> void:
    for i in range($Okvir/Redak/Zivoti.get_child_count()):
        $Okvir/Redak/Zivoti.get_child(i).visible = i < zivoti
