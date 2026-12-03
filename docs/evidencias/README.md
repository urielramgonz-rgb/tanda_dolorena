# Evidencias TDD — Tanda Doloreña

Las imágenes son capturas reales de la terminal integrada de PowerShell en VS Code. Para las ejecuciones de prueba se escribió únicamente `flutter test`; las capturas están recortadas al área con salida para reducir el espacio vacío.

## Rondas

| Ronda | Rojo | Verde / refactor |
| --- | --- | --- |
| 1 — Registrar aporte | [rojo](ronda-01/rojo.png) | [verde](ronda-01/verde.png) |
| 2 — Evitar aporte duplicado | [rojo](ronda-02/rojo.png) | [verde](ronda-02/verde.png) |
| 3 — Validar participante | [rojo](ronda-03/rojo.png) | [verde](ronda-03/verde.png) |
| 4 — Comprobar aportaciones para cerrar | [rojo](ronda-04/rojo.png) | [verde](ronda-04/verde.png) |
| 5 — Entregar el turno y avanzar | [rojo](ronda-05/rojo.png) | [verde](ronda-05/verde.png) |
| 6 — Rechazar cierre incompleto | La regla ya pasó desde la ronda 5; el manual indica no fabricar un rojo. | [verde](ronda-06/verde.png) |
| 7 — Detectar fin de tanda | [rojo](ronda-07/rojo.png) | [verde](ronda-07/verde.png) |
| 8 — Refactor | No agrega un fallo artificial. | [pruebas verdes tras refactor](ronda-08/refactor.png) |
| 9 — Pantalla y presentación | [rojo](ronda-09/rojo.png) | [pruebas de widgets verdes](ronda-09/verde.png) |

## Integración

[Simulación completa de las tres rondas](integracion/verde.png): verifica el orden de beneficiarias y el fin de la tanda.

## Comprobación manual

[Pantalla final de la aplicación](presentacion-final.png): muestra la tanda completada y a los cuatro vecinos con su turno recibido.

La suite contiene diez pruebas de lógica, incluida la simulación integrada, y dos pruebas de widgets. Consulta `presentacion-manual.txt` para el estado de la comprobación manual solicitada por la guía.

La repetición actual de `flutter test` terminó con las 12 pruebas aprobadas; su salida real está en [verificacion-actual.txt](verificacion-actual.txt). Este archivo de texto no sustituye una captura PNG de la terminal integrada.
