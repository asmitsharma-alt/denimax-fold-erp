import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:denimax_fold_erp/core/database/app_database.dart';
import 'package:denimax_fold_erp/core/database/database_provider.dart';
import 'package:denimax_fold_erp/main.dart';
import 'package:drift/native.dart';

void main() {
  testWidgets('DenimaxFoldErpApp boots into production and lot engine view', (WidgetTester tester) async {
    final testDb = AppDatabase(NativeDatabase.memory());
    await testDb.seedDefaultData();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(testDb),
        ],
        child: const DenimaxFoldErpApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Production & Lot Allocation Engine'), findsOneWidget);
    expect(find.text('Intake Lot / Order'), findsOneWidget);

    await testDb.close();
  });
}
