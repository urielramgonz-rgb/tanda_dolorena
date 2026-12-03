import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tanda_dolorena/presentation/tanda_screen.dart';

void main() {
  testWidgets('muestra ronda, turnos y aportaciones', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TandaScreen()));

    expect(find.text('Tanda Doloreña'), findsOneWidget);
    expect(find.text('Ronda actual: 1 de 4'), findsOneWidget);
    expect(find.text('0 de 4 vecinos ya aportaron'), findsOneWidget);
    expect(find.text('Ana'), findsOneWidget);
    expect(find.text('Turno actual'), findsOneWidget);
    expect(find.byKey(const ValueKey('cerrar-ronda')), findsOneWidget);
  });

  testWidgets('entrega cada turno en orden y termina la tanda', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: TandaScreen()));
    const participantes = ['p1', 'p2', 'p3', 'p4'];
    const beneficiarios = ['Ana', 'Beto', 'Carla', 'Diego'];

    for (var ronda = 0; ronda < participantes.length; ronda++) {
      for (final id in participantes) {
        await tester.tap(find.byKey(ValueKey('aportar-$id')));
        await tester.pump();
      }

      await tester.tap(find.byKey(const ValueKey('cerrar-ronda')));
      await tester.pumpAndSettle();
      expect(
        find.text('Le tocó a ${beneficiarios[ronda]} esta ronda.'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('cerrar-dialogo')));
      await tester.pumpAndSettle();
    }

    expect(find.text('Tanda completada'), findsOneWidget);
    expect(find.byKey(const ValueKey('cerrar-ronda')), findsNothing);
  });
}
