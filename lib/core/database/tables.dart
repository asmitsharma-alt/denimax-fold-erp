import 'package:drift/drift.dart';

// Customers Table
class Customers extends Table {
  TextColumn get id => text()();
  TextColumn get customerCode => text().unique()();
  TextColumn get customerName => text()();
  TextColumn get companyName => text().nullable()();
  TextColumn get mobileNumber => text()();
  TextColumn get address => text().nullable()();
  TextColumn get gstNumber => text().nullable()();
  RealColumn get openingBalance => real().withDefault(const Constant(0.0))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// Washing Orders Table
class WashingOrders extends Table {
  TextColumn get id => text()();
  TextColumn get orderNumber => text().unique()();
  TextColumn get customerId => text().references(Customers, #id)();
  IntColumn get orderDate => integer()();
  TextColumn get garmentType => text()();
  IntColumn get totalPieces => integer()();
  // Status: Received, AwaitingAllocation, InProcess, Completed, Dispatched
  TextColumn get status => text()();
  TextColumn get specialInstructions => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// Order Lots Table (Tracking physical batch lots like Lot 503, 555)
class OrderLots extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().references(WashingOrders, #id)();
  TextColumn get lotNumber => text()(); // e.g., '503', '555'
  IntColumn get lotPieces => integer()();
  TextColumn get preWashStatus => text()(); // e.g., 'Stitching & Kaaj-Baatek Done'
  TextColumn get remarks => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Washing Processes Catalog
@DataClassName('WashingProcess')
class WashingProcesses extends Table {
  TextColumn get id => text()();
  TextColumn get processCode => text().unique()(); // DX, DX2, ICE, SEMI, MONKEY, WH, TAG, TOWELL
  TextColumn get processName => text()();
  RealColumn get defaultRate => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// Washing Order Process Allocation (Child of Lot)
class WashingOrderItems extends Table {
  TextColumn get id => text()();
  TextColumn get lotId => text().references(OrderLots, #id)();
  TextColumn get processCode => text()();
  IntColumn get quantity => integer()();
  RealColumn get rateApplied => real()();
  RealColumn get totalAmount => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// Order Dispatches Table (Supporting partial dispatch & delivery signatures)
@DataClassName('OrderDispatch')
class OrderDispatches extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().references(WashingOrders, #id)();
  TextColumn get lotId => text().references(OrderLots, #id)();
  IntColumn get dispatchDate => integer()();
  TextColumn get receivingFirm => text()();
  TextColumn get challanNumber => text()();
  IntColumn get quantity => integer()();
  TextColumn get gatePassSignature => text().nullable()(); // Base64 or SVG path
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Invoices Table
class Invoices extends Table {
  TextColumn get id => text()();
  TextColumn get invoiceNumber => text().unique()();
  TextColumn get customerId => text().references(Customers, #id)();
  TextColumn get orderId => text().references(WashingOrders, #id)();
  IntColumn get invoiceDate => integer()();
  RealColumn get subtotal => real()();
  RealColumn get discountAmount => real().withDefault(const Constant(0.0))();
  RealColumn get taxAmount => real().withDefault(const Constant(0.0))();
  RealColumn get finalTotal => real()();
  TextColumn get challanNumber => text().nullable()();
  // Status: Unpaid, PartiallyPaid, Paid, Cancelled
  TextColumn get status => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// Customer Khata Transactions
class CustomerTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get customerId => text().references(Customers, #id)();
  IntColumn get transactionDate => integer()();
  // Debit (Invoice), Credit (Payment), Adjustment
  TextColumn get transactionType => text()();
  TextColumn get referenceId => text().nullable()(); // invoice_id or payment_slip_id
  RealColumn get debitAmount => real().withDefault(const Constant(0.0))();
  RealColumn get creditAmount => real().withDefault(const Constant(0.0))();
  RealColumn get balanceAfter => real()();
  // Payment Mode: Cash, UPI, Cheque, BankTransfer
  TextColumn get paymentMode => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Vendors Table
class Vendors extends Table {
  TextColumn get id => text()();
  TextColumn get vendorName => text()();
  TextColumn get mobileNumber => text()();
  TextColumn get gstNumber => text().nullable()();
  RealColumn get openingBalance => real().withDefault(const Constant(0.0))();

  @override
  Set<Column> get primaryKey => {id};
}

// Vendor Khata Transactions
class VendorTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get vendorId => text().references(Vendors, #id)();
  IntColumn get transactionDate => integer()();
  // Purchase (Bill), Payment, Adjustment
  TextColumn get transactionType => text()();
  TextColumn get referenceId => text().nullable()();
  RealColumn get debitAmount => real().withDefault(const Constant(0.0))(); // Paid to vendor
  RealColumn get creditAmount => real().withDefault(const Constant(0.0))(); // Bill from vendor
  RealColumn get balanceAfter => real()();
  TextColumn get paymentMode => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Raw Materials Inventory Master
class RawMaterials extends Table {
  TextColumn get id => text()();
  TextColumn get materialCode => text().unique()();
  TextColumn get materialName => text()();
  TextColumn get unitOfMeasure => text()(); // Litre, Kg, Gram, Bag
  RealColumn get currentStock => real().withDefault(const Constant(0.0))();
  RealColumn get reorderLevel => real().withDefault(const Constant(10.0))();

  @override
  Set<Column> get primaryKey => {id};
}

// Raw Material Purchases
class MaterialPurchases extends Table {
  TextColumn get id => text()();
  TextColumn get purchaseNumber => text().unique()();
  TextColumn get vendorId => text().references(Vendors, #id)();
  IntColumn get purchaseDate => integer()();
  RealColumn get totalAmount => real()();
  RealColumn get paidAmount => real()();
  RealColumn get balanceDue => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// Material Purchase Line Items
class MaterialPurchaseItems extends Table {
  TextColumn get id => text()();
  TextColumn get purchaseId => text().references(MaterialPurchases, #id)();
  TextColumn get materialId => text().references(RawMaterials, #id)();
  RealColumn get quantity => real()();
  RealColumn get purchaseRate => real()();
  RealColumn get totalCost => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// Inventory Consumption Log (Matched to washed lots)
class InventoryConsumption extends Table {
  TextColumn get id => text()();
  IntColumn get consumptionDate => integer()();
  TextColumn get materialId => text().references(RawMaterials, #id)();
  TextColumn get lotId => text().nullable().references(OrderLots, #id)();
  RealColumn get quantityUsed => real()();
  RealColumn get calculatedCost => real()();

  @override
  Set<Column> get primaryKey => {id};
}

// Staff Registry
@DataClassName('StaffMember')
class Staff extends Table {
  TextColumn get id => text()();
  TextColumn get staffCode => text().unique()();
  TextColumn get fullName => text()();
  TextColumn get mobileNumber => text()();
  TextColumn get designation => text()(); // Washing Master, Hydro Operator, Dryer Operator, Pressman
  TextColumn get salaryType => text()(); // Monthly, Daily, PieceRate
  RealColumn get baseSalaryRate => real()();
  IntColumn get joiningDate => integer().nullable()();
  IntColumn get isActive => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

// Staff Attendance Records
@DataClassName('StaffAttendanceRecord')
class StaffAttendance extends Table {
  TextColumn get id => text()();
  TextColumn get staffId => text().references(Staff, #id)();
  IntColumn get attendanceDate => integer()();
  // Status: Present, Absent, HalfDay, PaidLeave, UnpaidLeave, WeeklyOff
  TextColumn get status => text()();
  IntColumn get unitsCompleted => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

// Salary Settlement Ledger
class SalaryRecords extends Table {
  TextColumn get id => text()();
  TextColumn get staffId => text().references(Staff, #id)();
  TextColumn get monthYear => text()(); // '09-2026'
  RealColumn get calculatedGross => real()();
  RealColumn get deductions => real()();
  RealColumn get netPayable => real()();
  RealColumn get paidAmount => real().withDefault(const Constant(0.0))();
  RealColumn get balanceDue => real()();
  IntColumn get isApproved => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

// Miscellaneous Expenses Table
class MiscellaneousExpenses extends Table {
  TextColumn get id => text()();
  IntColumn get expenseDate => integer()();
  // Category: Electricity, Fuel, Maintenance, Rent, Transport
  TextColumn get category => text()();
  RealColumn get amount => real()();
  RealColumn get paidAmount => real()();
  TextColumn get paymentMode => text()();
  TextColumn get payeeName => text().nullable()();
  BlobColumn get receiptImageBlob => blob().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
