import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuuu/widgets/customProfil.dart';

void main() {
  group('Tests du widget CustomProfil', () {

    testWidgets('Doit afficher correctement le titre', (WidgetTester tester) async {
      // 1. Définir les données de test
      const testTitle = "Jean Dupont";
      //const testUrl = "https://images.unsplash.com/photo-1590080875515-8a3a8dc5735e?w=100&q=80";

      // 2. Charger le widget (encapsulé dans un MaterialApp pour les thèmes et directions)
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomProfil(
              title: testTitle,
            ),
          ),
        ),
      );

      // 3. Vérifier que les textes sont présents
      expect(find.text(testTitle), findsOneWidget);
    });

    testWidgets('Doit avoir une forme circulaire quand isCircle est true', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: CustomProfil(
            title: "Titre",
            isCircle: true,
          ),
        ),
      );

      // Chercher le Container qui contient l'image
      final containerFinder = find.byType(Container);
      final Container container = tester.widget(containerFinder);

      // Vérifier le BorderRadius (20 pour un cercle dans notre code précédent)
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(20));
    });

    testWidgets('Doit avoir une forme carrée (arrondie) quand isCircle est false', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: CustomProfil(
            title: "Produit",
            isCircle: false,
          ),
        ),
      );

      final containerFinder = find.byType(Container);
      final Container container = tester.widget(containerFinder);

      final decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(8));
    });
  });
}