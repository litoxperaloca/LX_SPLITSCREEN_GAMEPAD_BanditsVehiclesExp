<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.23+` · [Cambios](CHANGELOG.md) · `CC0`

</div>

# LX Bandits Vehicles: pantalla dividida y mandos

Parche de pantalla dividida (splitscreen, coop local) para [Bandits Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=3844209065), en Project Zomboid Build 42: de 1 a 4 jugadores, una PC, un mando cada uno.

Bandits Vehicles está hecho para un jugador por PC. En pantalla dividida, los autos cerca del segundo jugador desaparecían o no volvían, a los dos los perseguían por una misma ruta mezclada y los disparos se dibujaban en la mitad equivocada.

> [!NOTE]
> **Versión temprana.** Por ahora probada fuera del juego, con 1, 2, 3 y 4 jugadores. Si algo falla, contame qué hacía el auto y a qué jugador seguía.

## Qué hace

- **Persiguen bien a cualquiera.** Cada jugador tiene su propia ruta: el auto sigue a quien persigue y no a una mezcla de los dos.
- **Los autos cerca del jugador 2 no desaparecen.** El borde del mapa se mide en el mapa de quien está al lado del auto, y un auto que salió puede volver cerca de cualquiera.
- **No dudan.** Una cuadrilla sigue a quien venía persiguiendo, salvo que otro esté mucho más cerca. El que dispara, también.
- **No se frenan si muere el jugador 1.** Pasa a contar el jugador vivo más cercano.
- **Cada jugador con su espera entre ataques.** Si viajan juntos, un ataque cuenta para los dos.
- **Disparos en cada pantalla.** Cada jugador que esté cerca los ve en su parte, con su zoom. Vale para todos los Bandits, también a pie.
- **Mandos.** El mod no tiene controles que aprender. Su menú de pruebas, que aparece en modo debug, ahora anda bien con mando: el auto aparece adelante y no encima tuyo.
- **Registro en silencio.** El original anota todo lo que deciden los bandidos. Ahora solo lo hace si se lo pedís, en **Opciones**, **MODS**.
- **Opciones de la partida en español.** El original las trae en inglés y ruso.
- **No se redistribuye nada de Bandits Vehicles.** Sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar.

## Instalación

**Necesita:** [Bandits Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=3844209065), [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853) y [LX Bandits Split](https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369).

1. Copiá la carpeta a `C:\Users\<vos>\Zomboid\mods\` (Linux: `~/Zomboid/mods/`, macOS: `~/Library/Application Support/Zomboid/mods/`).
2. En **Mods**, en el menú principal, activá todos y dejá este después de Bandits Vehicles. Cada partida guardada tiene su propia lista: cambiala también ahí.
3. La primera vez, ZombieBuddy pregunta si puede cargar la parte Java de este mod. Decile que sí: sin ella los autos persiguen bien solo al jugador 1, y un aviso en pantalla lo dice.

Hecho para Bandits Vehicles 1.0.0. Anda en partidas ya empezadas.

## Límites conocidos

- En un servidor en línea todo queda como en el original.
- Si jugás solo cambia muy poco: el registro, los textos y el menú de pruebas.
- Con Project Viewpoint en 3D, los disparos los dibuja Bandits Vehicles, como siempre.

## Licencia

CC0 1.0, dominio público, para el código de este mod. Bandits Vehicles es de su autor y no declara licencia: pedile permiso antes de usar sus archivos.
