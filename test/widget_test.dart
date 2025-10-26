import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Importa tu archivo main.dart (asegúrate que el nombre 'mi_app' coincida con tu proyecto)
import 'package:mi_app/main.dart'; 

void main() {
  // Este es el grupo de pruebas para tu app
  testWidgets('Prueba del formulario: Agregar un item a la lista', (WidgetTester tester) async {
    
    // 1. Renderiza la aplicación (MyApp)
    await tester.pumpWidget(const MyApp());

    // 2. Verifica que el título es correcto y la lista está vacía
    expect(find.text('Registro de Items'), findsOneWidget);
    expect(find.text('Mi Item Nuevo'), findsNothing); // Verifica que el item aún no existe

    // 3. Simula escribir en el campo "Nombre"
    await tester.enterText(find.widgetWithText(TextField, 'Nombre'), 'Mi Item Nuevo');

    // 4. Simula escribir en el campo "Descripción"
    await tester.enterText(find.widgetWithText(TextField, 'Descripción'), 'Descripción de prueba');

    // 5. Simula tocar el botón "Guardar"
    await tester.tap(find.text('Guardar'));

    // 6. Espera a que la interfaz se actualice (a que termine el setState)
    await tester.pump();

    // 7. VERIFICACIÓN FINAL:
    // Comprueba que el nuevo item ahora SÍ aparece en la lista
    expect(find.text('Mi Item Nuevo'), findsOneWidget);
    expect(find.text('Descripción de prueba'), findsOneWidget);

    // (Opcional) Verifica que los campos de texto se limpiaron
    expect(find.text('Mi Item Nuevo'), findsNWidgets(1)); // Lo encuentra en la lista, pero no en el TextField
  });
}