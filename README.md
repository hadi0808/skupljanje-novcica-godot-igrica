# Lovac na novčiće

Jednostavna 2D platformerska igra u Godotu 4. Igrač ima tri života, skuplja novčiće, preskače šiljke i dolazi do zelene zastavice. Običan novčić vrijedi jedan bod, a poseban pet. Nakon dodira sa šiljcima igrač se vraća na početak. Dolazak do zastavice znači pobjedu, a gubitak svih života poraz.

## Tipke
- Lijeva i desna strelica – kretanje.
- Razmaknica – skok.
- Esc – pauza ili nastavak.
- Strelice ili Tab i Enter – odabir gumba u izbornicima.

## Vlastiti signali
- `pokupljen(vrijednost)` – novčić javlja razini da je pokupljen; razina dodaje bodove i osvježava HUD.
- `dodirnuta` – opasnost javlja razini da ju je igrač dodirnuo; razina oduzima život.
- `dosegnut` – cilj javlja razini da je igrač došao do zastavice; razina završava igru.
- `ponovi_zatrazeno` – ekran kraja javlja razini da je zatražena nova igra.
- `izbornik_zatrazen` – pauza i ekran kraja javljaju razini da se treba vratiti u glavni izbornik.

## Grafika, zvukovi i font
- Sprite sheet, novčić, srce i ostala grafika: originalni jednostavni crteži generirani za ovaj projekt uz pomoć ChatGPT-a, CC0 1.0 (https://creativecommons.org/publicdomain/zero/1.0/).
- Zvučni efekti: originalni sintetizirani WAV zvukovi izrađeni za projekt, CC0 1.0.
- Font: Open Sans SemiBold, ugrađeni zadani font Godota 4 (podržava hrvatska slova), SIL Open Font License 1.1. Izvor: https://github.com/godotengine/godot/blob/master/COPYRIGHT.txt i https://docs.godotengine.org/en/stable/tutorials/ui/gui_using_fonts.html. Font se ne distribuira kao zasebna datoteka.

## Pokretanje
U Godotu 4 uvesti `project.godot` i pritisnuti F5.
