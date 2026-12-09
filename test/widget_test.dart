import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:granada_futbol/data/campos.dart';
import 'package:granada_futbol/main.dart';

void main() {
  test('El catálogo tiene las instalaciones de cada modalidad', () {
    expect(obtenerCampos('Fútbol Volta').length, 2);
    expect(obtenerCampos('Fútbol 7').length, 7);
    expect(obtenerCampos('Fútbol 11').length, 6);
    expect(obtenerCampos('Pista').length, 4);
    expect(obtenerCampos('Pabellón').length, 5);
    expect(obtenerCampos('Otra'), isEmpty);
  });

  testWidgets('Navega de Inicio a Campos', (tester) async {
    // Tamaño de un móvil típico (360x780 dp)
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const GranadaFutbol());
    expect(find.text('FÚTBOL'), findsOneWidget);

    await tester.tap(find.text('Campos'));
    await tester.pumpAndSettle();
    expect(find.text('¿A qué quieres jugar hoy?'), findsOneWidget);
  });
}
