# Tanda Doloreña

Aplicación Flutter para llevar el control de una tanda vecinal. Registra una aportación por persona en cada ronda, solo permite cerrar la ronda cuando todas las personas aportaron y entrega los turnos según el orden acordado.

## Ejecutar

```powershell
flutter pub get
flutter test
flutter run
```

Para probarla en Chrome: `flutter run -d chrome`.

La aplicación de ejemplo inicia con cuatro participantes: Ana, Beto, Carla y Diego. Cada persona aporta una vez; al cerrar la ronda se muestra quién recibe el turno. Al finalizar los cuatro turnos, la pantalla indica que la tanda terminó.

## Organización

- `lib/modelos/`: participantes, tanda y resultado del cierre.
- `lib/logica/`: reglas de aportación, cierre de ronda y resultados explícitos.
- `lib/presentation/`: pantalla con progreso, turnos y entrega animada.
- `test/`: pruebas acumulativas de dominio e interfaz.
- `docs/evidencias/`: capturas de las rondas, el refactor y la integración.

## Pruebas

`flutter test` ejecuta 12 pruebas: 10 de dominio y 2 de widgets. Las pruebas de dominio cubren las rondas 1 a 7 y la simulación integrada. En la ronda 4, un mismo caso comprueba que `puedeCerrarRonda` sea falso con aportaciones incompletas y verdadero cuando todas las personas aportaron.

La ronda 6 pasa desde su primera ejecución porque la validación se implementa en la ronda 5; el manual indica que no se introduzca un rojo artificial. Las pruebas de presentación pasan en su primera ejecución porque la pantalla ya implementaba esos comportamientos.

## Evidencias TDD

Las capturas reales de cada ronda se muestran aquí. El [índice de evidencias](docs/evidencias/README.md) incluye las notas de ejecución y explica por qué algunas rondas no tienen captura roja.

| Ronda | Rojo | Verde / refactor |
| --- | --- | --- |
| 1 — Registrar aporte | <img src="docs/evidencias/ronda-01/rojo.png" width="360" alt="Ronda 1: prueba roja"> | <img src="docs/evidencias/ronda-01/verde.png" width="360" alt="Ronda 1: prueba verde"> |
| 2 — Evitar aporte duplicado | <img src="docs/evidencias/ronda-02/rojo.png" width="360" alt="Ronda 2: prueba roja"> | <img src="docs/evidencias/ronda-02/verde.png" width="360" alt="Ronda 2: prueba verde"> |
| 3 — Validar participante | <img src="docs/evidencias/ronda-03/rojo.png" width="360" alt="Ronda 3: prueba roja"> | <img src="docs/evidencias/ronda-03/verde.png" width="360" alt="Ronda 3: prueba verde"> |
| 4 — Comprobar aportaciones para cerrar | <img src="docs/evidencias/ronda-04/rojo.png" width="360" alt="Ronda 4: prueba roja"> | <img src="docs/evidencias/ronda-04/verde.png" width="360" alt="Ronda 4: prueba verde"> |
| 5 — Entregar el turno y avanzar | <img src="docs/evidencias/ronda-05/rojo.png" width="360" alt="Ronda 5: prueba roja"> | <img src="docs/evidencias/ronda-05/verde.png" width="360" alt="Ronda 5: prueba verde"> |
| 6 — Rechazar cierre incompleto | La regla ya pasaba desde la ronda 5; no se provocó un fallo artificial. | <img src="docs/evidencias/ronda-06/verde.png" width="360" alt="Ronda 6: pruebas verdes"> |
| 7 — Detectar fin de tanda | <img src="docs/evidencias/ronda-07/rojo.png" width="360" alt="Ronda 7: prueba roja"> | <img src="docs/evidencias/ronda-07/verde.png" width="360" alt="Ronda 7: prueba verde"> |
| 8 — Refactor | No se agregó un fallo artificial. | <img src="docs/evidencias/ronda-08/refactor.png" width="360" alt="Ronda 8: pruebas después del refactor"> |
| 9 — Pantalla y presentación | <img src="docs/evidencias/ronda-09/rojo.png" width="360" alt="Ronda 9: prueba roja"> | <img src="docs/evidencias/ronda-09/verde.png" width="360" alt="Ronda 9: pruebas de widgets verdes"> |

### Integración

Simulación completa de las tres rondas:

<img src="docs/evidencias/integracion/verde.png" width="600" alt="Prueba de integración verde">

### Comprobación manual de la aplicación

La tanda termina después de entregar los cuatro turnos:

<img src="docs/evidencias/presentacion-final.png" width="700" alt="Pantalla final: tanda completada y cuatro turnos recibidos">

