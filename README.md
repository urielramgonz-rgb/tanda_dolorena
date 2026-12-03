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

Consulta [docs/evidencias/README.md](docs/evidencias/README.md) para ver las capturas reales de terminal organizadas por ronda.
