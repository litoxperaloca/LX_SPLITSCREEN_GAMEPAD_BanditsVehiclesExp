# Cambios

## 0.1.0 (2027-01-01)

Primera versión, para Bandits Vehicles 1.0.0 y el juego 42.23. Probada solo fuera del juego, con 1, 2, 3 y 4 jugadores.

### Pantalla dividida

- Cada jugador tiene su propia ruta. Antes los puntos de todos iban a una sola lista y los autos seguían una mezcla.
- Dos jugadores quietos ya no parecen ir manejando a toda velocidad.
- El borde del mapa se mide en el mapa de quien está al lado del auto. Antes siempre en el del jugador 1: cerca del segundo, los autos desaparecían.
- Un auto que salió del mapa puede volver cerca de cualquier jugador.
- Cuadrilla y tirador no cambian de blanco a cada rato cuando hay dos jugadores casi a la misma distancia.
- Si muere el jugador 1, los autos siguen con el vivo más cercano.
- Cada jugador tiene su espera entre ataques; si están juntos, la comparten. Una partida empezada conserva la del jugador 1.
- Los disparos de Bandits se dibujan en la parte de cada jugador que esté cerca, con su cámara y su zoom.
- Un ataque pedido por otro mod le toca al jugador más cercano al lugar.

### Mando

- El menú de pruebas (modo debug) pone el auto adelante y al aire libre, no encima del jugador, y no se arma cada vez que el juego busca qué botón mostrar.

### Otros

- El registro detallado viene apagado y se pide en las opciones del mod.
- Opciones de la partida y menú de pruebas en español.
