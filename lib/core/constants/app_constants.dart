class AppConstants {
  static const String appName = 'DENIMAX Fold ERP';
  static const String appVersion = '1.0.0';
  static const String companyTagline = 'Industrial Textile Washing & Garment Processing ERP';

  // Garment Types
  static const List<String> garmentTypes = [
    'Jeans',
    'Shirts',
    'Jackets',
    'Shorts',
    'Trousers',
    'Other',
  ];

  // Pre-Wash Stage Checklist
  static const String defaultPreWashStatus = 'Stitching & Kaaj-Baatek Done';
  static const List<String> preWashStatusOptions = [
    'Stitching & Kaaj-Baatek Done',
    'Stitching Done (Kaaj-Baatek Pending)',
    'Raw Cut Pieces Only',
    'Custom Inspection Verified',
  ];

  // Order Statuses
  static const String statusReceived = 'Received';
  static const String statusAwaitingAllocation = 'AwaitingAllocation';
  static const String statusInProcess = 'InProcess';
  static const String statusCompleted = 'Completed';
  static const String statusDispatched = 'Dispatched';

  // Units of Measure for Raw Materials
  static const List<String> unitsOfMeasure = [
    'Litre',
    'Kg',
    'Gram',
    'Bag',
  ];

  // Staff Designations
  static const List<String> staffDesignations = [
    'Washing Master',
    'Hydro Operator',
    'Dryer Operator',
    'Pressman',
    'Chemical Supervisor',
    'Quality Inspector',
    'Helper / Loader',
  ];

  // Staff Salary Types
  static const String salaryTypeMonthly = 'Monthly';
  static const String salaryTypeDaily = 'Daily';
  static const String salaryTypePieceRate = 'PieceRate';

  // Attendance Statuses
  static const String attendancePresent = 'Present'; // 1.0
  static const String attendanceHalfDay = 'HalfDay'; // 0.5
  static const String attendanceAbsent = 'Absent'; // 0.0
  static const String attendancePaidLeave = 'PaidLeave'; // 1.0
  static const String attendanceUnpaidLeave = 'UnpaidLeave'; // 0.0
  static const String attendanceWeeklyOff = 'WeeklyOff'; // 1.0

  // Miscellaneous Expense Categories
  static const List<String> expenseCategories = [
    'Electricity / EB',
    'Boiler Wood & Fuel',
    'Machine Maintenance',
    'Factory Rent & Taxes',
    'Transport & Logistics',
    'Staff Welfare / Fooding',
    'Water Supply / Borewell',
    'Other Overhead',
  ];

  // Payment Modes
  static const List<String> paymentModes = [
    'Cash',
    'UPI',
    'Cheque',
    'BankTransfer',
  ];
}
