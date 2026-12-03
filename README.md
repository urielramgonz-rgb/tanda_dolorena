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

Las capturas reales de cada ronda se muestran a continuación. El [índice de evidencias](docs/evidencias/README.md) incluye las notas de ejecución y explica por qué algunas rondas no tienen captura roja.

### Ronda 1 · Registrar aporte

![Ronda 1, rojo: prueba de aporte pendiente](docs/evidencias/ronda-01/rojo.png)

![Ronda 1, verde: prueba de aporte aprobada](docs/evidencias/ronda-01/verde.png)

### Ronda 2 · Evitar aporte duplicado

![Ronda 2, rojo: prueba de aporte duplicado pendiente](docs/evidencias/ronda-02/rojo.png)

![Ronda 2, verde: prueba de aporte duplicado aprobada](docs/evidencias/ronda-02/verde.png)

### Ronda 3 · Validar participante

![Ronda 3, rojo: validación pendiente](docs/evidencias/ronda-03/rojo.png)

![Ronda 3, verde: validación aprobada](docs/evidencias/ronda-03/verde.png)

### Ronda 4 · Comprobar aportaciones para cerrar

![Ronda 4, rojo: prueba para cerrar la ronda pendiente](docs/evidencias/ronda-04/rojo.png)

![Ronda 4, verde: prueba para cerrar la ronda aprobada](docs/evidencias/ronda-04/verde.png)

### Ronda 5 · Entregar el turno y avanzar

![Ronda 5, rojo: entrega de turno pendiente](docs/evidencias/ronda-05/rojo.png)

![Ronda 5, verde: entrega de turno aprobada](docs/evidencias/ronda-05/verde.png)

### Ronda 6 · Rechazar cierre incompleto

La regla ya pasaba desde la ronda 5; no se provocó un fallo artificial.

![Ronda 6, pruebas verdes](docs/evidencias/ronda-06/verde.png)

### Ronda 7 · Detectar fin de tanda

![Ronda 7, rojo: detección del fin de tanda pendiente](docs/evidencias/ronda-07/rojo.png)

![Ronda 7, verde: detección del fin de tanda aprobada](docs/evidencias/ronda-07/verde.png)

### Ronda 8 · Refactor

No se agregó un fallo artificial. La captura muestra las pruebas después del refactor.

![Ronda 8, pruebas después del refactor](docs/evidencias/ronda-08/refactor.png)

### Ronda 9 · Pantalla y presentación

![Ronda 9, rojo: pruebas de presentación pendientes](docs/evidencias/ronda-09/rojo.png)

![Ronda 9, verde: pruebas de widgets aprobadas](docs/evidencias/ronda-09/verde.png)

### Integración

Simulación completa de las tres rondas:

![Prueba de integración verde](docs/evidencias/integracion/verde.png)

### Comprobación manual de la aplicación

La tanda termina después de entregar los cuatro turnos:

![Pantalla final: tanda completada y cuatro turnos recibidos](docs/evidencias/presentacion-final.png)
