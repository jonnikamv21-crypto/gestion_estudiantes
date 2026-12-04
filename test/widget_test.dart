
import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_estudiantes/main.dart';

void main() {
  testWidgets(
    'La aplicación muestra la pantalla principal de estudiantes',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.pumpAndSettle();

      expect(
        find.text('Gestión de Estudiantes'),
        findsOneWidget,
      );

      expect(
        find.text('Buscar por nombre o código'),
        findsOneWidget,
      );

      expect(
        find.text('Registrar'),
        findsOneWidget,
      );
    },
  );
}
