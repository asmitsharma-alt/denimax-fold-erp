import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

final miscellaneousExpensesStreamProvider = StreamProvider<List<MiscellaneousExpense>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.miscellaneousExpenses)
        ..orderBy([(t) => OrderingTerm(expression: t.expenseDate, mode: OrderingMode.desc)]))
      .watch();
});

class ExpenseNotifier {
  final Ref ref;
  ExpenseNotifier(this.ref);
  ExpenseNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  Future<String> recordExpense({
    required DateTime date,
    required String category,
    required double amount,
    required double paidAmount,
    required String paymentMode,
    String? payeeName,
    Uint8List? receiptImageBlob,
    String? notes,
  }) async {
    final id = const Uuid().v4();

    await db.into(db.miscellaneousExpenses).insert(
      MiscellaneousExpensesCompanion.insert(
        id: id,
        expenseDate: date.millisecondsSinceEpoch,
        category: category,
        amount: amount,
        paidAmount: paidAmount,
        paymentMode: paymentMode,
        payeeName: Value(payeeName),
        receiptImageBlob: Value(receiptImageBlob),
        notes: Value(notes),
      ),
    );

    return id;
  }
}

final expenseNotifierProvider = Provider<ExpenseNotifier>((ref) {
  return ExpenseNotifier(ref);
});
