import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../providers/payroll_providers.dart';

class PayrollView extends ConsumerStatefulWidget {
  const PayrollView({super.key});

  @override
  ConsumerState<PayrollView> createState() => _PayrollViewState();
}

class _PayrollViewState extends ConsumerState<PayrollView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTime _selectedDate = DateTime.now();
  String _selectedMonthYear = DateFormat('MM-yyyy').format(DateTime.now());

  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  int _tabIndex = 0;

  Widget _buildSegmentButton(int index, String label, IconData icon) {
    final isSelected = _tabIndex == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _tabIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.surfaceLight : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isSelected ? Border.all(color: AppColors.border, width: 0.5) : null,
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: isSelected ? AppColors.pillarStaff : AppColors.textSecondary,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    letterSpacing: -0.2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border, width: 0.5),
            ),
            child: Row(
              children: [
                _buildSegmentButton(0, 'Attendance', Icons.how_to_reg_rounded),
                _buildSegmentButton(1, 'Directory', Icons.people_alt_rounded),
                _buildSegmentButton(2, 'Settlement', Icons.request_quote_rounded),
              ],
            ),
          ),
          Expanded(
            child: _tabIndex == 0
                ? _buildAttendanceGridTab()
                : _tabIndex == 1
                    ? _buildStaffDirectoryTab()
                    : _buildSalarySettlementTab(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.pillarStaff,
        onPressed: () => _showAddStaffModal(context),
        icon: const Icon(Icons.person_add_alt_1_rounded, color: Colors.white),
        label: const Text('Add Factory Staff', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildAttendanceGridTab() {
    final staffAsync = ref.watch(staffStreamProvider);
    final attendanceAsync = ref.watch(attendanceForDateProvider(_selectedDate));

    return Column(
      children: [
        // Date Selector Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          color: AppColors.surfaceLight.withOpacity(0.3),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isCompact = constraints.maxWidth < 450;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => setState(() => _selectedDate = _selectedDate.subtract(const Duration(days: 1))),
                      ),
                      Text(
                        dateFormat.format(_selectedDate),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => setState(() => _selectedDate = _selectedDate.add(const Duration(days: 1))),
                      ),
                    ],
                  ),
                  if (isCompact)
                    IconButton(
                      icon: Icon(Icons.calendar_month_rounded, color: AppColors.pillarStaff),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: DateTime(2025),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) setState(() => _selectedDate = picked);
                      },
                      tooltip: 'Jump to Date',
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: DateTime(2025),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) setState(() => _selectedDate = picked);
                      },
                      icon: const Icon(Icons.calendar_month_rounded, size: 16),
                      label: const Text('Jump to Date'),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.surfaceLight),
                    ),
                ],
              );
            },
          ),
        ),

        // Attendance Table
        Expanded(
          child: staffAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (staffList) {
              if (staffList.isEmpty) {
                return Center(child: Text('No staff members registered', style: TextStyle(color: AppColors.textMuted)));
              }

              // Filter staff list: DO NOT SHOW staff before their joining date!
              final selectedDayStart = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);
              final visibleStaff = staffList.where((s) {
                if (s.joiningDate == null) return true;
                final joinDt = DateTime.fromMillisecondsSinceEpoch(s.joiningDate!);
                final joinDayStart = DateTime(joinDt.year, joinDt.month, joinDt.day);
                return !joinDayStart.isAfter(selectedDayStart);
              }).toList();

              if (visibleStaff.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_off_outlined, size: 48, color: AppColors.textMuted),
                        const SizedBox(height: 12),
                        Text(
                          'No staff members active on ${dateFormat.format(_selectedDate)}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Registered factory staff members joined after this date.',
                          style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              final attendanceMap = {
                for (var a in (attendanceAsync.value ?? [])) a.staffId: a,
              };

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: visibleStaff.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final s = visibleStaff[index];
                  final record = attendanceMap[s.id];
                  // DO NOT default to 'Present'! Null means all unchecked!
                  final currentStatus = record?.status;

                  return Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: AppColors.border.withOpacity(0.6)),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => _showStaffAttendanceCalendarModal(context, s),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Profile row with status badge
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppColors.pillarStaff,
                                  radius: 20,
                                  child: Text(
                                    s.fullName[0].toUpperCase(),
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              s.fullName,
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                            decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(4)),
                                            child: Text(s.staffCode, style: const TextStyle(fontSize: 9.5, fontFamily: 'monospace')),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${s.designation} • ${s.salaryType}${s.joiningDate != null ? " • Joined ${DateFormat("dd MMM yy").format(DateTime.fromMillisecondsSinceEpoch(s.joiningDate!))}" : ""}',
                                        style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: _getStatusBadgeColor(currentStatus).withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: _getStatusBadgeColor(currentStatus).withOpacity(0.4)),
                                  ),
                                  child: Text(
                                    currentStatus ?? 'Unmarked',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: _getStatusBadgeColor(currentStatus),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textMuted),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Divider(height: 1, color: AppColors.border),
                            const SizedBox(height: 10),

                            // Single-select radio attendance choices
                            Row(
                              children: [
                                _buildAttendanceOption(
                                  label: 'Present',
                                  color: AppColors.success,
                                  isSelected: currentStatus == 'Present',
                                  onTap: () {
                                    if (currentStatus == 'Present') {
                                      ref.read(payrollNotifierProvider).clearAttendance(staffId: s.id, date: _selectedDate);
                                    } else {
                                      ref.read(payrollNotifierProvider).markAttendance(staffId: s.id, date: _selectedDate, status: 'Present');
                                    }
                                  },
                                ),
                                const SizedBox(width: 6),
                                _buildAttendanceOption(
                                  label: 'Half Day',
                                  color: AppColors.warning,
                                  isSelected: currentStatus == 'HalfDay',
                                  onTap: () {
                                    if (currentStatus == 'HalfDay') {
                                      ref.read(payrollNotifierProvider).clearAttendance(staffId: s.id, date: _selectedDate);
                                    } else {
                                      ref.read(payrollNotifierProvider).markAttendance(staffId: s.id, date: _selectedDate, status: 'HalfDay');
                                    }
                                  },
                                ),
                                const SizedBox(width: 6),
                                _buildAttendanceOption(
                                  label: 'Absent',
                                  color: AppColors.error,
                                  isSelected: currentStatus == 'Absent',
                                  onTap: () {
                                    if (currentStatus == 'Absent') {
                                      ref.read(payrollNotifierProvider).clearAttendance(staffId: s.id, date: _selectedDate);
                                    } else {
                                      ref.read(payrollNotifierProvider).markAttendance(staffId: s.id, date: _selectedDate, status: 'Absent');
                                    }
                                  },
                                ),
                                const SizedBox(width: 6),
                                _buildAttendanceOption(
                                  label: 'Leave',
                                  color: AppColors.accent,
                                  isSelected: currentStatus == 'PaidLeave',
                                  onTap: () {
                                    if (currentStatus == 'PaidLeave') {
                                      ref.read(payrollNotifierProvider).clearAttendance(staffId: s.id, date: _selectedDate);
                                    } else {
                                      ref.read(payrollNotifierProvider).markAttendance(staffId: s.id, date: _selectedDate, status: 'PaidLeave');
                                    }
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStaffDirectoryTab() {
    final staffAsync = ref.watch(staffStreamProvider);

    return staffAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (staffList) {
        if (staffList.isEmpty) {
          return Center(child: Text('No staff members registered', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: staffList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final s = staffList[index];

            return Card(
              child: ListTile(
                onTap: () => _showStaffAttendanceCalendarModal(context, s),
                leading: CircleAvatar(
                  backgroundColor: AppColors.pillarStaff,
                  child: Text(s.fullName[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                title: Row(
                  children: [
                    Text(s.fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(4)),
                      child: Text(s.staffCode, style: const TextStyle(fontSize: 10, fontFamily: 'monospace')),
                    ),
                  ],
                ),
                subtitle: Text(
                  '${s.designation} • Mob: ${s.mobileNumber}\nJoined: ${s.joiningDate != null ? dateFormat.format(DateTime.fromMillisecondsSinceEpoch(s.joiningDate!)) : "N/A"}',
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(currencyFormat.format(s.baseSalaryRate), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(
                      s.salaryType == 'Monthly' ? '/ month' : s.salaryType == 'Daily' ? '/ day' : '/ garment piece',
                      style: TextStyle(fontSize: 10, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSalarySettlementTab() {
    final recordsAsync = ref.watch(salaryRecordsStreamProvider(_selectedMonthYear));
    final staffAsync = ref.watch(staffStreamProvider);

    return Column(
      children: [
        // Month Selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          color: AppColors.surfaceLight.withOpacity(0.3),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Settlement Month: $_selectedMonthYear', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              ElevatedButton.icon(
                onPressed: () => _showApproveSalaryModal(context),
                icon: const Icon(Icons.calculate_rounded, size: 16),
                label: const Text('Calculate & Post Accruals'),
              ),
            ],
          ),
        ),

        Expanded(
          child: recordsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (records) {
              if (records.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('No approved salary records for this month', style: TextStyle(color: AppColors.textMuted)),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => _showApproveSalaryModal(context),
                        child: const Text('Calculate Month Salary Accruals'),
                      ),
                    ],
                  ),
                );
              }

              final staffMap = {for (var s in (staffAsync.value ?? [])) s.id: s};

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: records.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final rec = records[index];
                  final staff = staffMap[rec.staffId];

                  return Card(
                    child: ListTile(
                      title: Text(staff?.fullName ?? 'Employee', style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(
                        'Gross: ${currencyFormat.format(rec.calculatedGross)} | Deductions: ${currencyFormat.format(rec.deductions)}\nNet Payable: ${currencyFormat.format(rec.netPayable)} | Paid: ${currencyFormat.format(rec.paidAmount)}',
                        style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Due: ${currencyFormat.format(rec.balanceDue)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: rec.balanceDue > 0 ? AppColors.warning : AppColors.success,
                            ),
                          ),
                          if (rec.balanceDue > 0)
                            TextButton(
                              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 24)),
                              onPressed: () => _showDisburseModal(context, rec),
                              child: Text('Disburse', style: TextStyle(fontSize: 11, color: AppColors.pillarStaff)),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAddStaffModal(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    String designation = AppConstants.staffDesignations.first;
    String salaryType = AppConstants.salaryTypeMonthly;
    final rateCtrl = TextEditingController(text: '25000');
    DateTime joiningDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (context, setModalState) {
                return AlertDialog(
                  backgroundColor: AppColors.surface,
                  title: const Text('Add Factory Staff Profile'),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Full Name *')),
                            const SizedBox(height: 10),
                            TextField(controller: phoneCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Mobile Number *')),
                            const SizedBox(height: 10),
                            DropdownButtonFormField<String>(
                              value: designation,
                              decoration: const InputDecoration(labelText: 'Designation / Role *'),
                              items: AppConstants.staffDesignations.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                              onChanged: (val) {
                                if (val != null) setModalState(() => designation = val);
                              },
                            ),
                            const SizedBox(height: 10),
                            DropdownButtonFormField<String>(
                              value: salaryType,
                              decoration: const InputDecoration(labelText: 'Wage Model *'),
                              items: const [
                                DropdownMenuItem(value: 'Monthly', child: Text('Monthly Fixed (Configurable absences)')),
                                DropdownMenuItem(value: 'Daily', child: Text('Daily Wage (Attendance-based)')),
                                DropdownMenuItem(value: 'PieceRate', child: Text('Piece-Rate (Per lot unit washed)')),
                              ],
                              onChanged: (val) {
                                if (val != null) setModalState(() => salaryType = val);
                              },
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: rateCtrl,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: salaryType == 'Monthly' ? 'Base Monthly Salary (₹) *' : salaryType == 'Daily' ? 'Daily Wage Rate (₹) *' : 'Piece Rate per Garment (₹) *',
                                prefixText: '₹ ',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceLight.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Date of Joining *', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 2),
                                      Text(DateFormat('dd MMMM yyyy').format(joiningDate), style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryLight)),
                                    ],
                                  ),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.surfaceLight, padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6)),
                                    onPressed: () async {
                                      final picked = await showDatePicker(
                                        context: context,
                                        initialDate: joiningDate,
                                        firstDate: DateTime(2020),
                                        lastDate: DateTime(2035),
                                      );
                                      if (picked != null) {
                                        setModalState(() => joiningDate = picked);
                                      }
                                    },
                                    icon: const Icon(Icons.calendar_month_rounded, size: 14),
                                    label: const Text('Change', style: TextStyle(fontSize: 11)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        final rate = double.tryParse(rateCtrl.text);
                        if (nameCtrl.text.trim().isEmpty || phoneCtrl.text.trim().isEmpty || rate == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please fill all required staff fields'), backgroundColor: Colors.orange),
                          );
                          return;
                        }
                        await dialogRef.read(payrollNotifierProvider).addStaff(
                              name: nameCtrl.text.trim(),
                              mobileNumber: phoneCtrl.text.trim(),
                              designation: designation,
                              salaryType: salaryType,
                              baseSalaryRate: rate,
                              joiningDate: joiningDate,
                            );
                        if (ctx.mounted) Navigator.of(ctx).pop();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Staff member profile saved'), backgroundColor: AppColors.success),
                          );
                        }
                      },
                      child: const Text('Save Staff Member'),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  void _showApproveSalaryModal(BuildContext context) {
    final staffAsync = ref.read(staffStreamProvider);
    final staffList = staffAsync.value ?? [];

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return AlertDialog(
              backgroundColor: AppColors.surface,
              title: Text('Calculate Salary Accruals for $_selectedMonthYear'),
              content: Text(
                'This will compute gross salaries, process attendance deductions, and post approved accrued salary liabilities to Staff Salary Due for ${staffList.length} employees.\n\nOperating expenses will be recognized accurately without cash duplication.',
              ),
              actions: [
                TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () async {
                    for (final s in staffList) {
                      await dialogRef.read(payrollNotifierProvider).calculateAndApproveSalary(
                            staffId: s.id,
                            monthYear: _selectedMonthYear,
                          );
                    }
                    if (ctx.mounted) Navigator.of(ctx).pop();
                  },
                  child: const Text('Calculate & Approve All Accruals'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDisburseModal(BuildContext context, SalaryRecord record) {
    final amountCtrl = TextEditingController(text: record.balanceDue.toString());

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return AlertDialog(
              backgroundColor: AppColors.surface,
              title: const Text('Disburse Salary Payment'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Net Balance Due: ${currencyFormat.format(record.balanceDue)}'),
                  const SizedBox(height: 12),
                  TextField(
                    controller: amountCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Disbursed Amount (₹) *', prefixText: '₹ '),
                  ),
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () async {
                    final amt = double.tryParse(amountCtrl.text);
                    if (amt == null || amt <= 0) return;
                    await dialogRef.read(payrollNotifierProvider).disburseSalaryPayment(
                          recordId: record.id,
                          amount: amt,
                        );
                    if (ctx.mounted) Navigator.of(ctx).pop();
                  },
                  child: const Text('Confirm Cash/Bank Disbursement'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Color _getStatusBadgeColor(String? status) {
    switch (status) {
      case 'Present':
        return AppColors.success;
      case 'HalfDay':
        return AppColors.warning;
      case 'Absent':
        return AppColors.error;
      case 'PaidLeave':
        return AppColors.accent;
      default:
        return AppColors.textMuted;
    }
  }

  Widget _buildAttendanceOption({
    required String label,
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: isSelected ? color : AppColors.surfaceLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: Container(
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isSelected ? color : AppColors.border.withOpacity(0.6),
                width: isSelected ? 1.5 : 1.0,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                  size: 13,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showStaffAttendanceCalendarModal(BuildContext context, StaffMember staff) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (modalCtx) {
        return _StaffAttendanceCalendarSheet(staff: staff);
      },
    );
  }
}

class _StaffAttendanceCalendarSheet extends ConsumerStatefulWidget {
  final StaffMember staff;
  const _StaffAttendanceCalendarSheet({required this.staff});

  @override
  ConsumerState<_StaffAttendanceCalendarSheet> createState() => _StaffAttendanceCalendarSheetState();
}

class _StaffAttendanceCalendarSheetState extends ConsumerState<_StaffAttendanceCalendarSheet> {
  late DateTime _calendarMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _calendarMonth = DateTime(now.year, now.month);
  }

  DateTime? get _joiningDate {
    if (widget.staff.joiningDate == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(widget.staff.joiningDate!);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final joinDate = _joiningDate;
    final joinMonth = joinDate != null ? DateTime(joinDate.year, joinDate.month) : DateTime(2025, 1);
    final currentMonth = DateTime(now.year, now.month);

    final canGoBack = _calendarMonth.isAfter(joinMonth);
    final canGoForward = _calendarMonth.isBefore(currentMonth);

    final monthKey = (staffId: widget.staff.id, year: _calendarMonth.year, month: _calendarMonth.month);
    final attendanceRecordsAsync = ref.watch(staffAttendanceForMonthProvider(monthKey));

    final daysInMonth = DateTime(_calendarMonth.year, _calendarMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_calendarMonth.year, _calendarMonth.month, 1).weekday; // 1 = Monday
    final leadingBlanks = firstWeekday - 1;

    final records = attendanceRecordsAsync.value ?? [];
    final attendanceDayMap = <int, StaffAttendanceRecord>{
      for (final r in records) DateTime.fromMillisecondsSinceEpoch(r.attendanceDate).day: r,
    };

    // Monthly tally computation
    int presentCount = 0;
    int halfDayCount = 0;
    int absentCount = 0;
    int leaveCount = 0;
    int unmarkedCount = 0;

    for (int day = 1; day <= daysInMonth; day++) {
      final dayDate = DateTime(_calendarMonth.year, _calendarMonth.month, day);
      final isBeforeJoin = joinDate != null && dayDate.isBefore(DateTime(joinDate.year, joinDate.month, joinDate.day));
      final isFuture = dayDate.isAfter(today);

      if (!isBeforeJoin && !isFuture) {
        final rec = attendanceDayMap[day];
        if (rec?.status == 'Present') {
          presentCount++;
        } else if (rec?.status == 'HalfDay') {
          halfDayCount++;
        } else if (rec?.status == 'Absent') {
          absentCount++;
        } else if (rec?.status == 'PaidLeave') {
          leaveCount++;
        } else {
          unmarkedCount++;
        }
      }
    }

    final totalActiveDays = presentCount + halfDayCount + absentCount + leaveCount + unmarkedCount;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 12),

          // Header: Staff Info
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.pillarStaff,
                radius: 22,
                child: Text(
                  widget.staff.fullName[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            widget.staff.fullName,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(4)),
                          child: Text(widget.staff.staffCode, style: const TextStyle(fontSize: 10, fontFamily: 'monospace')),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${widget.staff.designation} • ${widget.staff.salaryType} (${NumberFormat.currency(locale: "en_IN", symbol: "₹ ", decimalDigits: 0).format(widget.staff.baseSalaryRate)})',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                    if (joinDate != null)
                      Text(
                        'Joined: ${DateFormat("dd MMMM yyyy").format(joinDate)}',
                        style: TextStyle(fontSize: 11, color: AppColors.primaryLight, fontWeight: FontWeight.w600),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 8),

          // Month Navigator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left_rounded),
                onPressed: canGoBack
                    ? () {
                        setState(() {
                          _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month - 1);
                        });
                      }
                    : null,
                tooltip: canGoBack ? 'Previous Month' : 'Before Joining Date',
              ),
              Row(
                children: [
                  Icon(Icons.calendar_month_rounded, size: 16, color: AppColors.pillarStaff),
                  const SizedBox(width: 6),
                  Text(
                    DateFormat('MMMM yyyy').format(_calendarMonth),
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right_rounded),
                onPressed: canGoForward
                    ? () {
                        setState(() {
                          _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month + 1);
                        });
                      }
                    : null,
                tooltip: canGoForward ? 'Next Month' : 'Future Month',
              ),
            ],
          ),
          const SizedBox(height: 4),

          // Day of Week Header Row
          Row(
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: day == 'Sun' ? AppColors.error : AppColors.textSecondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 6),

          // Calendar Grid
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                      childAspectRatio: 0.95,
                    ),
                    itemCount: leadingBlanks + daysInMonth,
                    itemBuilder: (context, index) {
                      if (index < leadingBlanks) {
                        return const SizedBox.shrink();
                      }

                      final day = index - leadingBlanks + 1;
                      final dayDate = DateTime(_calendarMonth.year, _calendarMonth.month, day);
                      final isBeforeJoin = joinDate != null && dayDate.isBefore(DateTime(joinDate.year, joinDate.month, joinDate.day));
                      final isFuture = dayDate.isAfter(today);
                      final isToday = dayDate.isAtSameMomentAs(today);

                      final record = attendanceDayMap[day];
                      final status = record?.status;

                      Color bgColor = AppColors.surfaceLight.withOpacity(0.25);
                      Color borderColor = AppColors.border.withOpacity(0.4);
                      Color textColor = AppColors.textPrimary;
                      String badgeText = '';
                      Color badgeColor = Colors.transparent;

                      if (isBeforeJoin) {
                        bgColor = AppColors.surfaceLight.withOpacity(0.08);
                        borderColor = Colors.transparent;
                        textColor = AppColors.textMuted.withOpacity(0.4);
                        badgeText = 'Pre';
                      } else if (isFuture) {
                        bgColor = Colors.transparent;
                        borderColor = AppColors.border.withOpacity(0.2);
                        textColor = AppColors.textMuted.withOpacity(0.5);
                      } else {
                        if (status == 'Present') {
                          bgColor = AppColors.success.withOpacity(0.18);
                          borderColor = AppColors.success;
                          textColor = AppColors.success;
                          badgeText = 'P';
                          badgeColor = AppColors.success;
                        } else if (status == 'HalfDay') {
                          bgColor = AppColors.warning.withOpacity(0.18);
                          borderColor = AppColors.warning;
                          textColor = AppColors.warning;
                          badgeText = 'HD';
                          badgeColor = AppColors.warning;
                        } else if (status == 'Absent') {
                          bgColor = AppColors.error.withOpacity(0.18);
                          borderColor = AppColors.error;
                          textColor = AppColors.error;
                          badgeText = 'A';
                          badgeColor = AppColors.error;
                        } else if (status == 'PaidLeave') {
                          bgColor = AppColors.accent.withOpacity(0.18);
                          borderColor = AppColors.accent;
                          textColor = AppColors.accent;
                          badgeText = 'L';
                          badgeColor = AppColors.accent;
                        } else {
                          // Unmarked
                          borderColor = AppColors.border;
                          textColor = AppColors.textSecondary;
                          badgeText = '—';
                          badgeColor = AppColors.textMuted;
                        }
                      }

                      return InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: (!isBeforeJoin && !isFuture)
                            ? () => _showQuickMarkMenu(context, widget.staff, dayDate, status)
                            : null,
                        child: Container(
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isToday ? AppColors.pillarStaff : borderColor,
                              width: isToday ? 1.5 : 1.0,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$day',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isToday ? FontWeight.bold : FontWeight.w600,
                                  color: isToday ? AppColors.pillarStaff : textColor,
                                ),
                              ),
                              if (badgeText.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: badgeColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: Text(
                                    badgeText,
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: badgeColor,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),

                  // Monthly Tally Box
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'MONTHLY ATTENDANCE SUMMARY',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
                            ),
                            if (totalActiveDays > 0)
                              Text(
                                '${((presentCount + 0.5 * halfDayCount + leaveCount) / totalActiveDays * 100).toStringAsFixed(0)}% Attendance',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryLight),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildTallyItem('Present', presentCount, AppColors.success),
                            _buildTallyItem('Half Day', halfDayCount, AppColors.warning),
                            _buildTallyItem('Absent', absentCount, AppColors.error),
                            _buildTallyItem('Leave', leaveCount, AppColors.accent),
                            _buildTallyItem('Unmarked', unmarkedCount, AppColors.textMuted),
                          ],
                        ),
                        if (joinDate != null && joinDate.isAfter(DateTime(_calendarMonth.year, _calendarMonth.month, 1)))
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              '* Days before ${DateFormat("dd MMM yyyy").format(joinDate)} are pre-joining and excluded.',
                              style: TextStyle(fontSize: 10, color: AppColors.textMuted, fontStyle: FontStyle.italic),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTallyItem(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          '$count',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  void _showQuickMarkMenu(BuildContext context, StaffMember staff, DateTime date, String? currentStatus) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mark Attendance for ${DateFormat("EEEE, dd MMM yyyy").format(date)}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(staff.fullName, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildActionChip(ctx, staff, date, 'Present', AppColors.success, currentStatus == 'Present'),
                  _buildActionChip(ctx, staff, date, 'HalfDay', AppColors.warning, currentStatus == 'HalfDay', 'Half Day'),
                  _buildActionChip(ctx, staff, date, 'Absent', AppColors.error, currentStatus == 'Absent'),
                  _buildActionChip(ctx, staff, date, 'PaidLeave', AppColors.accent, currentStatus == 'PaidLeave', 'Leave'),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: AppColors.textMuted),
                    icon: const Icon(Icons.clear_rounded, size: 16),
                    label: const Text('Clear / Unmark'),
                    onPressed: () async {
                      await ref.read(payrollNotifierProvider).clearAttendance(staffId: staff.id, date: date);
                      if (ctx.mounted) Navigator.of(ctx).pop();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionChip(BuildContext ctx, StaffMember staff, DateTime date, String statusKey, Color color, bool isSelected, [String? customLabel]) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : color.withOpacity(0.15),
        foregroundColor: isSelected ? Colors.white : color,
        elevation: isSelected ? 2 : 0,
      ),
      onPressed: () async {
        await ref.read(payrollNotifierProvider).markAttendance(staffId: staff.id, date: date, status: statusKey);
        if (ctx.mounted) Navigator.of(ctx).pop();
      },
      child: Text(customLabel ?? statusKey, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
