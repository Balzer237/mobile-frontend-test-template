import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:uuuu/widgets/customProfil.dart';

void main() {
  group('Tests du widget CustomProfil', () {

    testWidgets('Doit afficher correctement le titre', (WidgetTester tester) async {
      const testTitle = "Jean Dupont";

      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: CustomProfil(
                title: testTitle,
              ),
            ),
          ),
        );

        expect(find.text(testTitle), findsOneWidget);
      });
    });

    testWidgets('Doit avoir une forme circulaire quand isCircle est true', (WidgetTester tester) async {
      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: CustomProfil(
                title: "Titre",
                isCircle: true,
              ),
            ),
          ),
        );

        final containerFinder = find.descendant(
          of: find.byType(CustomProfil),
          matching: find.byType(Container),
        );

        final Container container = tester.widget(containerFinder.first);
        final decoration = container.decoration as BoxDecoration;

        expect(decoration.borderRadius, BorderRadius.circular(20));
      });
    });

    testWidgets('Doit avoir une forme carrée (arrondie) quand isCircle est false', (WidgetTester tester) async {
      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: CustomProfil(
                title: "Produit",
                isCircle: false,
              ),
            ),
          ),
        );

        final containerFinder = find.descendant(
          of: find.byType(CustomProfil),
          matching: find.byType(Container),
        );

        final Container container = tester.widget(containerFinder.first);
        final decoration = container.decoration as BoxDecoration;

        expect(decoration.borderRadius, BorderRadius.circular(8));
      });
    });
  });
}
