// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, Customer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mobileNumberMeta = const VerificationMeta(
    'mobileNumber',
  );
  @override
  late final GeneratedColumn<String> mobileNumber = GeneratedColumn<String>(
    'mobile_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gstNumberMeta = const VerificationMeta(
    'gstNumber',
  );
  @override
  late final GeneratedColumn<String> gstNumber = GeneratedColumn<String>(
    'gst_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openingBalanceMeta = const VerificationMeta(
    'openingBalance',
  );
  @override
  late final GeneratedColumn<double> openingBalance = GeneratedColumn<double>(
    'opening_balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerCode,
    customerName,
    companyName,
    mobileNumber,
    address,
    gstNumber,
    openingBalance,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Customer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    }
    if (data.containsKey('mobile_number')) {
      context.handle(
        _mobileNumberMeta,
        mobileNumber.isAcceptableOrUnknown(
          data['mobile_number']!,
          _mobileNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mobileNumberMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('gst_number')) {
      context.handle(
        _gstNumberMeta,
        gstNumber.isAcceptableOrUnknown(data['gst_number']!, _gstNumberMeta),
      );
    }
    if (data.containsKey('opening_balance')) {
      context.handle(
        _openingBalanceMeta,
        openingBalance.isAcceptableOrUnknown(
          data['opening_balance']!,
          _openingBalanceMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Customer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Customer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      companyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_name'],
      ),
      mobileNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile_number'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      gstNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gst_number'],
      ),
      openingBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}opening_balance'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class Customer extends DataClass implements Insertable<Customer> {
  final String id;
  final String customerCode;
  final String customerName;
  final String? companyName;
  final String mobileNumber;
  final String? address;
  final String? gstNumber;
  final double openingBalance;
  final int createdAt;
  const Customer({
    required this.id,
    required this.customerCode,
    required this.customerName,
    this.companyName,
    required this.mobileNumber,
    this.address,
    this.gstNumber,
    required this.openingBalance,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['customer_code'] = Variable<String>(customerCode);
    map['customer_name'] = Variable<String>(customerName);
    if (!nullToAbsent || companyName != null) {
      map['company_name'] = Variable<String>(companyName);
    }
    map['mobile_number'] = Variable<String>(mobileNumber);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || gstNumber != null) {
      map['gst_number'] = Variable<String>(gstNumber);
    }
    map['opening_balance'] = Variable<double>(openingBalance);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      id: Value(id),
      customerCode: Value(customerCode),
      customerName: Value(customerName),
      companyName: companyName == null && nullToAbsent
          ? const Value.absent()
          : Value(companyName),
      mobileNumber: Value(mobileNumber),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      gstNumber: gstNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(gstNumber),
      openingBalance: Value(openingBalance),
      createdAt: Value(createdAt),
    );
  }

  factory Customer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Customer(
      id: serializer.fromJson<String>(json['id']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      customerName: serializer.fromJson<String>(json['customerName']),
      companyName: serializer.fromJson<String?>(json['companyName']),
      mobileNumber: serializer.fromJson<String>(json['mobileNumber']),
      address: serializer.fromJson<String?>(json['address']),
      gstNumber: serializer.fromJson<String?>(json['gstNumber']),
      openingBalance: serializer.fromJson<double>(json['openingBalance']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'customerCode': serializer.toJson<String>(customerCode),
      'customerName': serializer.toJson<String>(customerName),
      'companyName': serializer.toJson<String?>(companyName),
      'mobileNumber': serializer.toJson<String>(mobileNumber),
      'address': serializer.toJson<String?>(address),
      'gstNumber': serializer.toJson<String?>(gstNumber),
      'openingBalance': serializer.toJson<double>(openingBalance),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  Customer copyWith({
    String? id,
    String? customerCode,
    String? customerName,
    Value<String?> companyName = const Value.absent(),
    String? mobileNumber,
    Value<String?> address = const Value.absent(),
    Value<String?> gstNumber = const Value.absent(),
    double? openingBalance,
    int? createdAt,
  }) => Customer(
    id: id ?? this.id,
    customerCode: customerCode ?? this.customerCode,
    customerName: customerName ?? this.customerName,
    companyName: companyName.present ? companyName.value : this.companyName,
    mobileNumber: mobileNumber ?? this.mobileNumber,
    address: address.present ? address.value : this.address,
    gstNumber: gstNumber.present ? gstNumber.value : this.gstNumber,
    openingBalance: openingBalance ?? this.openingBalance,
    createdAt: createdAt ?? this.createdAt,
  );
  Customer copyWithCompanion(CustomersCompanion data) {
    return Customer(
      id: data.id.present ? data.id.value : this.id,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      companyName: data.companyName.present
          ? data.companyName.value
          : this.companyName,
      mobileNumber: data.mobileNumber.present
          ? data.mobileNumber.value
          : this.mobileNumber,
      address: data.address.present ? data.address.value : this.address,
      gstNumber: data.gstNumber.present ? data.gstNumber.value : this.gstNumber,
      openingBalance: data.openingBalance.present
          ? data.openingBalance.value
          : this.openingBalance,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Customer(')
          ..write('id: $id, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerName: $customerName, ')
          ..write('companyName: $companyName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('address: $address, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('openingBalance: $openingBalance, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerCode,
    customerName,
    companyName,
    mobileNumber,
    address,
    gstNumber,
    openingBalance,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Customer &&
          other.id == this.id &&
          other.customerCode == this.customerCode &&
          other.customerName == this.customerName &&
          other.companyName == this.companyName &&
          other.mobileNumber == this.mobileNumber &&
          other.address == this.address &&
          other.gstNumber == this.gstNumber &&
          other.openingBalance == this.openingBalance &&
          other.createdAt == this.createdAt);
}

class CustomersCompanion extends UpdateCompanion<Customer> {
  final Value<String> id;
  final Value<String> customerCode;
  final Value<String> customerName;
  final Value<String?> companyName;
  final Value<String> mobileNumber;
  final Value<String?> address;
  final Value<String?> gstNumber;
  final Value<double> openingBalance;
  final Value<int> createdAt;
  final Value<int> rowid;
  const CustomersCompanion({
    this.id = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerName = const Value.absent(),
    this.companyName = const Value.absent(),
    this.mobileNumber = const Value.absent(),
    this.address = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.openingBalance = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomersCompanion.insert({
    required String id,
    required String customerCode,
    required String customerName,
    this.companyName = const Value.absent(),
    required String mobileNumber,
    this.address = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.openingBalance = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       customerCode = Value(customerCode),
       customerName = Value(customerName),
       mobileNumber = Value(mobileNumber),
       createdAt = Value(createdAt);
  static Insertable<Customer> custom({
    Expression<String>? id,
    Expression<String>? customerCode,
    Expression<String>? customerName,
    Expression<String>? companyName,
    Expression<String>? mobileNumber,
    Expression<String>? address,
    Expression<String>? gstNumber,
    Expression<double>? openingBalance,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerCode != null) 'customer_code': customerCode,
      if (customerName != null) 'customer_name': customerName,
      if (companyName != null) 'company_name': companyName,
      if (mobileNumber != null) 'mobile_number': mobileNumber,
      if (address != null) 'address': address,
      if (gstNumber != null) 'gst_number': gstNumber,
      if (openingBalance != null) 'opening_balance': openingBalance,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomersCompanion copyWith({
    Value<String>? id,
    Value<String>? customerCode,
    Value<String>? customerName,
    Value<String?>? companyName,
    Value<String>? mobileNumber,
    Value<String?>? address,
    Value<String?>? gstNumber,
    Value<double>? openingBalance,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return CustomersCompanion(
      id: id ?? this.id,
      customerCode: customerCode ?? this.customerCode,
      customerName: customerName ?? this.customerName,
      companyName: companyName ?? this.companyName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      address: address ?? this.address,
      gstNumber: gstNumber ?? this.gstNumber,
      openingBalance: openingBalance ?? this.openingBalance,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (mobileNumber.present) {
      map['mobile_number'] = Variable<String>(mobileNumber.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (gstNumber.present) {
      map['gst_number'] = Variable<String>(gstNumber.value);
    }
    if (openingBalance.present) {
      map['opening_balance'] = Variable<double>(openingBalance.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('id: $id, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerName: $customerName, ')
          ..write('companyName: $companyName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('address: $address, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('openingBalance: $openingBalance, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WashingOrdersTable extends WashingOrders
    with TableInfo<$WashingOrdersTable, WashingOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WashingOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _orderDateMeta = const VerificationMeta(
    'orderDate',
  );
  @override
  late final GeneratedColumn<int> orderDate = GeneratedColumn<int>(
    'order_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _garmentTypeMeta = const VerificationMeta(
    'garmentType',
  );
  @override
  late final GeneratedColumn<String> garmentType = GeneratedColumn<String>(
    'garment_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalPiecesMeta = const VerificationMeta(
    'totalPieces',
  );
  @override
  late final GeneratedColumn<int> totalPieces = GeneratedColumn<int>(
    'total_pieces',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specialInstructionsMeta =
      const VerificationMeta('specialInstructions');
  @override
  late final GeneratedColumn<String> specialInstructions =
      GeneratedColumn<String>(
        'special_instructions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orderNumber,
    customerId,
    orderDate,
    garmentType,
    totalPieces,
    status,
    specialInstructions,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'washing_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<WashingOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('order_date')) {
      context.handle(
        _orderDateMeta,
        orderDate.isAcceptableOrUnknown(data['order_date']!, _orderDateMeta),
      );
    } else if (isInserting) {
      context.missing(_orderDateMeta);
    }
    if (data.containsKey('garment_type')) {
      context.handle(
        _garmentTypeMeta,
        garmentType.isAcceptableOrUnknown(
          data['garment_type']!,
          _garmentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentTypeMeta);
    }
    if (data.containsKey('total_pieces')) {
      context.handle(
        _totalPiecesMeta,
        totalPieces.isAcceptableOrUnknown(
          data['total_pieces']!,
          _totalPiecesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalPiecesMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('special_instructions')) {
      context.handle(
        _specialInstructionsMeta,
        specialInstructions.isAcceptableOrUnknown(
          data['special_instructions']!,
          _specialInstructionsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WashingOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WashingOrder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      orderDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_date'],
      )!,
      garmentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_type'],
      )!,
      totalPieces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_pieces'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      specialInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}special_instructions'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $WashingOrdersTable createAlias(String alias) {
    return $WashingOrdersTable(attachedDatabase, alias);
  }
}

class WashingOrder extends DataClass implements Insertable<WashingOrder> {
  final String id;
  final String orderNumber;
  final String customerId;
  final int orderDate;
  final String garmentType;
  final int totalPieces;
  final String status;
  final String? specialInstructions;
  final int createdAt;
  const WashingOrder({
    required this.id,
    required this.orderNumber,
    required this.customerId,
    required this.orderDate,
    required this.garmentType,
    required this.totalPieces,
    required this.status,
    this.specialInstructions,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['order_number'] = Variable<String>(orderNumber);
    map['customer_id'] = Variable<String>(customerId);
    map['order_date'] = Variable<int>(orderDate);
    map['garment_type'] = Variable<String>(garmentType);
    map['total_pieces'] = Variable<int>(totalPieces);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || specialInstructions != null) {
      map['special_instructions'] = Variable<String>(specialInstructions);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  WashingOrdersCompanion toCompanion(bool nullToAbsent) {
    return WashingOrdersCompanion(
      id: Value(id),
      orderNumber: Value(orderNumber),
      customerId: Value(customerId),
      orderDate: Value(orderDate),
      garmentType: Value(garmentType),
      totalPieces: Value(totalPieces),
      status: Value(status),
      specialInstructions: specialInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(specialInstructions),
      createdAt: Value(createdAt),
    );
  }

  factory WashingOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WashingOrder(
      id: serializer.fromJson<String>(json['id']),
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
      customerId: serializer.fromJson<String>(json['customerId']),
      orderDate: serializer.fromJson<int>(json['orderDate']),
      garmentType: serializer.fromJson<String>(json['garmentType']),
      totalPieces: serializer.fromJson<int>(json['totalPieces']),
      status: serializer.fromJson<String>(json['status']),
      specialInstructions: serializer.fromJson<String?>(
        json['specialInstructions'],
      ),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderNumber': serializer.toJson<String>(orderNumber),
      'customerId': serializer.toJson<String>(customerId),
      'orderDate': serializer.toJson<int>(orderDate),
      'garmentType': serializer.toJson<String>(garmentType),
      'totalPieces': serializer.toJson<int>(totalPieces),
      'status': serializer.toJson<String>(status),
      'specialInstructions': serializer.toJson<String?>(specialInstructions),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  WashingOrder copyWith({
    String? id,
    String? orderNumber,
    String? customerId,
    int? orderDate,
    String? garmentType,
    int? totalPieces,
    String? status,
    Value<String?> specialInstructions = const Value.absent(),
    int? createdAt,
  }) => WashingOrder(
    id: id ?? this.id,
    orderNumber: orderNumber ?? this.orderNumber,
    customerId: customerId ?? this.customerId,
    orderDate: orderDate ?? this.orderDate,
    garmentType: garmentType ?? this.garmentType,
    totalPieces: totalPieces ?? this.totalPieces,
    status: status ?? this.status,
    specialInstructions: specialInstructions.present
        ? specialInstructions.value
        : this.specialInstructions,
    createdAt: createdAt ?? this.createdAt,
  );
  WashingOrder copyWithCompanion(WashingOrdersCompanion data) {
    return WashingOrder(
      id: data.id.present ? data.id.value : this.id,
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      orderDate: data.orderDate.present ? data.orderDate.value : this.orderDate,
      garmentType: data.garmentType.present
          ? data.garmentType.value
          : this.garmentType,
      totalPieces: data.totalPieces.present
          ? data.totalPieces.value
          : this.totalPieces,
      status: data.status.present ? data.status.value : this.status,
      specialInstructions: data.specialInstructions.present
          ? data.specialInstructions.value
          : this.specialInstructions,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WashingOrder(')
          ..write('id: $id, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('customerId: $customerId, ')
          ..write('orderDate: $orderDate, ')
          ..write('garmentType: $garmentType, ')
          ..write('totalPieces: $totalPieces, ')
          ..write('status: $status, ')
          ..write('specialInstructions: $specialInstructions, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orderNumber,
    customerId,
    orderDate,
    garmentType,
    totalPieces,
    status,
    specialInstructions,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WashingOrder &&
          other.id == this.id &&
          other.orderNumber == this.orderNumber &&
          other.customerId == this.customerId &&
          other.orderDate == this.orderDate &&
          other.garmentType == this.garmentType &&
          other.totalPieces == this.totalPieces &&
          other.status == this.status &&
          other.specialInstructions == this.specialInstructions &&
          other.createdAt == this.createdAt);
}

class WashingOrdersCompanion extends UpdateCompanion<WashingOrder> {
  final Value<String> id;
  final Value<String> orderNumber;
  final Value<String> customerId;
  final Value<int> orderDate;
  final Value<String> garmentType;
  final Value<int> totalPieces;
  final Value<String> status;
  final Value<String?> specialInstructions;
  final Value<int> createdAt;
  final Value<int> rowid;
  const WashingOrdersCompanion({
    this.id = const Value.absent(),
    this.orderNumber = const Value.absent(),
    this.customerId = const Value.absent(),
    this.orderDate = const Value.absent(),
    this.garmentType = const Value.absent(),
    this.totalPieces = const Value.absent(),
    this.status = const Value.absent(),
    this.specialInstructions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WashingOrdersCompanion.insert({
    required String id,
    required String orderNumber,
    required String customerId,
    required int orderDate,
    required String garmentType,
    required int totalPieces,
    required String status,
    this.specialInstructions = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orderNumber = Value(orderNumber),
       customerId = Value(customerId),
       orderDate = Value(orderDate),
       garmentType = Value(garmentType),
       totalPieces = Value(totalPieces),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<WashingOrder> custom({
    Expression<String>? id,
    Expression<String>? orderNumber,
    Expression<String>? customerId,
    Expression<int>? orderDate,
    Expression<String>? garmentType,
    Expression<int>? totalPieces,
    Expression<String>? status,
    Expression<String>? specialInstructions,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderNumber != null) 'order_number': orderNumber,
      if (customerId != null) 'customer_id': customerId,
      if (orderDate != null) 'order_date': orderDate,
      if (garmentType != null) 'garment_type': garmentType,
      if (totalPieces != null) 'total_pieces': totalPieces,
      if (status != null) 'status': status,
      if (specialInstructions != null)
        'special_instructions': specialInstructions,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WashingOrdersCompanion copyWith({
    Value<String>? id,
    Value<String>? orderNumber,
    Value<String>? customerId,
    Value<int>? orderDate,
    Value<String>? garmentType,
    Value<int>? totalPieces,
    Value<String>? status,
    Value<String?>? specialInstructions,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return WashingOrdersCompanion(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      customerId: customerId ?? this.customerId,
      orderDate: orderDate ?? this.orderDate,
      garmentType: garmentType ?? this.garmentType,
      totalPieces: totalPieces ?? this.totalPieces,
      status: status ?? this.status,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (orderDate.present) {
      map['order_date'] = Variable<int>(orderDate.value);
    }
    if (garmentType.present) {
      map['garment_type'] = Variable<String>(garmentType.value);
    }
    if (totalPieces.present) {
      map['total_pieces'] = Variable<int>(totalPieces.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (specialInstructions.present) {
      map['special_instructions'] = Variable<String>(specialInstructions.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WashingOrdersCompanion(')
          ..write('id: $id, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('customerId: $customerId, ')
          ..write('orderDate: $orderDate, ')
          ..write('garmentType: $garmentType, ')
          ..write('totalPieces: $totalPieces, ')
          ..write('status: $status, ')
          ..write('specialInstructions: $specialInstructions, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderLotsTable extends OrderLots
    with TableInfo<$OrderLotsTable, OrderLot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderLotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES washing_orders (id)',
    ),
  );
  static const VerificationMeta _lotNumberMeta = const VerificationMeta(
    'lotNumber',
  );
  @override
  late final GeneratedColumn<String> lotNumber = GeneratedColumn<String>(
    'lot_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lotPiecesMeta = const VerificationMeta(
    'lotPieces',
  );
  @override
  late final GeneratedColumn<int> lotPieces = GeneratedColumn<int>(
    'lot_pieces',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preWashStatusMeta = const VerificationMeta(
    'preWashStatus',
  );
  @override
  late final GeneratedColumn<String> preWashStatus = GeneratedColumn<String>(
    'pre_wash_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orderId,
    lotNumber,
    lotPieces,
    preWashStatus,
    remarks,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_lots';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderLot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('lot_number')) {
      context.handle(
        _lotNumberMeta,
        lotNumber.isAcceptableOrUnknown(data['lot_number']!, _lotNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_lotNumberMeta);
    }
    if (data.containsKey('lot_pieces')) {
      context.handle(
        _lotPiecesMeta,
        lotPieces.isAcceptableOrUnknown(data['lot_pieces']!, _lotPiecesMeta),
      );
    } else if (isInserting) {
      context.missing(_lotPiecesMeta);
    }
    if (data.containsKey('pre_wash_status')) {
      context.handle(
        _preWashStatusMeta,
        preWashStatus.isAcceptableOrUnknown(
          data['pre_wash_status']!,
          _preWashStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_preWashStatusMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderLot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderLot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      lotNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_number'],
      )!,
      lotPieces: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lot_pieces'],
      )!,
      preWashStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pre_wash_status'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
    );
  }

  @override
  $OrderLotsTable createAlias(String alias) {
    return $OrderLotsTable(attachedDatabase, alias);
  }
}

class OrderLot extends DataClass implements Insertable<OrderLot> {
  final String id;
  final String orderId;
  final String lotNumber;
  final int lotPieces;
  final String preWashStatus;
  final String? remarks;
  const OrderLot({
    required this.id,
    required this.orderId,
    required this.lotNumber,
    required this.lotPieces,
    required this.preWashStatus,
    this.remarks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['order_id'] = Variable<String>(orderId);
    map['lot_number'] = Variable<String>(lotNumber);
    map['lot_pieces'] = Variable<int>(lotPieces);
    map['pre_wash_status'] = Variable<String>(preWashStatus);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    return map;
  }

  OrderLotsCompanion toCompanion(bool nullToAbsent) {
    return OrderLotsCompanion(
      id: Value(id),
      orderId: Value(orderId),
      lotNumber: Value(lotNumber),
      lotPieces: Value(lotPieces),
      preWashStatus: Value(preWashStatus),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
    );
  }

  factory OrderLot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderLot(
      id: serializer.fromJson<String>(json['id']),
      orderId: serializer.fromJson<String>(json['orderId']),
      lotNumber: serializer.fromJson<String>(json['lotNumber']),
      lotPieces: serializer.fromJson<int>(json['lotPieces']),
      preWashStatus: serializer.fromJson<String>(json['preWashStatus']),
      remarks: serializer.fromJson<String?>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderId': serializer.toJson<String>(orderId),
      'lotNumber': serializer.toJson<String>(lotNumber),
      'lotPieces': serializer.toJson<int>(lotPieces),
      'preWashStatus': serializer.toJson<String>(preWashStatus),
      'remarks': serializer.toJson<String?>(remarks),
    };
  }

  OrderLot copyWith({
    String? id,
    String? orderId,
    String? lotNumber,
    int? lotPieces,
    String? preWashStatus,
    Value<String?> remarks = const Value.absent(),
  }) => OrderLot(
    id: id ?? this.id,
    orderId: orderId ?? this.orderId,
    lotNumber: lotNumber ?? this.lotNumber,
    lotPieces: lotPieces ?? this.lotPieces,
    preWashStatus: preWashStatus ?? this.preWashStatus,
    remarks: remarks.present ? remarks.value : this.remarks,
  );
  OrderLot copyWithCompanion(OrderLotsCompanion data) {
    return OrderLot(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      lotNumber: data.lotNumber.present ? data.lotNumber.value : this.lotNumber,
      lotPieces: data.lotPieces.present ? data.lotPieces.value : this.lotPieces,
      preWashStatus: data.preWashStatus.present
          ? data.preWashStatus.value
          : this.preWashStatus,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderLot(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('lotNumber: $lotNumber, ')
          ..write('lotPieces: $lotPieces, ')
          ..write('preWashStatus: $preWashStatus, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, orderId, lotNumber, lotPieces, preWashStatus, remarks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderLot &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.lotNumber == this.lotNumber &&
          other.lotPieces == this.lotPieces &&
          other.preWashStatus == this.preWashStatus &&
          other.remarks == this.remarks);
}

class OrderLotsCompanion extends UpdateCompanion<OrderLot> {
  final Value<String> id;
  final Value<String> orderId;
  final Value<String> lotNumber;
  final Value<int> lotPieces;
  final Value<String> preWashStatus;
  final Value<String?> remarks;
  final Value<int> rowid;
  const OrderLotsCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.lotNumber = const Value.absent(),
    this.lotPieces = const Value.absent(),
    this.preWashStatus = const Value.absent(),
    this.remarks = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderLotsCompanion.insert({
    required String id,
    required String orderId,
    required String lotNumber,
    required int lotPieces,
    required String preWashStatus,
    this.remarks = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orderId = Value(orderId),
       lotNumber = Value(lotNumber),
       lotPieces = Value(lotPieces),
       preWashStatus = Value(preWashStatus);
  static Insertable<OrderLot> custom({
    Expression<String>? id,
    Expression<String>? orderId,
    Expression<String>? lotNumber,
    Expression<int>? lotPieces,
    Expression<String>? preWashStatus,
    Expression<String>? remarks,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (lotNumber != null) 'lot_number': lotNumber,
      if (lotPieces != null) 'lot_pieces': lotPieces,
      if (preWashStatus != null) 'pre_wash_status': preWashStatus,
      if (remarks != null) 'remarks': remarks,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderLotsCompanion copyWith({
    Value<String>? id,
    Value<String>? orderId,
    Value<String>? lotNumber,
    Value<int>? lotPieces,
    Value<String>? preWashStatus,
    Value<String?>? remarks,
    Value<int>? rowid,
  }) {
    return OrderLotsCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      lotNumber: lotNumber ?? this.lotNumber,
      lotPieces: lotPieces ?? this.lotPieces,
      preWashStatus: preWashStatus ?? this.preWashStatus,
      remarks: remarks ?? this.remarks,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (lotNumber.present) {
      map['lot_number'] = Variable<String>(lotNumber.value);
    }
    if (lotPieces.present) {
      map['lot_pieces'] = Variable<int>(lotPieces.value);
    }
    if (preWashStatus.present) {
      map['pre_wash_status'] = Variable<String>(preWashStatus.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderLotsCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('lotNumber: $lotNumber, ')
          ..write('lotPieces: $lotPieces, ')
          ..write('preWashStatus: $preWashStatus, ')
          ..write('remarks: $remarks, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WashingProcessesTable extends WashingProcesses
    with TableInfo<$WashingProcessesTable, WashingProcess> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WashingProcessesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _processCodeMeta = const VerificationMeta(
    'processCode',
  );
  @override
  late final GeneratedColumn<String> processCode = GeneratedColumn<String>(
    'process_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _processNameMeta = const VerificationMeta(
    'processName',
  );
  @override
  late final GeneratedColumn<String> processName = GeneratedColumn<String>(
    'process_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultRateMeta = const VerificationMeta(
    'defaultRate',
  );
  @override
  late final GeneratedColumn<double> defaultRate = GeneratedColumn<double>(
    'default_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    processCode,
    processName,
    defaultRate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'washing_processes';
  @override
  VerificationContext validateIntegrity(
    Insertable<WashingProcess> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('process_code')) {
      context.handle(
        _processCodeMeta,
        processCode.isAcceptableOrUnknown(
          data['process_code']!,
          _processCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_processCodeMeta);
    }
    if (data.containsKey('process_name')) {
      context.handle(
        _processNameMeta,
        processName.isAcceptableOrUnknown(
          data['process_name']!,
          _processNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_processNameMeta);
    }
    if (data.containsKey('default_rate')) {
      context.handle(
        _defaultRateMeta,
        defaultRate.isAcceptableOrUnknown(
          data['default_rate']!,
          _defaultRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultRateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WashingProcess map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WashingProcess(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      processCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}process_code'],
      )!,
      processName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}process_name'],
      )!,
      defaultRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_rate'],
      )!,
    );
  }

  @override
  $WashingProcessesTable createAlias(String alias) {
    return $WashingProcessesTable(attachedDatabase, alias);
  }
}

class WashingProcess extends DataClass implements Insertable<WashingProcess> {
  final String id;
  final String processCode;
  final String processName;
  final double defaultRate;
  const WashingProcess({
    required this.id,
    required this.processCode,
    required this.processName,
    required this.defaultRate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['process_code'] = Variable<String>(processCode);
    map['process_name'] = Variable<String>(processName);
    map['default_rate'] = Variable<double>(defaultRate);
    return map;
  }

  WashingProcessesCompanion toCompanion(bool nullToAbsent) {
    return WashingProcessesCompanion(
      id: Value(id),
      processCode: Value(processCode),
      processName: Value(processName),
      defaultRate: Value(defaultRate),
    );
  }

  factory WashingProcess.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WashingProcess(
      id: serializer.fromJson<String>(json['id']),
      processCode: serializer.fromJson<String>(json['processCode']),
      processName: serializer.fromJson<String>(json['processName']),
      defaultRate: serializer.fromJson<double>(json['defaultRate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'processCode': serializer.toJson<String>(processCode),
      'processName': serializer.toJson<String>(processName),
      'defaultRate': serializer.toJson<double>(defaultRate),
    };
  }

  WashingProcess copyWith({
    String? id,
    String? processCode,
    String? processName,
    double? defaultRate,
  }) => WashingProcess(
    id: id ?? this.id,
    processCode: processCode ?? this.processCode,
    processName: processName ?? this.processName,
    defaultRate: defaultRate ?? this.defaultRate,
  );
  WashingProcess copyWithCompanion(WashingProcessesCompanion data) {
    return WashingProcess(
      id: data.id.present ? data.id.value : this.id,
      processCode: data.processCode.present
          ? data.processCode.value
          : this.processCode,
      processName: data.processName.present
          ? data.processName.value
          : this.processName,
      defaultRate: data.defaultRate.present
          ? data.defaultRate.value
          : this.defaultRate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WashingProcess(')
          ..write('id: $id, ')
          ..write('processCode: $processCode, ')
          ..write('processName: $processName, ')
          ..write('defaultRate: $defaultRate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, processCode, processName, defaultRate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WashingProcess &&
          other.id == this.id &&
          other.processCode == this.processCode &&
          other.processName == this.processName &&
          other.defaultRate == this.defaultRate);
}

class WashingProcessesCompanion extends UpdateCompanion<WashingProcess> {
  final Value<String> id;
  final Value<String> processCode;
  final Value<String> processName;
  final Value<double> defaultRate;
  final Value<int> rowid;
  const WashingProcessesCompanion({
    this.id = const Value.absent(),
    this.processCode = const Value.absent(),
    this.processName = const Value.absent(),
    this.defaultRate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WashingProcessesCompanion.insert({
    required String id,
    required String processCode,
    required String processName,
    required double defaultRate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       processCode = Value(processCode),
       processName = Value(processName),
       defaultRate = Value(defaultRate);
  static Insertable<WashingProcess> custom({
    Expression<String>? id,
    Expression<String>? processCode,
    Expression<String>? processName,
    Expression<double>? defaultRate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (processCode != null) 'process_code': processCode,
      if (processName != null) 'process_name': processName,
      if (defaultRate != null) 'default_rate': defaultRate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WashingProcessesCompanion copyWith({
    Value<String>? id,
    Value<String>? processCode,
    Value<String>? processName,
    Value<double>? defaultRate,
    Value<int>? rowid,
  }) {
    return WashingProcessesCompanion(
      id: id ?? this.id,
      processCode: processCode ?? this.processCode,
      processName: processName ?? this.processName,
      defaultRate: defaultRate ?? this.defaultRate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (processCode.present) {
      map['process_code'] = Variable<String>(processCode.value);
    }
    if (processName.present) {
      map['process_name'] = Variable<String>(processName.value);
    }
    if (defaultRate.present) {
      map['default_rate'] = Variable<double>(defaultRate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WashingProcessesCompanion(')
          ..write('id: $id, ')
          ..write('processCode: $processCode, ')
          ..write('processName: $processName, ')
          ..write('defaultRate: $defaultRate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WashingOrderItemsTable extends WashingOrderItems
    with TableInfo<$WashingOrderItemsTable, WashingOrderItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WashingOrderItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lotIdMeta = const VerificationMeta('lotId');
  @override
  late final GeneratedColumn<String> lotId = GeneratedColumn<String>(
    'lot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES order_lots (id)',
    ),
  );
  static const VerificationMeta _processCodeMeta = const VerificationMeta(
    'processCode',
  );
  @override
  late final GeneratedColumn<String> processCode = GeneratedColumn<String>(
    'process_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rateAppliedMeta = const VerificationMeta(
    'rateApplied',
  );
  @override
  late final GeneratedColumn<double> rateApplied = GeneratedColumn<double>(
    'rate_applied',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lotId,
    processCode,
    quantity,
    rateApplied,
    totalAmount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'washing_order_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<WashingOrderItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lot_id')) {
      context.handle(
        _lotIdMeta,
        lotId.isAcceptableOrUnknown(data['lot_id']!, _lotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lotIdMeta);
    }
    if (data.containsKey('process_code')) {
      context.handle(
        _processCodeMeta,
        processCode.isAcceptableOrUnknown(
          data['process_code']!,
          _processCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_processCodeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('rate_applied')) {
      context.handle(
        _rateAppliedMeta,
        rateApplied.isAcceptableOrUnknown(
          data['rate_applied']!,
          _rateAppliedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rateAppliedMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WashingOrderItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WashingOrderItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_id'],
      )!,
      processCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}process_code'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      rateApplied: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate_applied'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
    );
  }

  @override
  $WashingOrderItemsTable createAlias(String alias) {
    return $WashingOrderItemsTable(attachedDatabase, alias);
  }
}

class WashingOrderItem extends DataClass
    implements Insertable<WashingOrderItem> {
  final String id;
  final String lotId;
  final String processCode;
  final int quantity;
  final double rateApplied;
  final double totalAmount;
  const WashingOrderItem({
    required this.id,
    required this.lotId,
    required this.processCode,
    required this.quantity,
    required this.rateApplied,
    required this.totalAmount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lot_id'] = Variable<String>(lotId);
    map['process_code'] = Variable<String>(processCode);
    map['quantity'] = Variable<int>(quantity);
    map['rate_applied'] = Variable<double>(rateApplied);
    map['total_amount'] = Variable<double>(totalAmount);
    return map;
  }

  WashingOrderItemsCompanion toCompanion(bool nullToAbsent) {
    return WashingOrderItemsCompanion(
      id: Value(id),
      lotId: Value(lotId),
      processCode: Value(processCode),
      quantity: Value(quantity),
      rateApplied: Value(rateApplied),
      totalAmount: Value(totalAmount),
    );
  }

  factory WashingOrderItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WashingOrderItem(
      id: serializer.fromJson<String>(json['id']),
      lotId: serializer.fromJson<String>(json['lotId']),
      processCode: serializer.fromJson<String>(json['processCode']),
      quantity: serializer.fromJson<int>(json['quantity']),
      rateApplied: serializer.fromJson<double>(json['rateApplied']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lotId': serializer.toJson<String>(lotId),
      'processCode': serializer.toJson<String>(processCode),
      'quantity': serializer.toJson<int>(quantity),
      'rateApplied': serializer.toJson<double>(rateApplied),
      'totalAmount': serializer.toJson<double>(totalAmount),
    };
  }

  WashingOrderItem copyWith({
    String? id,
    String? lotId,
    String? processCode,
    int? quantity,
    double? rateApplied,
    double? totalAmount,
  }) => WashingOrderItem(
    id: id ?? this.id,
    lotId: lotId ?? this.lotId,
    processCode: processCode ?? this.processCode,
    quantity: quantity ?? this.quantity,
    rateApplied: rateApplied ?? this.rateApplied,
    totalAmount: totalAmount ?? this.totalAmount,
  );
  WashingOrderItem copyWithCompanion(WashingOrderItemsCompanion data) {
    return WashingOrderItem(
      id: data.id.present ? data.id.value : this.id,
      lotId: data.lotId.present ? data.lotId.value : this.lotId,
      processCode: data.processCode.present
          ? data.processCode.value
          : this.processCode,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      rateApplied: data.rateApplied.present
          ? data.rateApplied.value
          : this.rateApplied,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WashingOrderItem(')
          ..write('id: $id, ')
          ..write('lotId: $lotId, ')
          ..write('processCode: $processCode, ')
          ..write('quantity: $quantity, ')
          ..write('rateApplied: $rateApplied, ')
          ..write('totalAmount: $totalAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, lotId, processCode, quantity, rateApplied, totalAmount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WashingOrderItem &&
          other.id == this.id &&
          other.lotId == this.lotId &&
          other.processCode == this.processCode &&
          other.quantity == this.quantity &&
          other.rateApplied == this.rateApplied &&
          other.totalAmount == this.totalAmount);
}

class WashingOrderItemsCompanion extends UpdateCompanion<WashingOrderItem> {
  final Value<String> id;
  final Value<String> lotId;
  final Value<String> processCode;
  final Value<int> quantity;
  final Value<double> rateApplied;
  final Value<double> totalAmount;
  final Value<int> rowid;
  const WashingOrderItemsCompanion({
    this.id = const Value.absent(),
    this.lotId = const Value.absent(),
    this.processCode = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rateApplied = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WashingOrderItemsCompanion.insert({
    required String id,
    required String lotId,
    required String processCode,
    required int quantity,
    required double rateApplied,
    required double totalAmount,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lotId = Value(lotId),
       processCode = Value(processCode),
       quantity = Value(quantity),
       rateApplied = Value(rateApplied),
       totalAmount = Value(totalAmount);
  static Insertable<WashingOrderItem> custom({
    Expression<String>? id,
    Expression<String>? lotId,
    Expression<String>? processCode,
    Expression<int>? quantity,
    Expression<double>? rateApplied,
    Expression<double>? totalAmount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lotId != null) 'lot_id': lotId,
      if (processCode != null) 'process_code': processCode,
      if (quantity != null) 'quantity': quantity,
      if (rateApplied != null) 'rate_applied': rateApplied,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WashingOrderItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? lotId,
    Value<String>? processCode,
    Value<int>? quantity,
    Value<double>? rateApplied,
    Value<double>? totalAmount,
    Value<int>? rowid,
  }) {
    return WashingOrderItemsCompanion(
      id: id ?? this.id,
      lotId: lotId ?? this.lotId,
      processCode: processCode ?? this.processCode,
      quantity: quantity ?? this.quantity,
      rateApplied: rateApplied ?? this.rateApplied,
      totalAmount: totalAmount ?? this.totalAmount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lotId.present) {
      map['lot_id'] = Variable<String>(lotId.value);
    }
    if (processCode.present) {
      map['process_code'] = Variable<String>(processCode.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rateApplied.present) {
      map['rate_applied'] = Variable<double>(rateApplied.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WashingOrderItemsCompanion(')
          ..write('id: $id, ')
          ..write('lotId: $lotId, ')
          ..write('processCode: $processCode, ')
          ..write('quantity: $quantity, ')
          ..write('rateApplied: $rateApplied, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderDispatchesTable extends OrderDispatches
    with TableInfo<$OrderDispatchesTable, OrderDispatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderDispatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES washing_orders (id)',
    ),
  );
  static const VerificationMeta _lotIdMeta = const VerificationMeta('lotId');
  @override
  late final GeneratedColumn<String> lotId = GeneratedColumn<String>(
    'lot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES order_lots (id)',
    ),
  );
  static const VerificationMeta _dispatchDateMeta = const VerificationMeta(
    'dispatchDate',
  );
  @override
  late final GeneratedColumn<int> dispatchDate = GeneratedColumn<int>(
    'dispatch_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivingFirmMeta = const VerificationMeta(
    'receivingFirm',
  );
  @override
  late final GeneratedColumn<String> receivingFirm = GeneratedColumn<String>(
    'receiving_firm',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challanNumberMeta = const VerificationMeta(
    'challanNumber',
  );
  @override
  late final GeneratedColumn<String> challanNumber = GeneratedColumn<String>(
    'challan_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gatePassSignatureMeta = const VerificationMeta(
    'gatePassSignature',
  );
  @override
  late final GeneratedColumn<String> gatePassSignature =
      GeneratedColumn<String>(
        'gate_pass_signature',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orderId,
    lotId,
    dispatchDate,
    receivingFirm,
    challanNumber,
    quantity,
    gatePassSignature,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_dispatches';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderDispatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('lot_id')) {
      context.handle(
        _lotIdMeta,
        lotId.isAcceptableOrUnknown(data['lot_id']!, _lotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lotIdMeta);
    }
    if (data.containsKey('dispatch_date')) {
      context.handle(
        _dispatchDateMeta,
        dispatchDate.isAcceptableOrUnknown(
          data['dispatch_date']!,
          _dispatchDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dispatchDateMeta);
    }
    if (data.containsKey('receiving_firm')) {
      context.handle(
        _receivingFirmMeta,
        receivingFirm.isAcceptableOrUnknown(
          data['receiving_firm']!,
          _receivingFirmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivingFirmMeta);
    }
    if (data.containsKey('challan_number')) {
      context.handle(
        _challanNumberMeta,
        challanNumber.isAcceptableOrUnknown(
          data['challan_number']!,
          _challanNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challanNumberMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('gate_pass_signature')) {
      context.handle(
        _gatePassSignatureMeta,
        gatePassSignature.isAcceptableOrUnknown(
          data['gate_pass_signature']!,
          _gatePassSignatureMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderDispatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderDispatch(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      lotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_id'],
      )!,
      dispatchDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dispatch_date'],
      )!,
      receivingFirm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receiving_firm'],
      )!,
      challanNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challan_number'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      gatePassSignature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gate_pass_signature'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $OrderDispatchesTable createAlias(String alias) {
    return $OrderDispatchesTable(attachedDatabase, alias);
  }
}

class OrderDispatch extends DataClass implements Insertable<OrderDispatch> {
  final String id;
  final String orderId;
  final String lotId;
  final int dispatchDate;
  final String receivingFirm;
  final String challanNumber;
  final int quantity;
  final String? gatePassSignature;
  final String? notes;
  const OrderDispatch({
    required this.id,
    required this.orderId,
    required this.lotId,
    required this.dispatchDate,
    required this.receivingFirm,
    required this.challanNumber,
    required this.quantity,
    this.gatePassSignature,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['order_id'] = Variable<String>(orderId);
    map['lot_id'] = Variable<String>(lotId);
    map['dispatch_date'] = Variable<int>(dispatchDate);
    map['receiving_firm'] = Variable<String>(receivingFirm);
    map['challan_number'] = Variable<String>(challanNumber);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || gatePassSignature != null) {
      map['gate_pass_signature'] = Variable<String>(gatePassSignature);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  OrderDispatchesCompanion toCompanion(bool nullToAbsent) {
    return OrderDispatchesCompanion(
      id: Value(id),
      orderId: Value(orderId),
      lotId: Value(lotId),
      dispatchDate: Value(dispatchDate),
      receivingFirm: Value(receivingFirm),
      challanNumber: Value(challanNumber),
      quantity: Value(quantity),
      gatePassSignature: gatePassSignature == null && nullToAbsent
          ? const Value.absent()
          : Value(gatePassSignature),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory OrderDispatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderDispatch(
      id: serializer.fromJson<String>(json['id']),
      orderId: serializer.fromJson<String>(json['orderId']),
      lotId: serializer.fromJson<String>(json['lotId']),
      dispatchDate: serializer.fromJson<int>(json['dispatchDate']),
      receivingFirm: serializer.fromJson<String>(json['receivingFirm']),
      challanNumber: serializer.fromJson<String>(json['challanNumber']),
      quantity: serializer.fromJson<int>(json['quantity']),
      gatePassSignature: serializer.fromJson<String?>(
        json['gatePassSignature'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderId': serializer.toJson<String>(orderId),
      'lotId': serializer.toJson<String>(lotId),
      'dispatchDate': serializer.toJson<int>(dispatchDate),
      'receivingFirm': serializer.toJson<String>(receivingFirm),
      'challanNumber': serializer.toJson<String>(challanNumber),
      'quantity': serializer.toJson<int>(quantity),
      'gatePassSignature': serializer.toJson<String?>(gatePassSignature),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  OrderDispatch copyWith({
    String? id,
    String? orderId,
    String? lotId,
    int? dispatchDate,
    String? receivingFirm,
    String? challanNumber,
    int? quantity,
    Value<String?> gatePassSignature = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => OrderDispatch(
    id: id ?? this.id,
    orderId: orderId ?? this.orderId,
    lotId: lotId ?? this.lotId,
    dispatchDate: dispatchDate ?? this.dispatchDate,
    receivingFirm: receivingFirm ?? this.receivingFirm,
    challanNumber: challanNumber ?? this.challanNumber,
    quantity: quantity ?? this.quantity,
    gatePassSignature: gatePassSignature.present
        ? gatePassSignature.value
        : this.gatePassSignature,
    notes: notes.present ? notes.value : this.notes,
  );
  OrderDispatch copyWithCompanion(OrderDispatchesCompanion data) {
    return OrderDispatch(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      lotId: data.lotId.present ? data.lotId.value : this.lotId,
      dispatchDate: data.dispatchDate.present
          ? data.dispatchDate.value
          : this.dispatchDate,
      receivingFirm: data.receivingFirm.present
          ? data.receivingFirm.value
          : this.receivingFirm,
      challanNumber: data.challanNumber.present
          ? data.challanNumber.value
          : this.challanNumber,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      gatePassSignature: data.gatePassSignature.present
          ? data.gatePassSignature.value
          : this.gatePassSignature,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderDispatch(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('lotId: $lotId, ')
          ..write('dispatchDate: $dispatchDate, ')
          ..write('receivingFirm: $receivingFirm, ')
          ..write('challanNumber: $challanNumber, ')
          ..write('quantity: $quantity, ')
          ..write('gatePassSignature: $gatePassSignature, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orderId,
    lotId,
    dispatchDate,
    receivingFirm,
    challanNumber,
    quantity,
    gatePassSignature,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderDispatch &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.lotId == this.lotId &&
          other.dispatchDate == this.dispatchDate &&
          other.receivingFirm == this.receivingFirm &&
          other.challanNumber == this.challanNumber &&
          other.quantity == this.quantity &&
          other.gatePassSignature == this.gatePassSignature &&
          other.notes == this.notes);
}

class OrderDispatchesCompanion extends UpdateCompanion<OrderDispatch> {
  final Value<String> id;
  final Value<String> orderId;
  final Value<String> lotId;
  final Value<int> dispatchDate;
  final Value<String> receivingFirm;
  final Value<String> challanNumber;
  final Value<int> quantity;
  final Value<String?> gatePassSignature;
  final Value<String?> notes;
  final Value<int> rowid;
  const OrderDispatchesCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.lotId = const Value.absent(),
    this.dispatchDate = const Value.absent(),
    this.receivingFirm = const Value.absent(),
    this.challanNumber = const Value.absent(),
    this.quantity = const Value.absent(),
    this.gatePassSignature = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderDispatchesCompanion.insert({
    required String id,
    required String orderId,
    required String lotId,
    required int dispatchDate,
    required String receivingFirm,
    required String challanNumber,
    required int quantity,
    this.gatePassSignature = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orderId = Value(orderId),
       lotId = Value(lotId),
       dispatchDate = Value(dispatchDate),
       receivingFirm = Value(receivingFirm),
       challanNumber = Value(challanNumber),
       quantity = Value(quantity);
  static Insertable<OrderDispatch> custom({
    Expression<String>? id,
    Expression<String>? orderId,
    Expression<String>? lotId,
    Expression<int>? dispatchDate,
    Expression<String>? receivingFirm,
    Expression<String>? challanNumber,
    Expression<int>? quantity,
    Expression<String>? gatePassSignature,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (lotId != null) 'lot_id': lotId,
      if (dispatchDate != null) 'dispatch_date': dispatchDate,
      if (receivingFirm != null) 'receiving_firm': receivingFirm,
      if (challanNumber != null) 'challan_number': challanNumber,
      if (quantity != null) 'quantity': quantity,
      if (gatePassSignature != null) 'gate_pass_signature': gatePassSignature,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderDispatchesCompanion copyWith({
    Value<String>? id,
    Value<String>? orderId,
    Value<String>? lotId,
    Value<int>? dispatchDate,
    Value<String>? receivingFirm,
    Value<String>? challanNumber,
    Value<int>? quantity,
    Value<String?>? gatePassSignature,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return OrderDispatchesCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      lotId: lotId ?? this.lotId,
      dispatchDate: dispatchDate ?? this.dispatchDate,
      receivingFirm: receivingFirm ?? this.receivingFirm,
      challanNumber: challanNumber ?? this.challanNumber,
      quantity: quantity ?? this.quantity,
      gatePassSignature: gatePassSignature ?? this.gatePassSignature,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (lotId.present) {
      map['lot_id'] = Variable<String>(lotId.value);
    }
    if (dispatchDate.present) {
      map['dispatch_date'] = Variable<int>(dispatchDate.value);
    }
    if (receivingFirm.present) {
      map['receiving_firm'] = Variable<String>(receivingFirm.value);
    }
    if (challanNumber.present) {
      map['challan_number'] = Variable<String>(challanNumber.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (gatePassSignature.present) {
      map['gate_pass_signature'] = Variable<String>(gatePassSignature.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderDispatchesCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('lotId: $lotId, ')
          ..write('dispatchDate: $dispatchDate, ')
          ..write('receivingFirm: $receivingFirm, ')
          ..write('challanNumber: $challanNumber, ')
          ..write('quantity: $quantity, ')
          ..write('gatePassSignature: $gatePassSignature, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvoicesTable extends Invoices with TableInfo<$InvoicesTable, Invoice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceNumberMeta = const VerificationMeta(
    'invoiceNumber',
  );
  @override
  late final GeneratedColumn<String> invoiceNumber = GeneratedColumn<String>(
    'invoice_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES washing_orders (id)',
    ),
  );
  static const VerificationMeta _invoiceDateMeta = const VerificationMeta(
    'invoiceDate',
  );
  @override
  late final GeneratedColumn<int> invoiceDate = GeneratedColumn<int>(
    'invoice_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountAmountMeta = const VerificationMeta(
    'discountAmount',
  );
  @override
  late final GeneratedColumn<double> discountAmount = GeneratedColumn<double>(
    'discount_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _taxAmountMeta = const VerificationMeta(
    'taxAmount',
  );
  @override
  late final GeneratedColumn<double> taxAmount = GeneratedColumn<double>(
    'tax_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _finalTotalMeta = const VerificationMeta(
    'finalTotal',
  );
  @override
  late final GeneratedColumn<double> finalTotal = GeneratedColumn<double>(
    'final_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challanNumberMeta = const VerificationMeta(
    'challanNumber',
  );
  @override
  late final GeneratedColumn<String> challanNumber = GeneratedColumn<String>(
    'challan_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    invoiceNumber,
    customerId,
    orderId,
    invoiceDate,
    subtotal,
    discountAmount,
    taxAmount,
    finalTotal,
    challanNumber,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoices';
  @override
  VerificationContext validateIntegrity(
    Insertable<Invoice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('invoice_number')) {
      context.handle(
        _invoiceNumberMeta,
        invoiceNumber.isAcceptableOrUnknown(
          data['invoice_number']!,
          _invoiceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invoiceNumberMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('invoice_date')) {
      context.handle(
        _invoiceDateMeta,
        invoiceDate.isAcceptableOrUnknown(
          data['invoice_date']!,
          _invoiceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invoiceDateMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('discount_amount')) {
      context.handle(
        _discountAmountMeta,
        discountAmount.isAcceptableOrUnknown(
          data['discount_amount']!,
          _discountAmountMeta,
        ),
      );
    }
    if (data.containsKey('tax_amount')) {
      context.handle(
        _taxAmountMeta,
        taxAmount.isAcceptableOrUnknown(data['tax_amount']!, _taxAmountMeta),
      );
    }
    if (data.containsKey('final_total')) {
      context.handle(
        _finalTotalMeta,
        finalTotal.isAcceptableOrUnknown(data['final_total']!, _finalTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_finalTotalMeta);
    }
    if (data.containsKey('challan_number')) {
      context.handle(
        _challanNumberMeta,
        challanNumber.isAcceptableOrUnknown(
          data['challan_number']!,
          _challanNumberMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Invoice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Invoice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      invoiceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_number'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      invoiceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invoice_date'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}subtotal'],
      )!,
      discountAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_amount'],
      )!,
      taxAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax_amount'],
      )!,
      finalTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}final_total'],
      )!,
      challanNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challan_number'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $InvoicesTable createAlias(String alias) {
    return $InvoicesTable(attachedDatabase, alias);
  }
}

class Invoice extends DataClass implements Insertable<Invoice> {
  final String id;
  final String invoiceNumber;
  final String customerId;
  final String orderId;
  final int invoiceDate;
  final double subtotal;
  final double discountAmount;
  final double taxAmount;
  final double finalTotal;
  final String? challanNumber;
  final String status;
  const Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.customerId,
    required this.orderId,
    required this.invoiceDate,
    required this.subtotal,
    required this.discountAmount,
    required this.taxAmount,
    required this.finalTotal,
    this.challanNumber,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['invoice_number'] = Variable<String>(invoiceNumber);
    map['customer_id'] = Variable<String>(customerId);
    map['order_id'] = Variable<String>(orderId);
    map['invoice_date'] = Variable<int>(invoiceDate);
    map['subtotal'] = Variable<double>(subtotal);
    map['discount_amount'] = Variable<double>(discountAmount);
    map['tax_amount'] = Variable<double>(taxAmount);
    map['final_total'] = Variable<double>(finalTotal);
    if (!nullToAbsent || challanNumber != null) {
      map['challan_number'] = Variable<String>(challanNumber);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  InvoicesCompanion toCompanion(bool nullToAbsent) {
    return InvoicesCompanion(
      id: Value(id),
      invoiceNumber: Value(invoiceNumber),
      customerId: Value(customerId),
      orderId: Value(orderId),
      invoiceDate: Value(invoiceDate),
      subtotal: Value(subtotal),
      discountAmount: Value(discountAmount),
      taxAmount: Value(taxAmount),
      finalTotal: Value(finalTotal),
      challanNumber: challanNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(challanNumber),
      status: Value(status),
    );
  }

  factory Invoice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Invoice(
      id: serializer.fromJson<String>(json['id']),
      invoiceNumber: serializer.fromJson<String>(json['invoiceNumber']),
      customerId: serializer.fromJson<String>(json['customerId']),
      orderId: serializer.fromJson<String>(json['orderId']),
      invoiceDate: serializer.fromJson<int>(json['invoiceDate']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
      discountAmount: serializer.fromJson<double>(json['discountAmount']),
      taxAmount: serializer.fromJson<double>(json['taxAmount']),
      finalTotal: serializer.fromJson<double>(json['finalTotal']),
      challanNumber: serializer.fromJson<String?>(json['challanNumber']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'invoiceNumber': serializer.toJson<String>(invoiceNumber),
      'customerId': serializer.toJson<String>(customerId),
      'orderId': serializer.toJson<String>(orderId),
      'invoiceDate': serializer.toJson<int>(invoiceDate),
      'subtotal': serializer.toJson<double>(subtotal),
      'discountAmount': serializer.toJson<double>(discountAmount),
      'taxAmount': serializer.toJson<double>(taxAmount),
      'finalTotal': serializer.toJson<double>(finalTotal),
      'challanNumber': serializer.toJson<String?>(challanNumber),
      'status': serializer.toJson<String>(status),
    };
  }

  Invoice copyWith({
    String? id,
    String? invoiceNumber,
    String? customerId,
    String? orderId,
    int? invoiceDate,
    double? subtotal,
    double? discountAmount,
    double? taxAmount,
    double? finalTotal,
    Value<String?> challanNumber = const Value.absent(),
    String? status,
  }) => Invoice(
    id: id ?? this.id,
    invoiceNumber: invoiceNumber ?? this.invoiceNumber,
    customerId: customerId ?? this.customerId,
    orderId: orderId ?? this.orderId,
    invoiceDate: invoiceDate ?? this.invoiceDate,
    subtotal: subtotal ?? this.subtotal,
    discountAmount: discountAmount ?? this.discountAmount,
    taxAmount: taxAmount ?? this.taxAmount,
    finalTotal: finalTotal ?? this.finalTotal,
    challanNumber: challanNumber.present
        ? challanNumber.value
        : this.challanNumber,
    status: status ?? this.status,
  );
  Invoice copyWithCompanion(InvoicesCompanion data) {
    return Invoice(
      id: data.id.present ? data.id.value : this.id,
      invoiceNumber: data.invoiceNumber.present
          ? data.invoiceNumber.value
          : this.invoiceNumber,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      invoiceDate: data.invoiceDate.present
          ? data.invoiceDate.value
          : this.invoiceDate,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      discountAmount: data.discountAmount.present
          ? data.discountAmount.value
          : this.discountAmount,
      taxAmount: data.taxAmount.present ? data.taxAmount.value : this.taxAmount,
      finalTotal: data.finalTotal.present
          ? data.finalTotal.value
          : this.finalTotal,
      challanNumber: data.challanNumber.present
          ? data.challanNumber.value
          : this.challanNumber,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Invoice(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('customerId: $customerId, ')
          ..write('orderId: $orderId, ')
          ..write('invoiceDate: $invoiceDate, ')
          ..write('subtotal: $subtotal, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('finalTotal: $finalTotal, ')
          ..write('challanNumber: $challanNumber, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    invoiceNumber,
    customerId,
    orderId,
    invoiceDate,
    subtotal,
    discountAmount,
    taxAmount,
    finalTotal,
    challanNumber,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Invoice &&
          other.id == this.id &&
          other.invoiceNumber == this.invoiceNumber &&
          other.customerId == this.customerId &&
          other.orderId == this.orderId &&
          other.invoiceDate == this.invoiceDate &&
          other.subtotal == this.subtotal &&
          other.discountAmount == this.discountAmount &&
          other.taxAmount == this.taxAmount &&
          other.finalTotal == this.finalTotal &&
          other.challanNumber == this.challanNumber &&
          other.status == this.status);
}

class InvoicesCompanion extends UpdateCompanion<Invoice> {
  final Value<String> id;
  final Value<String> invoiceNumber;
  final Value<String> customerId;
  final Value<String> orderId;
  final Value<int> invoiceDate;
  final Value<double> subtotal;
  final Value<double> discountAmount;
  final Value<double> taxAmount;
  final Value<double> finalTotal;
  final Value<String?> challanNumber;
  final Value<String> status;
  final Value<int> rowid;
  const InvoicesCompanion({
    this.id = const Value.absent(),
    this.invoiceNumber = const Value.absent(),
    this.customerId = const Value.absent(),
    this.orderId = const Value.absent(),
    this.invoiceDate = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.taxAmount = const Value.absent(),
    this.finalTotal = const Value.absent(),
    this.challanNumber = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvoicesCompanion.insert({
    required String id,
    required String invoiceNumber,
    required String customerId,
    required String orderId,
    required int invoiceDate,
    required double subtotal,
    this.discountAmount = const Value.absent(),
    this.taxAmount = const Value.absent(),
    required double finalTotal,
    this.challanNumber = const Value.absent(),
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       invoiceNumber = Value(invoiceNumber),
       customerId = Value(customerId),
       orderId = Value(orderId),
       invoiceDate = Value(invoiceDate),
       subtotal = Value(subtotal),
       finalTotal = Value(finalTotal),
       status = Value(status);
  static Insertable<Invoice> custom({
    Expression<String>? id,
    Expression<String>? invoiceNumber,
    Expression<String>? customerId,
    Expression<String>? orderId,
    Expression<int>? invoiceDate,
    Expression<double>? subtotal,
    Expression<double>? discountAmount,
    Expression<double>? taxAmount,
    Expression<double>? finalTotal,
    Expression<String>? challanNumber,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoiceNumber != null) 'invoice_number': invoiceNumber,
      if (customerId != null) 'customer_id': customerId,
      if (orderId != null) 'order_id': orderId,
      if (invoiceDate != null) 'invoice_date': invoiceDate,
      if (subtotal != null) 'subtotal': subtotal,
      if (discountAmount != null) 'discount_amount': discountAmount,
      if (taxAmount != null) 'tax_amount': taxAmount,
      if (finalTotal != null) 'final_total': finalTotal,
      if (challanNumber != null) 'challan_number': challanNumber,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvoicesCompanion copyWith({
    Value<String>? id,
    Value<String>? invoiceNumber,
    Value<String>? customerId,
    Value<String>? orderId,
    Value<int>? invoiceDate,
    Value<double>? subtotal,
    Value<double>? discountAmount,
    Value<double>? taxAmount,
    Value<double>? finalTotal,
    Value<String?>? challanNumber,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return InvoicesCompanion(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      customerId: customerId ?? this.customerId,
      orderId: orderId ?? this.orderId,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      subtotal: subtotal ?? this.subtotal,
      discountAmount: discountAmount ?? this.discountAmount,
      taxAmount: taxAmount ?? this.taxAmount,
      finalTotal: finalTotal ?? this.finalTotal,
      challanNumber: challanNumber ?? this.challanNumber,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (invoiceNumber.present) {
      map['invoice_number'] = Variable<String>(invoiceNumber.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (invoiceDate.present) {
      map['invoice_date'] = Variable<int>(invoiceDate.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    if (discountAmount.present) {
      map['discount_amount'] = Variable<double>(discountAmount.value);
    }
    if (taxAmount.present) {
      map['tax_amount'] = Variable<double>(taxAmount.value);
    }
    if (finalTotal.present) {
      map['final_total'] = Variable<double>(finalTotal.value);
    }
    if (challanNumber.present) {
      map['challan_number'] = Variable<String>(challanNumber.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoicesCompanion(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('customerId: $customerId, ')
          ..write('orderId: $orderId, ')
          ..write('invoiceDate: $invoiceDate, ')
          ..write('subtotal: $subtotal, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('finalTotal: $finalTotal, ')
          ..write('challanNumber: $challanNumber, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomerTransactionsTable extends CustomerTransactions
    with TableInfo<$CustomerTransactionsTable, CustomerTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<int> transactionDate = GeneratedColumn<int>(
    'transaction_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceIdMeta = const VerificationMeta(
    'referenceId',
  );
  @override
  late final GeneratedColumn<String> referenceId = GeneratedColumn<String>(
    'reference_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _debitAmountMeta = const VerificationMeta(
    'debitAmount',
  );
  @override
  late final GeneratedColumn<double> debitAmount = GeneratedColumn<double>(
    'debit_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<double> creditAmount = GeneratedColumn<double>(
    'credit_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _balanceAfterMeta = const VerificationMeta(
    'balanceAfter',
  );
  @override
  late final GeneratedColumn<double> balanceAfter = GeneratedColumn<double>(
    'balance_after',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerId,
    transactionDate,
    transactionType,
    referenceId,
    debitAmount,
    creditAmount,
    balanceAfter,
    paymentMode,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('reference_id')) {
      context.handle(
        _referenceIdMeta,
        referenceId.isAcceptableOrUnknown(
          data['reference_id']!,
          _referenceIdMeta,
        ),
      );
    }
    if (data.containsKey('debit_amount')) {
      context.handle(
        _debitAmountMeta,
        debitAmount.isAcceptableOrUnknown(
          data['debit_amount']!,
          _debitAmountMeta,
        ),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('balance_after')) {
      context.handle(
        _balanceAfterMeta,
        balanceAfter.isAcceptableOrUnknown(
          data['balance_after']!,
          _balanceAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balanceAfterMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomerTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaction_date'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      referenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_id'],
      ),
      debitAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}debit_amount'],
      )!,
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_amount'],
      )!,
      balanceAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_after'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CustomerTransactionsTable createAlias(String alias) {
    return $CustomerTransactionsTable(attachedDatabase, alias);
  }
}

class CustomerTransaction extends DataClass
    implements Insertable<CustomerTransaction> {
  final String id;
  final String customerId;
  final int transactionDate;
  final String transactionType;
  final String? referenceId;
  final double debitAmount;
  final double creditAmount;
  final double balanceAfter;
  final String? paymentMode;
  final String? notes;
  const CustomerTransaction({
    required this.id,
    required this.customerId,
    required this.transactionDate,
    required this.transactionType,
    this.referenceId,
    required this.debitAmount,
    required this.creditAmount,
    required this.balanceAfter,
    this.paymentMode,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['customer_id'] = Variable<String>(customerId);
    map['transaction_date'] = Variable<int>(transactionDate);
    map['transaction_type'] = Variable<String>(transactionType);
    if (!nullToAbsent || referenceId != null) {
      map['reference_id'] = Variable<String>(referenceId);
    }
    map['debit_amount'] = Variable<double>(debitAmount);
    map['credit_amount'] = Variable<double>(creditAmount);
    map['balance_after'] = Variable<double>(balanceAfter);
    if (!nullToAbsent || paymentMode != null) {
      map['payment_mode'] = Variable<String>(paymentMode);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CustomerTransactionsCompanion toCompanion(bool nullToAbsent) {
    return CustomerTransactionsCompanion(
      id: Value(id),
      customerId: Value(customerId),
      transactionDate: Value(transactionDate),
      transactionType: Value(transactionType),
      referenceId: referenceId == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceId),
      debitAmount: Value(debitAmount),
      creditAmount: Value(creditAmount),
      balanceAfter: Value(balanceAfter),
      paymentMode: paymentMode == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMode),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory CustomerTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerTransaction(
      id: serializer.fromJson<String>(json['id']),
      customerId: serializer.fromJson<String>(json['customerId']),
      transactionDate: serializer.fromJson<int>(json['transactionDate']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      referenceId: serializer.fromJson<String?>(json['referenceId']),
      debitAmount: serializer.fromJson<double>(json['debitAmount']),
      creditAmount: serializer.fromJson<double>(json['creditAmount']),
      balanceAfter: serializer.fromJson<double>(json['balanceAfter']),
      paymentMode: serializer.fromJson<String?>(json['paymentMode']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'customerId': serializer.toJson<String>(customerId),
      'transactionDate': serializer.toJson<int>(transactionDate),
      'transactionType': serializer.toJson<String>(transactionType),
      'referenceId': serializer.toJson<String?>(referenceId),
      'debitAmount': serializer.toJson<double>(debitAmount),
      'creditAmount': serializer.toJson<double>(creditAmount),
      'balanceAfter': serializer.toJson<double>(balanceAfter),
      'paymentMode': serializer.toJson<String?>(paymentMode),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  CustomerTransaction copyWith({
    String? id,
    String? customerId,
    int? transactionDate,
    String? transactionType,
    Value<String?> referenceId = const Value.absent(),
    double? debitAmount,
    double? creditAmount,
    double? balanceAfter,
    Value<String?> paymentMode = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => CustomerTransaction(
    id: id ?? this.id,
    customerId: customerId ?? this.customerId,
    transactionDate: transactionDate ?? this.transactionDate,
    transactionType: transactionType ?? this.transactionType,
    referenceId: referenceId.present ? referenceId.value : this.referenceId,
    debitAmount: debitAmount ?? this.debitAmount,
    creditAmount: creditAmount ?? this.creditAmount,
    balanceAfter: balanceAfter ?? this.balanceAfter,
    paymentMode: paymentMode.present ? paymentMode.value : this.paymentMode,
    notes: notes.present ? notes.value : this.notes,
  );
  CustomerTransaction copyWithCompanion(CustomerTransactionsCompanion data) {
    return CustomerTransaction(
      id: data.id.present ? data.id.value : this.id,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      referenceId: data.referenceId.present
          ? data.referenceId.value
          : this.referenceId,
      debitAmount: data.debitAmount.present
          ? data.debitAmount.value
          : this.debitAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerTransaction(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('transactionType: $transactionType, ')
          ..write('referenceId: $referenceId, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerId,
    transactionDate,
    transactionType,
    referenceId,
    debitAmount,
    creditAmount,
    balanceAfter,
    paymentMode,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerTransaction &&
          other.id == this.id &&
          other.customerId == this.customerId &&
          other.transactionDate == this.transactionDate &&
          other.transactionType == this.transactionType &&
          other.referenceId == this.referenceId &&
          other.debitAmount == this.debitAmount &&
          other.creditAmount == this.creditAmount &&
          other.balanceAfter == this.balanceAfter &&
          other.paymentMode == this.paymentMode &&
          other.notes == this.notes);
}

class CustomerTransactionsCompanion
    extends UpdateCompanion<CustomerTransaction> {
  final Value<String> id;
  final Value<String> customerId;
  final Value<int> transactionDate;
  final Value<String> transactionType;
  final Value<String?> referenceId;
  final Value<double> debitAmount;
  final Value<double> creditAmount;
  final Value<double> balanceAfter;
  final Value<String?> paymentMode;
  final Value<String?> notes;
  final Value<int> rowid;
  const CustomerTransactionsCompanion({
    this.id = const Value.absent(),
    this.customerId = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.referenceId = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomerTransactionsCompanion.insert({
    required String id,
    required String customerId,
    required int transactionDate,
    required String transactionType,
    this.referenceId = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    required double balanceAfter,
    this.paymentMode = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       customerId = Value(customerId),
       transactionDate = Value(transactionDate),
       transactionType = Value(transactionType),
       balanceAfter = Value(balanceAfter);
  static Insertable<CustomerTransaction> custom({
    Expression<String>? id,
    Expression<String>? customerId,
    Expression<int>? transactionDate,
    Expression<String>? transactionType,
    Expression<String>? referenceId,
    Expression<double>? debitAmount,
    Expression<double>? creditAmount,
    Expression<double>? balanceAfter,
    Expression<String>? paymentMode,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerId != null) 'customer_id': customerId,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (transactionType != null) 'transaction_type': transactionType,
      if (referenceId != null) 'reference_id': referenceId,
      if (debitAmount != null) 'debit_amount': debitAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomerTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? customerId,
    Value<int>? transactionDate,
    Value<String>? transactionType,
    Value<String?>? referenceId,
    Value<double>? debitAmount,
    Value<double>? creditAmount,
    Value<double>? balanceAfter,
    Value<String?>? paymentMode,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CustomerTransactionsCompanion(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      transactionDate: transactionDate ?? this.transactionDate,
      transactionType: transactionType ?? this.transactionType,
      referenceId: referenceId ?? this.referenceId,
      debitAmount: debitAmount ?? this.debitAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      paymentMode: paymentMode ?? this.paymentMode,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<int>(transactionDate.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (referenceId.present) {
      map['reference_id'] = Variable<String>(referenceId.value);
    }
    if (debitAmount.present) {
      map['debit_amount'] = Variable<double>(debitAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<double>(creditAmount.value);
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<double>(balanceAfter.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('transactionType: $transactionType, ')
          ..write('referenceId: $referenceId, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VendorsTable extends Vendors with TableInfo<$VendorsTable, Vendor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VendorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vendorNameMeta = const VerificationMeta(
    'vendorName',
  );
  @override
  late final GeneratedColumn<String> vendorName = GeneratedColumn<String>(
    'vendor_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mobileNumberMeta = const VerificationMeta(
    'mobileNumber',
  );
  @override
  late final GeneratedColumn<String> mobileNumber = GeneratedColumn<String>(
    'mobile_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gstNumberMeta = const VerificationMeta(
    'gstNumber',
  );
  @override
  late final GeneratedColumn<String> gstNumber = GeneratedColumn<String>(
    'gst_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openingBalanceMeta = const VerificationMeta(
    'openingBalance',
  );
  @override
  late final GeneratedColumn<double> openingBalance = GeneratedColumn<double>(
    'opening_balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vendorName,
    mobileNumber,
    gstNumber,
    openingBalance,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vendors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vendor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vendor_name')) {
      context.handle(
        _vendorNameMeta,
        vendorName.isAcceptableOrUnknown(data['vendor_name']!, _vendorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorNameMeta);
    }
    if (data.containsKey('mobile_number')) {
      context.handle(
        _mobileNumberMeta,
        mobileNumber.isAcceptableOrUnknown(
          data['mobile_number']!,
          _mobileNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mobileNumberMeta);
    }
    if (data.containsKey('gst_number')) {
      context.handle(
        _gstNumberMeta,
        gstNumber.isAcceptableOrUnknown(data['gst_number']!, _gstNumberMeta),
      );
    }
    if (data.containsKey('opening_balance')) {
      context.handle(
        _openingBalanceMeta,
        openingBalance.isAcceptableOrUnknown(
          data['opening_balance']!,
          _openingBalanceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vendor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vendor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vendorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_name'],
      )!,
      mobileNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile_number'],
      )!,
      gstNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gst_number'],
      ),
      openingBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}opening_balance'],
      )!,
    );
  }

  @override
  $VendorsTable createAlias(String alias) {
    return $VendorsTable(attachedDatabase, alias);
  }
}

class Vendor extends DataClass implements Insertable<Vendor> {
  final String id;
  final String vendorName;
  final String mobileNumber;
  final String? gstNumber;
  final double openingBalance;
  const Vendor({
    required this.id,
    required this.vendorName,
    required this.mobileNumber,
    this.gstNumber,
    required this.openingBalance,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vendor_name'] = Variable<String>(vendorName);
    map['mobile_number'] = Variable<String>(mobileNumber);
    if (!nullToAbsent || gstNumber != null) {
      map['gst_number'] = Variable<String>(gstNumber);
    }
    map['opening_balance'] = Variable<double>(openingBalance);
    return map;
  }

  VendorsCompanion toCompanion(bool nullToAbsent) {
    return VendorsCompanion(
      id: Value(id),
      vendorName: Value(vendorName),
      mobileNumber: Value(mobileNumber),
      gstNumber: gstNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(gstNumber),
      openingBalance: Value(openingBalance),
    );
  }

  factory Vendor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vendor(
      id: serializer.fromJson<String>(json['id']),
      vendorName: serializer.fromJson<String>(json['vendorName']),
      mobileNumber: serializer.fromJson<String>(json['mobileNumber']),
      gstNumber: serializer.fromJson<String?>(json['gstNumber']),
      openingBalance: serializer.fromJson<double>(json['openingBalance']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vendorName': serializer.toJson<String>(vendorName),
      'mobileNumber': serializer.toJson<String>(mobileNumber),
      'gstNumber': serializer.toJson<String?>(gstNumber),
      'openingBalance': serializer.toJson<double>(openingBalance),
    };
  }

  Vendor copyWith({
    String? id,
    String? vendorName,
    String? mobileNumber,
    Value<String?> gstNumber = const Value.absent(),
    double? openingBalance,
  }) => Vendor(
    id: id ?? this.id,
    vendorName: vendorName ?? this.vendorName,
    mobileNumber: mobileNumber ?? this.mobileNumber,
    gstNumber: gstNumber.present ? gstNumber.value : this.gstNumber,
    openingBalance: openingBalance ?? this.openingBalance,
  );
  Vendor copyWithCompanion(VendorsCompanion data) {
    return Vendor(
      id: data.id.present ? data.id.value : this.id,
      vendorName: data.vendorName.present
          ? data.vendorName.value
          : this.vendorName,
      mobileNumber: data.mobileNumber.present
          ? data.mobileNumber.value
          : this.mobileNumber,
      gstNumber: data.gstNumber.present ? data.gstNumber.value : this.gstNumber,
      openingBalance: data.openingBalance.present
          ? data.openingBalance.value
          : this.openingBalance,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vendor(')
          ..write('id: $id, ')
          ..write('vendorName: $vendorName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('openingBalance: $openingBalance')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, vendorName, mobileNumber, gstNumber, openingBalance);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vendor &&
          other.id == this.id &&
          other.vendorName == this.vendorName &&
          other.mobileNumber == this.mobileNumber &&
          other.gstNumber == this.gstNumber &&
          other.openingBalance == this.openingBalance);
}

class VendorsCompanion extends UpdateCompanion<Vendor> {
  final Value<String> id;
  final Value<String> vendorName;
  final Value<String> mobileNumber;
  final Value<String?> gstNumber;
  final Value<double> openingBalance;
  final Value<int> rowid;
  const VendorsCompanion({
    this.id = const Value.absent(),
    this.vendorName = const Value.absent(),
    this.mobileNumber = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.openingBalance = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VendorsCompanion.insert({
    required String id,
    required String vendorName,
    required String mobileNumber,
    this.gstNumber = const Value.absent(),
    this.openingBalance = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vendorName = Value(vendorName),
       mobileNumber = Value(mobileNumber);
  static Insertable<Vendor> custom({
    Expression<String>? id,
    Expression<String>? vendorName,
    Expression<String>? mobileNumber,
    Expression<String>? gstNumber,
    Expression<double>? openingBalance,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vendorName != null) 'vendor_name': vendorName,
      if (mobileNumber != null) 'mobile_number': mobileNumber,
      if (gstNumber != null) 'gst_number': gstNumber,
      if (openingBalance != null) 'opening_balance': openingBalance,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VendorsCompanion copyWith({
    Value<String>? id,
    Value<String>? vendorName,
    Value<String>? mobileNumber,
    Value<String?>? gstNumber,
    Value<double>? openingBalance,
    Value<int>? rowid,
  }) {
    return VendorsCompanion(
      id: id ?? this.id,
      vendorName: vendorName ?? this.vendorName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      gstNumber: gstNumber ?? this.gstNumber,
      openingBalance: openingBalance ?? this.openingBalance,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vendorName.present) {
      map['vendor_name'] = Variable<String>(vendorName.value);
    }
    if (mobileNumber.present) {
      map['mobile_number'] = Variable<String>(mobileNumber.value);
    }
    if (gstNumber.present) {
      map['gst_number'] = Variable<String>(gstNumber.value);
    }
    if (openingBalance.present) {
      map['opening_balance'] = Variable<double>(openingBalance.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VendorsCompanion(')
          ..write('id: $id, ')
          ..write('vendorName: $vendorName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('openingBalance: $openingBalance, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VendorTransactionsTable extends VendorTransactions
    with TableInfo<$VendorTransactionsTable, VendorTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VendorTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<int> transactionDate = GeneratedColumn<int>(
    'transaction_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceIdMeta = const VerificationMeta(
    'referenceId',
  );
  @override
  late final GeneratedColumn<String> referenceId = GeneratedColumn<String>(
    'reference_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _debitAmountMeta = const VerificationMeta(
    'debitAmount',
  );
  @override
  late final GeneratedColumn<double> debitAmount = GeneratedColumn<double>(
    'debit_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<double> creditAmount = GeneratedColumn<double>(
    'credit_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _balanceAfterMeta = const VerificationMeta(
    'balanceAfter',
  );
  @override
  late final GeneratedColumn<double> balanceAfter = GeneratedColumn<double>(
    'balance_after',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vendorId,
    transactionDate,
    transactionType,
    referenceId,
    debitAmount,
    creditAmount,
    balanceAfter,
    paymentMode,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vendor_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<VendorTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorIdMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('reference_id')) {
      context.handle(
        _referenceIdMeta,
        referenceId.isAcceptableOrUnknown(
          data['reference_id']!,
          _referenceIdMeta,
        ),
      );
    }
    if (data.containsKey('debit_amount')) {
      context.handle(
        _debitAmountMeta,
        debitAmount.isAcceptableOrUnknown(
          data['debit_amount']!,
          _debitAmountMeta,
        ),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('balance_after')) {
      context.handle(
        _balanceAfterMeta,
        balanceAfter.isAcceptableOrUnknown(
          data['balance_after']!,
          _balanceAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balanceAfterMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VendorTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VendorTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaction_date'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      referenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_id'],
      ),
      debitAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}debit_amount'],
      )!,
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_amount'],
      )!,
      balanceAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_after'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $VendorTransactionsTable createAlias(String alias) {
    return $VendorTransactionsTable(attachedDatabase, alias);
  }
}

class VendorTransaction extends DataClass
    implements Insertable<VendorTransaction> {
  final String id;
  final String vendorId;
  final int transactionDate;
  final String transactionType;
  final String? referenceId;
  final double debitAmount;
  final double creditAmount;
  final double balanceAfter;
  final String? paymentMode;
  final String? notes;
  const VendorTransaction({
    required this.id,
    required this.vendorId,
    required this.transactionDate,
    required this.transactionType,
    this.referenceId,
    required this.debitAmount,
    required this.creditAmount,
    required this.balanceAfter,
    this.paymentMode,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vendor_id'] = Variable<String>(vendorId);
    map['transaction_date'] = Variable<int>(transactionDate);
    map['transaction_type'] = Variable<String>(transactionType);
    if (!nullToAbsent || referenceId != null) {
      map['reference_id'] = Variable<String>(referenceId);
    }
    map['debit_amount'] = Variable<double>(debitAmount);
    map['credit_amount'] = Variable<double>(creditAmount);
    map['balance_after'] = Variable<double>(balanceAfter);
    if (!nullToAbsent || paymentMode != null) {
      map['payment_mode'] = Variable<String>(paymentMode);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  VendorTransactionsCompanion toCompanion(bool nullToAbsent) {
    return VendorTransactionsCompanion(
      id: Value(id),
      vendorId: Value(vendorId),
      transactionDate: Value(transactionDate),
      transactionType: Value(transactionType),
      referenceId: referenceId == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceId),
      debitAmount: Value(debitAmount),
      creditAmount: Value(creditAmount),
      balanceAfter: Value(balanceAfter),
      paymentMode: paymentMode == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMode),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory VendorTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VendorTransaction(
      id: serializer.fromJson<String>(json['id']),
      vendorId: serializer.fromJson<String>(json['vendorId']),
      transactionDate: serializer.fromJson<int>(json['transactionDate']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      referenceId: serializer.fromJson<String?>(json['referenceId']),
      debitAmount: serializer.fromJson<double>(json['debitAmount']),
      creditAmount: serializer.fromJson<double>(json['creditAmount']),
      balanceAfter: serializer.fromJson<double>(json['balanceAfter']),
      paymentMode: serializer.fromJson<String?>(json['paymentMode']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vendorId': serializer.toJson<String>(vendorId),
      'transactionDate': serializer.toJson<int>(transactionDate),
      'transactionType': serializer.toJson<String>(transactionType),
      'referenceId': serializer.toJson<String?>(referenceId),
      'debitAmount': serializer.toJson<double>(debitAmount),
      'creditAmount': serializer.toJson<double>(creditAmount),
      'balanceAfter': serializer.toJson<double>(balanceAfter),
      'paymentMode': serializer.toJson<String?>(paymentMode),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  VendorTransaction copyWith({
    String? id,
    String? vendorId,
    int? transactionDate,
    String? transactionType,
    Value<String?> referenceId = const Value.absent(),
    double? debitAmount,
    double? creditAmount,
    double? balanceAfter,
    Value<String?> paymentMode = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => VendorTransaction(
    id: id ?? this.id,
    vendorId: vendorId ?? this.vendorId,
    transactionDate: transactionDate ?? this.transactionDate,
    transactionType: transactionType ?? this.transactionType,
    referenceId: referenceId.present ? referenceId.value : this.referenceId,
    debitAmount: debitAmount ?? this.debitAmount,
    creditAmount: creditAmount ?? this.creditAmount,
    balanceAfter: balanceAfter ?? this.balanceAfter,
    paymentMode: paymentMode.present ? paymentMode.value : this.paymentMode,
    notes: notes.present ? notes.value : this.notes,
  );
  VendorTransaction copyWithCompanion(VendorTransactionsCompanion data) {
    return VendorTransaction(
      id: data.id.present ? data.id.value : this.id,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      referenceId: data.referenceId.present
          ? data.referenceId.value
          : this.referenceId,
      debitAmount: data.debitAmount.present
          ? data.debitAmount.value
          : this.debitAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VendorTransaction(')
          ..write('id: $id, ')
          ..write('vendorId: $vendorId, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('transactionType: $transactionType, ')
          ..write('referenceId: $referenceId, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vendorId,
    transactionDate,
    transactionType,
    referenceId,
    debitAmount,
    creditAmount,
    balanceAfter,
    paymentMode,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VendorTransaction &&
          other.id == this.id &&
          other.vendorId == this.vendorId &&
          other.transactionDate == this.transactionDate &&
          other.transactionType == this.transactionType &&
          other.referenceId == this.referenceId &&
          other.debitAmount == this.debitAmount &&
          other.creditAmount == this.creditAmount &&
          other.balanceAfter == this.balanceAfter &&
          other.paymentMode == this.paymentMode &&
          other.notes == this.notes);
}

class VendorTransactionsCompanion extends UpdateCompanion<VendorTransaction> {
  final Value<String> id;
  final Value<String> vendorId;
  final Value<int> transactionDate;
  final Value<String> transactionType;
  final Value<String?> referenceId;
  final Value<double> debitAmount;
  final Value<double> creditAmount;
  final Value<double> balanceAfter;
  final Value<String?> paymentMode;
  final Value<String?> notes;
  final Value<int> rowid;
  const VendorTransactionsCompanion({
    this.id = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.referenceId = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VendorTransactionsCompanion.insert({
    required String id,
    required String vendorId,
    required int transactionDate,
    required String transactionType,
    this.referenceId = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    required double balanceAfter,
    this.paymentMode = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vendorId = Value(vendorId),
       transactionDate = Value(transactionDate),
       transactionType = Value(transactionType),
       balanceAfter = Value(balanceAfter);
  static Insertable<VendorTransaction> custom({
    Expression<String>? id,
    Expression<String>? vendorId,
    Expression<int>? transactionDate,
    Expression<String>? transactionType,
    Expression<String>? referenceId,
    Expression<double>? debitAmount,
    Expression<double>? creditAmount,
    Expression<double>? balanceAfter,
    Expression<String>? paymentMode,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vendorId != null) 'vendor_id': vendorId,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (transactionType != null) 'transaction_type': transactionType,
      if (referenceId != null) 'reference_id': referenceId,
      if (debitAmount != null) 'debit_amount': debitAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VendorTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? vendorId,
    Value<int>? transactionDate,
    Value<String>? transactionType,
    Value<String?>? referenceId,
    Value<double>? debitAmount,
    Value<double>? creditAmount,
    Value<double>? balanceAfter,
    Value<String?>? paymentMode,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return VendorTransactionsCompanion(
      id: id ?? this.id,
      vendorId: vendorId ?? this.vendorId,
      transactionDate: transactionDate ?? this.transactionDate,
      transactionType: transactionType ?? this.transactionType,
      referenceId: referenceId ?? this.referenceId,
      debitAmount: debitAmount ?? this.debitAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      paymentMode: paymentMode ?? this.paymentMode,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<int>(transactionDate.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (referenceId.present) {
      map['reference_id'] = Variable<String>(referenceId.value);
    }
    if (debitAmount.present) {
      map['debit_amount'] = Variable<double>(debitAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<double>(creditAmount.value);
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<double>(balanceAfter.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VendorTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('vendorId: $vendorId, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('transactionType: $transactionType, ')
          ..write('referenceId: $referenceId, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RawMaterialsTable extends RawMaterials
    with TableInfo<$RawMaterialsTable, RawMaterial> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RawMaterialsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialCodeMeta = const VerificationMeta(
    'materialCode',
  );
  @override
  late final GeneratedColumn<String> materialCode = GeneratedColumn<String>(
    'material_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _materialNameMeta = const VerificationMeta(
    'materialName',
  );
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
    'material_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitOfMeasureMeta = const VerificationMeta(
    'unitOfMeasure',
  );
  @override
  late final GeneratedColumn<String> unitOfMeasure = GeneratedColumn<String>(
    'unit_of_measure',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentStockMeta = const VerificationMeta(
    'currentStock',
  );
  @override
  late final GeneratedColumn<double> currentStock = GeneratedColumn<double>(
    'current_stock',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _reorderLevelMeta = const VerificationMeta(
    'reorderLevel',
  );
  @override
  late final GeneratedColumn<double> reorderLevel = GeneratedColumn<double>(
    'reorder_level',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(10.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materialCode,
    materialName,
    unitOfMeasure,
    currentStock,
    reorderLevel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'raw_materials';
  @override
  VerificationContext validateIntegrity(
    Insertable<RawMaterial> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('material_code')) {
      context.handle(
        _materialCodeMeta,
        materialCode.isAcceptableOrUnknown(
          data['material_code']!,
          _materialCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialCodeMeta);
    }
    if (data.containsKey('material_name')) {
      context.handle(
        _materialNameMeta,
        materialName.isAcceptableOrUnknown(
          data['material_name']!,
          _materialNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialNameMeta);
    }
    if (data.containsKey('unit_of_measure')) {
      context.handle(
        _unitOfMeasureMeta,
        unitOfMeasure.isAcceptableOrUnknown(
          data['unit_of_measure']!,
          _unitOfMeasureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitOfMeasureMeta);
    }
    if (data.containsKey('current_stock')) {
      context.handle(
        _currentStockMeta,
        currentStock.isAcceptableOrUnknown(
          data['current_stock']!,
          _currentStockMeta,
        ),
      );
    }
    if (data.containsKey('reorder_level')) {
      context.handle(
        _reorderLevelMeta,
        reorderLevel.isAcceptableOrUnknown(
          data['reorder_level']!,
          _reorderLevelMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RawMaterial map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RawMaterial(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      materialCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_code'],
      )!,
      materialName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_name'],
      )!,
      unitOfMeasure: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_of_measure'],
      )!,
      currentStock: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_stock'],
      )!,
      reorderLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reorder_level'],
      )!,
    );
  }

  @override
  $RawMaterialsTable createAlias(String alias) {
    return $RawMaterialsTable(attachedDatabase, alias);
  }
}

class RawMaterial extends DataClass implements Insertable<RawMaterial> {
  final String id;
  final String materialCode;
  final String materialName;
  final String unitOfMeasure;
  final double currentStock;
  final double reorderLevel;
  const RawMaterial({
    required this.id,
    required this.materialCode,
    required this.materialName,
    required this.unitOfMeasure,
    required this.currentStock,
    required this.reorderLevel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['material_code'] = Variable<String>(materialCode);
    map['material_name'] = Variable<String>(materialName);
    map['unit_of_measure'] = Variable<String>(unitOfMeasure);
    map['current_stock'] = Variable<double>(currentStock);
    map['reorder_level'] = Variable<double>(reorderLevel);
    return map;
  }

  RawMaterialsCompanion toCompanion(bool nullToAbsent) {
    return RawMaterialsCompanion(
      id: Value(id),
      materialCode: Value(materialCode),
      materialName: Value(materialName),
      unitOfMeasure: Value(unitOfMeasure),
      currentStock: Value(currentStock),
      reorderLevel: Value(reorderLevel),
    );
  }

  factory RawMaterial.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RawMaterial(
      id: serializer.fromJson<String>(json['id']),
      materialCode: serializer.fromJson<String>(json['materialCode']),
      materialName: serializer.fromJson<String>(json['materialName']),
      unitOfMeasure: serializer.fromJson<String>(json['unitOfMeasure']),
      currentStock: serializer.fromJson<double>(json['currentStock']),
      reorderLevel: serializer.fromJson<double>(json['reorderLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'materialCode': serializer.toJson<String>(materialCode),
      'materialName': serializer.toJson<String>(materialName),
      'unitOfMeasure': serializer.toJson<String>(unitOfMeasure),
      'currentStock': serializer.toJson<double>(currentStock),
      'reorderLevel': serializer.toJson<double>(reorderLevel),
    };
  }

  RawMaterial copyWith({
    String? id,
    String? materialCode,
    String? materialName,
    String? unitOfMeasure,
    double? currentStock,
    double? reorderLevel,
  }) => RawMaterial(
    id: id ?? this.id,
    materialCode: materialCode ?? this.materialCode,
    materialName: materialName ?? this.materialName,
    unitOfMeasure: unitOfMeasure ?? this.unitOfMeasure,
    currentStock: currentStock ?? this.currentStock,
    reorderLevel: reorderLevel ?? this.reorderLevel,
  );
  RawMaterial copyWithCompanion(RawMaterialsCompanion data) {
    return RawMaterial(
      id: data.id.present ? data.id.value : this.id,
      materialCode: data.materialCode.present
          ? data.materialCode.value
          : this.materialCode,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      unitOfMeasure: data.unitOfMeasure.present
          ? data.unitOfMeasure.value
          : this.unitOfMeasure,
      currentStock: data.currentStock.present
          ? data.currentStock.value
          : this.currentStock,
      reorderLevel: data.reorderLevel.present
          ? data.reorderLevel.value
          : this.reorderLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RawMaterial(')
          ..write('id: $id, ')
          ..write('materialCode: $materialCode, ')
          ..write('materialName: $materialName, ')
          ..write('unitOfMeasure: $unitOfMeasure, ')
          ..write('currentStock: $currentStock, ')
          ..write('reorderLevel: $reorderLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materialCode,
    materialName,
    unitOfMeasure,
    currentStock,
    reorderLevel,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RawMaterial &&
          other.id == this.id &&
          other.materialCode == this.materialCode &&
          other.materialName == this.materialName &&
          other.unitOfMeasure == this.unitOfMeasure &&
          other.currentStock == this.currentStock &&
          other.reorderLevel == this.reorderLevel);
}

class RawMaterialsCompanion extends UpdateCompanion<RawMaterial> {
  final Value<String> id;
  final Value<String> materialCode;
  final Value<String> materialName;
  final Value<String> unitOfMeasure;
  final Value<double> currentStock;
  final Value<double> reorderLevel;
  final Value<int> rowid;
  const RawMaterialsCompanion({
    this.id = const Value.absent(),
    this.materialCode = const Value.absent(),
    this.materialName = const Value.absent(),
    this.unitOfMeasure = const Value.absent(),
    this.currentStock = const Value.absent(),
    this.reorderLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RawMaterialsCompanion.insert({
    required String id,
    required String materialCode,
    required String materialName,
    required String unitOfMeasure,
    this.currentStock = const Value.absent(),
    this.reorderLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       materialCode = Value(materialCode),
       materialName = Value(materialName),
       unitOfMeasure = Value(unitOfMeasure);
  static Insertable<RawMaterial> custom({
    Expression<String>? id,
    Expression<String>? materialCode,
    Expression<String>? materialName,
    Expression<String>? unitOfMeasure,
    Expression<double>? currentStock,
    Expression<double>? reorderLevel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialCode != null) 'material_code': materialCode,
      if (materialName != null) 'material_name': materialName,
      if (unitOfMeasure != null) 'unit_of_measure': unitOfMeasure,
      if (currentStock != null) 'current_stock': currentStock,
      if (reorderLevel != null) 'reorder_level': reorderLevel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RawMaterialsCompanion copyWith({
    Value<String>? id,
    Value<String>? materialCode,
    Value<String>? materialName,
    Value<String>? unitOfMeasure,
    Value<double>? currentStock,
    Value<double>? reorderLevel,
    Value<int>? rowid,
  }) {
    return RawMaterialsCompanion(
      id: id ?? this.id,
      materialCode: materialCode ?? this.materialCode,
      materialName: materialName ?? this.materialName,
      unitOfMeasure: unitOfMeasure ?? this.unitOfMeasure,
      currentStock: currentStock ?? this.currentStock,
      reorderLevel: reorderLevel ?? this.reorderLevel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (materialCode.present) {
      map['material_code'] = Variable<String>(materialCode.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (unitOfMeasure.present) {
      map['unit_of_measure'] = Variable<String>(unitOfMeasure.value);
    }
    if (currentStock.present) {
      map['current_stock'] = Variable<double>(currentStock.value);
    }
    if (reorderLevel.present) {
      map['reorder_level'] = Variable<double>(reorderLevel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RawMaterialsCompanion(')
          ..write('id: $id, ')
          ..write('materialCode: $materialCode, ')
          ..write('materialName: $materialName, ')
          ..write('unitOfMeasure: $unitOfMeasure, ')
          ..write('currentStock: $currentStock, ')
          ..write('reorderLevel: $reorderLevel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaterialPurchasesTable extends MaterialPurchases
    with TableInfo<$MaterialPurchasesTable, MaterialPurchase> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaterialPurchasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseNumberMeta = const VerificationMeta(
    'purchaseNumber',
  );
  @override
  late final GeneratedColumn<String> purchaseNumber = GeneratedColumn<String>(
    'purchase_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<int> purchaseDate = GeneratedColumn<int>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _balanceDueMeta = const VerificationMeta(
    'balanceDue',
  );
  @override
  late final GeneratedColumn<double> balanceDue = GeneratedColumn<double>(
    'balance_due',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    purchaseNumber,
    vendorId,
    purchaseDate,
    totalAmount,
    paidAmount,
    balanceDue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'material_purchases';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaterialPurchase> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('purchase_number')) {
      context.handle(
        _purchaseNumberMeta,
        purchaseNumber.isAcceptableOrUnknown(
          data['purchase_number']!,
          _purchaseNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseNumberMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorIdMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_paidAmountMeta);
    }
    if (data.containsKey('balance_due')) {
      context.handle(
        _balanceDueMeta,
        balanceDue.isAcceptableOrUnknown(data['balance_due']!, _balanceDueMeta),
      );
    } else if (isInserting) {
      context.missing(_balanceDueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaterialPurchase map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaterialPurchase(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      purchaseNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_number'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_date'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
      balanceDue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_due'],
      )!,
    );
  }

  @override
  $MaterialPurchasesTable createAlias(String alias) {
    return $MaterialPurchasesTable(attachedDatabase, alias);
  }
}

class MaterialPurchase extends DataClass
    implements Insertable<MaterialPurchase> {
  final String id;
  final String purchaseNumber;
  final String vendorId;
  final int purchaseDate;
  final double totalAmount;
  final double paidAmount;
  final double balanceDue;
  const MaterialPurchase({
    required this.id,
    required this.purchaseNumber,
    required this.vendorId,
    required this.purchaseDate,
    required this.totalAmount,
    required this.paidAmount,
    required this.balanceDue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['purchase_number'] = Variable<String>(purchaseNumber);
    map['vendor_id'] = Variable<String>(vendorId);
    map['purchase_date'] = Variable<int>(purchaseDate);
    map['total_amount'] = Variable<double>(totalAmount);
    map['paid_amount'] = Variable<double>(paidAmount);
    map['balance_due'] = Variable<double>(balanceDue);
    return map;
  }

  MaterialPurchasesCompanion toCompanion(bool nullToAbsent) {
    return MaterialPurchasesCompanion(
      id: Value(id),
      purchaseNumber: Value(purchaseNumber),
      vendorId: Value(vendorId),
      purchaseDate: Value(purchaseDate),
      totalAmount: Value(totalAmount),
      paidAmount: Value(paidAmount),
      balanceDue: Value(balanceDue),
    );
  }

  factory MaterialPurchase.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaterialPurchase(
      id: serializer.fromJson<String>(json['id']),
      purchaseNumber: serializer.fromJson<String>(json['purchaseNumber']),
      vendorId: serializer.fromJson<String>(json['vendorId']),
      purchaseDate: serializer.fromJson<int>(json['purchaseDate']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
      balanceDue: serializer.fromJson<double>(json['balanceDue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'purchaseNumber': serializer.toJson<String>(purchaseNumber),
      'vendorId': serializer.toJson<String>(vendorId),
      'purchaseDate': serializer.toJson<int>(purchaseDate),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'paidAmount': serializer.toJson<double>(paidAmount),
      'balanceDue': serializer.toJson<double>(balanceDue),
    };
  }

  MaterialPurchase copyWith({
    String? id,
    String? purchaseNumber,
    String? vendorId,
    int? purchaseDate,
    double? totalAmount,
    double? paidAmount,
    double? balanceDue,
  }) => MaterialPurchase(
    id: id ?? this.id,
    purchaseNumber: purchaseNumber ?? this.purchaseNumber,
    vendorId: vendorId ?? this.vendorId,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    totalAmount: totalAmount ?? this.totalAmount,
    paidAmount: paidAmount ?? this.paidAmount,
    balanceDue: balanceDue ?? this.balanceDue,
  );
  MaterialPurchase copyWithCompanion(MaterialPurchasesCompanion data) {
    return MaterialPurchase(
      id: data.id.present ? data.id.value : this.id,
      purchaseNumber: data.purchaseNumber.present
          ? data.purchaseNumber.value
          : this.purchaseNumber,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      balanceDue: data.balanceDue.present
          ? data.balanceDue.value
          : this.balanceDue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaterialPurchase(')
          ..write('id: $id, ')
          ..write('purchaseNumber: $purchaseNumber, ')
          ..write('vendorId: $vendorId, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('balanceDue: $balanceDue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    purchaseNumber,
    vendorId,
    purchaseDate,
    totalAmount,
    paidAmount,
    balanceDue,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaterialPurchase &&
          other.id == this.id &&
          other.purchaseNumber == this.purchaseNumber &&
          other.vendorId == this.vendorId &&
          other.purchaseDate == this.purchaseDate &&
          other.totalAmount == this.totalAmount &&
          other.paidAmount == this.paidAmount &&
          other.balanceDue == this.balanceDue);
}

class MaterialPurchasesCompanion extends UpdateCompanion<MaterialPurchase> {
  final Value<String> id;
  final Value<String> purchaseNumber;
  final Value<String> vendorId;
  final Value<int> purchaseDate;
  final Value<double> totalAmount;
  final Value<double> paidAmount;
  final Value<double> balanceDue;
  final Value<int> rowid;
  const MaterialPurchasesCompanion({
    this.id = const Value.absent(),
    this.purchaseNumber = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaterialPurchasesCompanion.insert({
    required String id,
    required String purchaseNumber,
    required String vendorId,
    required int purchaseDate,
    required double totalAmount,
    required double paidAmount,
    required double balanceDue,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       purchaseNumber = Value(purchaseNumber),
       vendorId = Value(vendorId),
       purchaseDate = Value(purchaseDate),
       totalAmount = Value(totalAmount),
       paidAmount = Value(paidAmount),
       balanceDue = Value(balanceDue);
  static Insertable<MaterialPurchase> custom({
    Expression<String>? id,
    Expression<String>? purchaseNumber,
    Expression<String>? vendorId,
    Expression<int>? purchaseDate,
    Expression<double>? totalAmount,
    Expression<double>? paidAmount,
    Expression<double>? balanceDue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (purchaseNumber != null) 'purchase_number': purchaseNumber,
      if (vendorId != null) 'vendor_id': vendorId,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (balanceDue != null) 'balance_due': balanceDue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaterialPurchasesCompanion copyWith({
    Value<String>? id,
    Value<String>? purchaseNumber,
    Value<String>? vendorId,
    Value<int>? purchaseDate,
    Value<double>? totalAmount,
    Value<double>? paidAmount,
    Value<double>? balanceDue,
    Value<int>? rowid,
  }) {
    return MaterialPurchasesCompanion(
      id: id ?? this.id,
      purchaseNumber: purchaseNumber ?? this.purchaseNumber,
      vendorId: vendorId ?? this.vendorId,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      balanceDue: balanceDue ?? this.balanceDue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (purchaseNumber.present) {
      map['purchase_number'] = Variable<String>(purchaseNumber.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<int>(purchaseDate.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (balanceDue.present) {
      map['balance_due'] = Variable<double>(balanceDue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaterialPurchasesCompanion(')
          ..write('id: $id, ')
          ..write('purchaseNumber: $purchaseNumber, ')
          ..write('vendorId: $vendorId, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaterialPurchaseItemsTable extends MaterialPurchaseItems
    with TableInfo<$MaterialPurchaseItemsTable, MaterialPurchaseItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaterialPurchaseItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseIdMeta = const VerificationMeta(
    'purchaseId',
  );
  @override
  late final GeneratedColumn<String> purchaseId = GeneratedColumn<String>(
    'purchase_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES material_purchases (id)',
    ),
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES raw_materials (id)',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseRateMeta = const VerificationMeta(
    'purchaseRate',
  );
  @override
  late final GeneratedColumn<double> purchaseRate = GeneratedColumn<double>(
    'purchase_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCostMeta = const VerificationMeta(
    'totalCost',
  );
  @override
  late final GeneratedColumn<double> totalCost = GeneratedColumn<double>(
    'total_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    purchaseId,
    materialId,
    quantity,
    purchaseRate,
    totalCost,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'material_purchase_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaterialPurchaseItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('purchase_id')) {
      context.handle(
        _purchaseIdMeta,
        purchaseId.isAcceptableOrUnknown(data['purchase_id']!, _purchaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_purchaseIdMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('purchase_rate')) {
      context.handle(
        _purchaseRateMeta,
        purchaseRate.isAcceptableOrUnknown(
          data['purchase_rate']!,
          _purchaseRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseRateMeta);
    }
    if (data.containsKey('total_cost')) {
      context.handle(
        _totalCostMeta,
        totalCost.isAcceptableOrUnknown(data['total_cost']!, _totalCostMeta),
      );
    } else if (isInserting) {
      context.missing(_totalCostMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaterialPurchaseItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaterialPurchaseItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      purchaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_id'],
      )!,
      materialId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      purchaseRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_rate'],
      )!,
      totalCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_cost'],
      )!,
    );
  }

  @override
  $MaterialPurchaseItemsTable createAlias(String alias) {
    return $MaterialPurchaseItemsTable(attachedDatabase, alias);
  }
}

class MaterialPurchaseItem extends DataClass
    implements Insertable<MaterialPurchaseItem> {
  final String id;
  final String purchaseId;
  final String materialId;
  final double quantity;
  final double purchaseRate;
  final double totalCost;
  const MaterialPurchaseItem({
    required this.id,
    required this.purchaseId,
    required this.materialId,
    required this.quantity,
    required this.purchaseRate,
    required this.totalCost,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['purchase_id'] = Variable<String>(purchaseId);
    map['material_id'] = Variable<String>(materialId);
    map['quantity'] = Variable<double>(quantity);
    map['purchase_rate'] = Variable<double>(purchaseRate);
    map['total_cost'] = Variable<double>(totalCost);
    return map;
  }

  MaterialPurchaseItemsCompanion toCompanion(bool nullToAbsent) {
    return MaterialPurchaseItemsCompanion(
      id: Value(id),
      purchaseId: Value(purchaseId),
      materialId: Value(materialId),
      quantity: Value(quantity),
      purchaseRate: Value(purchaseRate),
      totalCost: Value(totalCost),
    );
  }

  factory MaterialPurchaseItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaterialPurchaseItem(
      id: serializer.fromJson<String>(json['id']),
      purchaseId: serializer.fromJson<String>(json['purchaseId']),
      materialId: serializer.fromJson<String>(json['materialId']),
      quantity: serializer.fromJson<double>(json['quantity']),
      purchaseRate: serializer.fromJson<double>(json['purchaseRate']),
      totalCost: serializer.fromJson<double>(json['totalCost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'purchaseId': serializer.toJson<String>(purchaseId),
      'materialId': serializer.toJson<String>(materialId),
      'quantity': serializer.toJson<double>(quantity),
      'purchaseRate': serializer.toJson<double>(purchaseRate),
      'totalCost': serializer.toJson<double>(totalCost),
    };
  }

  MaterialPurchaseItem copyWith({
    String? id,
    String? purchaseId,
    String? materialId,
    double? quantity,
    double? purchaseRate,
    double? totalCost,
  }) => MaterialPurchaseItem(
    id: id ?? this.id,
    purchaseId: purchaseId ?? this.purchaseId,
    materialId: materialId ?? this.materialId,
    quantity: quantity ?? this.quantity,
    purchaseRate: purchaseRate ?? this.purchaseRate,
    totalCost: totalCost ?? this.totalCost,
  );
  MaterialPurchaseItem copyWithCompanion(MaterialPurchaseItemsCompanion data) {
    return MaterialPurchaseItem(
      id: data.id.present ? data.id.value : this.id,
      purchaseId: data.purchaseId.present
          ? data.purchaseId.value
          : this.purchaseId,
      materialId: data.materialId.present
          ? data.materialId.value
          : this.materialId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      purchaseRate: data.purchaseRate.present
          ? data.purchaseRate.value
          : this.purchaseRate,
      totalCost: data.totalCost.present ? data.totalCost.value : this.totalCost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaterialPurchaseItem(')
          ..write('id: $id, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('materialId: $materialId, ')
          ..write('quantity: $quantity, ')
          ..write('purchaseRate: $purchaseRate, ')
          ..write('totalCost: $totalCost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    purchaseId,
    materialId,
    quantity,
    purchaseRate,
    totalCost,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaterialPurchaseItem &&
          other.id == this.id &&
          other.purchaseId == this.purchaseId &&
          other.materialId == this.materialId &&
          other.quantity == this.quantity &&
          other.purchaseRate == this.purchaseRate &&
          other.totalCost == this.totalCost);
}

class MaterialPurchaseItemsCompanion
    extends UpdateCompanion<MaterialPurchaseItem> {
  final Value<String> id;
  final Value<String> purchaseId;
  final Value<String> materialId;
  final Value<double> quantity;
  final Value<double> purchaseRate;
  final Value<double> totalCost;
  final Value<int> rowid;
  const MaterialPurchaseItemsCompanion({
    this.id = const Value.absent(),
    this.purchaseId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.purchaseRate = const Value.absent(),
    this.totalCost = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaterialPurchaseItemsCompanion.insert({
    required String id,
    required String purchaseId,
    required String materialId,
    required double quantity,
    required double purchaseRate,
    required double totalCost,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       purchaseId = Value(purchaseId),
       materialId = Value(materialId),
       quantity = Value(quantity),
       purchaseRate = Value(purchaseRate),
       totalCost = Value(totalCost);
  static Insertable<MaterialPurchaseItem> custom({
    Expression<String>? id,
    Expression<String>? purchaseId,
    Expression<String>? materialId,
    Expression<double>? quantity,
    Expression<double>? purchaseRate,
    Expression<double>? totalCost,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (purchaseId != null) 'purchase_id': purchaseId,
      if (materialId != null) 'material_id': materialId,
      if (quantity != null) 'quantity': quantity,
      if (purchaseRate != null) 'purchase_rate': purchaseRate,
      if (totalCost != null) 'total_cost': totalCost,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaterialPurchaseItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? purchaseId,
    Value<String>? materialId,
    Value<double>? quantity,
    Value<double>? purchaseRate,
    Value<double>? totalCost,
    Value<int>? rowid,
  }) {
    return MaterialPurchaseItemsCompanion(
      id: id ?? this.id,
      purchaseId: purchaseId ?? this.purchaseId,
      materialId: materialId ?? this.materialId,
      quantity: quantity ?? this.quantity,
      purchaseRate: purchaseRate ?? this.purchaseRate,
      totalCost: totalCost ?? this.totalCost,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (purchaseId.present) {
      map['purchase_id'] = Variable<String>(purchaseId.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (purchaseRate.present) {
      map['purchase_rate'] = Variable<double>(purchaseRate.value);
    }
    if (totalCost.present) {
      map['total_cost'] = Variable<double>(totalCost.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaterialPurchaseItemsCompanion(')
          ..write('id: $id, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('materialId: $materialId, ')
          ..write('quantity: $quantity, ')
          ..write('purchaseRate: $purchaseRate, ')
          ..write('totalCost: $totalCost, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryConsumptionTable extends InventoryConsumption
    with TableInfo<$InventoryConsumptionTable, InventoryConsumptionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryConsumptionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consumptionDateMeta = const VerificationMeta(
    'consumptionDate',
  );
  @override
  late final GeneratedColumn<int> consumptionDate = GeneratedColumn<int>(
    'consumption_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES raw_materials (id)',
    ),
  );
  static const VerificationMeta _lotIdMeta = const VerificationMeta('lotId');
  @override
  late final GeneratedColumn<String> lotId = GeneratedColumn<String>(
    'lot_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES order_lots (id)',
    ),
  );
  static const VerificationMeta _quantityUsedMeta = const VerificationMeta(
    'quantityUsed',
  );
  @override
  late final GeneratedColumn<double> quantityUsed = GeneratedColumn<double>(
    'quantity_used',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _calculatedCostMeta = const VerificationMeta(
    'calculatedCost',
  );
  @override
  late final GeneratedColumn<double> calculatedCost = GeneratedColumn<double>(
    'calculated_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    consumptionDate,
    materialId,
    lotId,
    quantityUsed,
    calculatedCost,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_consumption';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryConsumptionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('consumption_date')) {
      context.handle(
        _consumptionDateMeta,
        consumptionDate.isAcceptableOrUnknown(
          data['consumption_date']!,
          _consumptionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consumptionDateMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('lot_id')) {
      context.handle(
        _lotIdMeta,
        lotId.isAcceptableOrUnknown(data['lot_id']!, _lotIdMeta),
      );
    }
    if (data.containsKey('quantity_used')) {
      context.handle(
        _quantityUsedMeta,
        quantityUsed.isAcceptableOrUnknown(
          data['quantity_used']!,
          _quantityUsedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityUsedMeta);
    }
    if (data.containsKey('calculated_cost')) {
      context.handle(
        _calculatedCostMeta,
        calculatedCost.isAcceptableOrUnknown(
          data['calculated_cost']!,
          _calculatedCostMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calculatedCostMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryConsumptionData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryConsumptionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      consumptionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consumption_date'],
      )!,
      materialId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_id'],
      )!,
      lotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_id'],
      ),
      quantityUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_used'],
      )!,
      calculatedCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calculated_cost'],
      )!,
    );
  }

  @override
  $InventoryConsumptionTable createAlias(String alias) {
    return $InventoryConsumptionTable(attachedDatabase, alias);
  }
}

class InventoryConsumptionData extends DataClass
    implements Insertable<InventoryConsumptionData> {
  final String id;
  final int consumptionDate;
  final String materialId;
  final String? lotId;
  final double quantityUsed;
  final double calculatedCost;
  const InventoryConsumptionData({
    required this.id,
    required this.consumptionDate,
    required this.materialId,
    this.lotId,
    required this.quantityUsed,
    required this.calculatedCost,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['consumption_date'] = Variable<int>(consumptionDate);
    map['material_id'] = Variable<String>(materialId);
    if (!nullToAbsent || lotId != null) {
      map['lot_id'] = Variable<String>(lotId);
    }
    map['quantity_used'] = Variable<double>(quantityUsed);
    map['calculated_cost'] = Variable<double>(calculatedCost);
    return map;
  }

  InventoryConsumptionCompanion toCompanion(bool nullToAbsent) {
    return InventoryConsumptionCompanion(
      id: Value(id),
      consumptionDate: Value(consumptionDate),
      materialId: Value(materialId),
      lotId: lotId == null && nullToAbsent
          ? const Value.absent()
          : Value(lotId),
      quantityUsed: Value(quantityUsed),
      calculatedCost: Value(calculatedCost),
    );
  }

  factory InventoryConsumptionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryConsumptionData(
      id: serializer.fromJson<String>(json['id']),
      consumptionDate: serializer.fromJson<int>(json['consumptionDate']),
      materialId: serializer.fromJson<String>(json['materialId']),
      lotId: serializer.fromJson<String?>(json['lotId']),
      quantityUsed: serializer.fromJson<double>(json['quantityUsed']),
      calculatedCost: serializer.fromJson<double>(json['calculatedCost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'consumptionDate': serializer.toJson<int>(consumptionDate),
      'materialId': serializer.toJson<String>(materialId),
      'lotId': serializer.toJson<String?>(lotId),
      'quantityUsed': serializer.toJson<double>(quantityUsed),
      'calculatedCost': serializer.toJson<double>(calculatedCost),
    };
  }

  InventoryConsumptionData copyWith({
    String? id,
    int? consumptionDate,
    String? materialId,
    Value<String?> lotId = const Value.absent(),
    double? quantityUsed,
    double? calculatedCost,
  }) => InventoryConsumptionData(
    id: id ?? this.id,
    consumptionDate: consumptionDate ?? this.consumptionDate,
    materialId: materialId ?? this.materialId,
    lotId: lotId.present ? lotId.value : this.lotId,
    quantityUsed: quantityUsed ?? this.quantityUsed,
    calculatedCost: calculatedCost ?? this.calculatedCost,
  );
  InventoryConsumptionData copyWithCompanion(
    InventoryConsumptionCompanion data,
  ) {
    return InventoryConsumptionData(
      id: data.id.present ? data.id.value : this.id,
      consumptionDate: data.consumptionDate.present
          ? data.consumptionDate.value
          : this.consumptionDate,
      materialId: data.materialId.present
          ? data.materialId.value
          : this.materialId,
      lotId: data.lotId.present ? data.lotId.value : this.lotId,
      quantityUsed: data.quantityUsed.present
          ? data.quantityUsed.value
          : this.quantityUsed,
      calculatedCost: data.calculatedCost.present
          ? data.calculatedCost.value
          : this.calculatedCost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryConsumptionData(')
          ..write('id: $id, ')
          ..write('consumptionDate: $consumptionDate, ')
          ..write('materialId: $materialId, ')
          ..write('lotId: $lotId, ')
          ..write('quantityUsed: $quantityUsed, ')
          ..write('calculatedCost: $calculatedCost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    consumptionDate,
    materialId,
    lotId,
    quantityUsed,
    calculatedCost,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryConsumptionData &&
          other.id == this.id &&
          other.consumptionDate == this.consumptionDate &&
          other.materialId == this.materialId &&
          other.lotId == this.lotId &&
          other.quantityUsed == this.quantityUsed &&
          other.calculatedCost == this.calculatedCost);
}

class InventoryConsumptionCompanion
    extends UpdateCompanion<InventoryConsumptionData> {
  final Value<String> id;
  final Value<int> consumptionDate;
  final Value<String> materialId;
  final Value<String?> lotId;
  final Value<double> quantityUsed;
  final Value<double> calculatedCost;
  final Value<int> rowid;
  const InventoryConsumptionCompanion({
    this.id = const Value.absent(),
    this.consumptionDate = const Value.absent(),
    this.materialId = const Value.absent(),
    this.lotId = const Value.absent(),
    this.quantityUsed = const Value.absent(),
    this.calculatedCost = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryConsumptionCompanion.insert({
    required String id,
    required int consumptionDate,
    required String materialId,
    this.lotId = const Value.absent(),
    required double quantityUsed,
    required double calculatedCost,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       consumptionDate = Value(consumptionDate),
       materialId = Value(materialId),
       quantityUsed = Value(quantityUsed),
       calculatedCost = Value(calculatedCost);
  static Insertable<InventoryConsumptionData> custom({
    Expression<String>? id,
    Expression<int>? consumptionDate,
    Expression<String>? materialId,
    Expression<String>? lotId,
    Expression<double>? quantityUsed,
    Expression<double>? calculatedCost,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (consumptionDate != null) 'consumption_date': consumptionDate,
      if (materialId != null) 'material_id': materialId,
      if (lotId != null) 'lot_id': lotId,
      if (quantityUsed != null) 'quantity_used': quantityUsed,
      if (calculatedCost != null) 'calculated_cost': calculatedCost,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryConsumptionCompanion copyWith({
    Value<String>? id,
    Value<int>? consumptionDate,
    Value<String>? materialId,
    Value<String?>? lotId,
    Value<double>? quantityUsed,
    Value<double>? calculatedCost,
    Value<int>? rowid,
  }) {
    return InventoryConsumptionCompanion(
      id: id ?? this.id,
      consumptionDate: consumptionDate ?? this.consumptionDate,
      materialId: materialId ?? this.materialId,
      lotId: lotId ?? this.lotId,
      quantityUsed: quantityUsed ?? this.quantityUsed,
      calculatedCost: calculatedCost ?? this.calculatedCost,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (consumptionDate.present) {
      map['consumption_date'] = Variable<int>(consumptionDate.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (lotId.present) {
      map['lot_id'] = Variable<String>(lotId.value);
    }
    if (quantityUsed.present) {
      map['quantity_used'] = Variable<double>(quantityUsed.value);
    }
    if (calculatedCost.present) {
      map['calculated_cost'] = Variable<double>(calculatedCost.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryConsumptionCompanion(')
          ..write('id: $id, ')
          ..write('consumptionDate: $consumptionDate, ')
          ..write('materialId: $materialId, ')
          ..write('lotId: $lotId, ')
          ..write('quantityUsed: $quantityUsed, ')
          ..write('calculatedCost: $calculatedCost, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StaffTable extends Staff with TableInfo<$StaffTable, StaffMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _staffCodeMeta = const VerificationMeta(
    'staffCode',
  );
  @override
  late final GeneratedColumn<String> staffCode = GeneratedColumn<String>(
    'staff_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mobileNumberMeta = const VerificationMeta(
    'mobileNumber',
  );
  @override
  late final GeneratedColumn<String> mobileNumber = GeneratedColumn<String>(
    'mobile_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _designationMeta = const VerificationMeta(
    'designation',
  );
  @override
  late final GeneratedColumn<String> designation = GeneratedColumn<String>(
    'designation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salaryTypeMeta = const VerificationMeta(
    'salaryType',
  );
  @override
  late final GeneratedColumn<String> salaryType = GeneratedColumn<String>(
    'salary_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseSalaryRateMeta = const VerificationMeta(
    'baseSalaryRate',
  );
  @override
  late final GeneratedColumn<double> baseSalaryRate = GeneratedColumn<double>(
    'base_salary_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _joiningDateMeta = const VerificationMeta(
    'joiningDate',
  );
  @override
  late final GeneratedColumn<int> joiningDate = GeneratedColumn<int>(
    'joining_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<int> isActive = GeneratedColumn<int>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    staffCode,
    fullName,
    mobileNumber,
    designation,
    salaryType,
    baseSalaryRate,
    joiningDate,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staff';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffMember> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('staff_code')) {
      context.handle(
        _staffCodeMeta,
        staffCode.isAcceptableOrUnknown(data['staff_code']!, _staffCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_staffCodeMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('mobile_number')) {
      context.handle(
        _mobileNumberMeta,
        mobileNumber.isAcceptableOrUnknown(
          data['mobile_number']!,
          _mobileNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mobileNumberMeta);
    }
    if (data.containsKey('designation')) {
      context.handle(
        _designationMeta,
        designation.isAcceptableOrUnknown(
          data['designation']!,
          _designationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_designationMeta);
    }
    if (data.containsKey('salary_type')) {
      context.handle(
        _salaryTypeMeta,
        salaryType.isAcceptableOrUnknown(data['salary_type']!, _salaryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_salaryTypeMeta);
    }
    if (data.containsKey('base_salary_rate')) {
      context.handle(
        _baseSalaryRateMeta,
        baseSalaryRate.isAcceptableOrUnknown(
          data['base_salary_rate']!,
          _baseSalaryRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseSalaryRateMeta);
    }
    if (data.containsKey('joining_date')) {
      context.handle(
        _joiningDateMeta,
        joiningDate.isAcceptableOrUnknown(
          data['joining_date']!,
          _joiningDateMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StaffMember map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffMember(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      staffCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}staff_code'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      mobileNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile_number'],
      )!,
      designation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}designation'],
      )!,
      salaryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salary_type'],
      )!,
      baseSalaryRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_salary_rate'],
      )!,
      joiningDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}joining_date'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $StaffTable createAlias(String alias) {
    return $StaffTable(attachedDatabase, alias);
  }
}

class StaffMember extends DataClass implements Insertable<StaffMember> {
  final String id;
  final String staffCode;
  final String fullName;
  final String mobileNumber;
  final String designation;
  final String salaryType;
  final double baseSalaryRate;
  final int? joiningDate;
  final int isActive;
  const StaffMember({
    required this.id,
    required this.staffCode,
    required this.fullName,
    required this.mobileNumber,
    required this.designation,
    required this.salaryType,
    required this.baseSalaryRate,
    this.joiningDate,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['staff_code'] = Variable<String>(staffCode);
    map['full_name'] = Variable<String>(fullName);
    map['mobile_number'] = Variable<String>(mobileNumber);
    map['designation'] = Variable<String>(designation);
    map['salary_type'] = Variable<String>(salaryType);
    map['base_salary_rate'] = Variable<double>(baseSalaryRate);
    if (!nullToAbsent || joiningDate != null) {
      map['joining_date'] = Variable<int>(joiningDate);
    }
    map['is_active'] = Variable<int>(isActive);
    return map;
  }

  StaffCompanion toCompanion(bool nullToAbsent) {
    return StaffCompanion(
      id: Value(id),
      staffCode: Value(staffCode),
      fullName: Value(fullName),
      mobileNumber: Value(mobileNumber),
      designation: Value(designation),
      salaryType: Value(salaryType),
      baseSalaryRate: Value(baseSalaryRate),
      joiningDate: joiningDate == null && nullToAbsent
          ? const Value.absent()
          : Value(joiningDate),
      isActive: Value(isActive),
    );
  }

  factory StaffMember.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffMember(
      id: serializer.fromJson<String>(json['id']),
      staffCode: serializer.fromJson<String>(json['staffCode']),
      fullName: serializer.fromJson<String>(json['fullName']),
      mobileNumber: serializer.fromJson<String>(json['mobileNumber']),
      designation: serializer.fromJson<String>(json['designation']),
      salaryType: serializer.fromJson<String>(json['salaryType']),
      baseSalaryRate: serializer.fromJson<double>(json['baseSalaryRate']),
      joiningDate: serializer.fromJson<int?>(json['joiningDate']),
      isActive: serializer.fromJson<int>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'staffCode': serializer.toJson<String>(staffCode),
      'fullName': serializer.toJson<String>(fullName),
      'mobileNumber': serializer.toJson<String>(mobileNumber),
      'designation': serializer.toJson<String>(designation),
      'salaryType': serializer.toJson<String>(salaryType),
      'baseSalaryRate': serializer.toJson<double>(baseSalaryRate),
      'joiningDate': serializer.toJson<int?>(joiningDate),
      'isActive': serializer.toJson<int>(isActive),
    };
  }

  StaffMember copyWith({
    String? id,
    String? staffCode,
    String? fullName,
    String? mobileNumber,
    String? designation,
    String? salaryType,
    double? baseSalaryRate,
    Value<int?> joiningDate = const Value.absent(),
    int? isActive,
  }) => StaffMember(
    id: id ?? this.id,
    staffCode: staffCode ?? this.staffCode,
    fullName: fullName ?? this.fullName,
    mobileNumber: mobileNumber ?? this.mobileNumber,
    designation: designation ?? this.designation,
    salaryType: salaryType ?? this.salaryType,
    baseSalaryRate: baseSalaryRate ?? this.baseSalaryRate,
    joiningDate: joiningDate.present ? joiningDate.value : this.joiningDate,
    isActive: isActive ?? this.isActive,
  );
  StaffMember copyWithCompanion(StaffCompanion data) {
    return StaffMember(
      id: data.id.present ? data.id.value : this.id,
      staffCode: data.staffCode.present ? data.staffCode.value : this.staffCode,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      mobileNumber: data.mobileNumber.present
          ? data.mobileNumber.value
          : this.mobileNumber,
      designation: data.designation.present
          ? data.designation.value
          : this.designation,
      salaryType: data.salaryType.present
          ? data.salaryType.value
          : this.salaryType,
      baseSalaryRate: data.baseSalaryRate.present
          ? data.baseSalaryRate.value
          : this.baseSalaryRate,
      joiningDate: data.joiningDate.present
          ? data.joiningDate.value
          : this.joiningDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffMember(')
          ..write('id: $id, ')
          ..write('staffCode: $staffCode, ')
          ..write('fullName: $fullName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('designation: $designation, ')
          ..write('salaryType: $salaryType, ')
          ..write('baseSalaryRate: $baseSalaryRate, ')
          ..write('joiningDate: $joiningDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    staffCode,
    fullName,
    mobileNumber,
    designation,
    salaryType,
    baseSalaryRate,
    joiningDate,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffMember &&
          other.id == this.id &&
          other.staffCode == this.staffCode &&
          other.fullName == this.fullName &&
          other.mobileNumber == this.mobileNumber &&
          other.designation == this.designation &&
          other.salaryType == this.salaryType &&
          other.baseSalaryRate == this.baseSalaryRate &&
          other.joiningDate == this.joiningDate &&
          other.isActive == this.isActive);
}

class StaffCompanion extends UpdateCompanion<StaffMember> {
  final Value<String> id;
  final Value<String> staffCode;
  final Value<String> fullName;
  final Value<String> mobileNumber;
  final Value<String> designation;
  final Value<String> salaryType;
  final Value<double> baseSalaryRate;
  final Value<int?> joiningDate;
  final Value<int> isActive;
  final Value<int> rowid;
  const StaffCompanion({
    this.id = const Value.absent(),
    this.staffCode = const Value.absent(),
    this.fullName = const Value.absent(),
    this.mobileNumber = const Value.absent(),
    this.designation = const Value.absent(),
    this.salaryType = const Value.absent(),
    this.baseSalaryRate = const Value.absent(),
    this.joiningDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StaffCompanion.insert({
    required String id,
    required String staffCode,
    required String fullName,
    required String mobileNumber,
    required String designation,
    required String salaryType,
    required double baseSalaryRate,
    this.joiningDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       staffCode = Value(staffCode),
       fullName = Value(fullName),
       mobileNumber = Value(mobileNumber),
       designation = Value(designation),
       salaryType = Value(salaryType),
       baseSalaryRate = Value(baseSalaryRate);
  static Insertable<StaffMember> custom({
    Expression<String>? id,
    Expression<String>? staffCode,
    Expression<String>? fullName,
    Expression<String>? mobileNumber,
    Expression<String>? designation,
    Expression<String>? salaryType,
    Expression<double>? baseSalaryRate,
    Expression<int>? joiningDate,
    Expression<int>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (staffCode != null) 'staff_code': staffCode,
      if (fullName != null) 'full_name': fullName,
      if (mobileNumber != null) 'mobile_number': mobileNumber,
      if (designation != null) 'designation': designation,
      if (salaryType != null) 'salary_type': salaryType,
      if (baseSalaryRate != null) 'base_salary_rate': baseSalaryRate,
      if (joiningDate != null) 'joining_date': joiningDate,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StaffCompanion copyWith({
    Value<String>? id,
    Value<String>? staffCode,
    Value<String>? fullName,
    Value<String>? mobileNumber,
    Value<String>? designation,
    Value<String>? salaryType,
    Value<double>? baseSalaryRate,
    Value<int?>? joiningDate,
    Value<int>? isActive,
    Value<int>? rowid,
  }) {
    return StaffCompanion(
      id: id ?? this.id,
      staffCode: staffCode ?? this.staffCode,
      fullName: fullName ?? this.fullName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      designation: designation ?? this.designation,
      salaryType: salaryType ?? this.salaryType,
      baseSalaryRate: baseSalaryRate ?? this.baseSalaryRate,
      joiningDate: joiningDate ?? this.joiningDate,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (staffCode.present) {
      map['staff_code'] = Variable<String>(staffCode.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (mobileNumber.present) {
      map['mobile_number'] = Variable<String>(mobileNumber.value);
    }
    if (designation.present) {
      map['designation'] = Variable<String>(designation.value);
    }
    if (salaryType.present) {
      map['salary_type'] = Variable<String>(salaryType.value);
    }
    if (baseSalaryRate.present) {
      map['base_salary_rate'] = Variable<double>(baseSalaryRate.value);
    }
    if (joiningDate.present) {
      map['joining_date'] = Variable<int>(joiningDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<int>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaffCompanion(')
          ..write('id: $id, ')
          ..write('staffCode: $staffCode, ')
          ..write('fullName: $fullName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('designation: $designation, ')
          ..write('salaryType: $salaryType, ')
          ..write('baseSalaryRate: $baseSalaryRate, ')
          ..write('joiningDate: $joiningDate, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StaffAttendanceTable extends StaffAttendance
    with TableInfo<$StaffAttendanceTable, StaffAttendanceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffAttendanceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _staffIdMeta = const VerificationMeta(
    'staffId',
  );
  @override
  late final GeneratedColumn<String> staffId = GeneratedColumn<String>(
    'staff_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES staff (id)',
    ),
  );
  static const VerificationMeta _attendanceDateMeta = const VerificationMeta(
    'attendanceDate',
  );
  @override
  late final GeneratedColumn<int> attendanceDate = GeneratedColumn<int>(
    'attendance_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitsCompletedMeta = const VerificationMeta(
    'unitsCompleted',
  );
  @override
  late final GeneratedColumn<int> unitsCompleted = GeneratedColumn<int>(
    'units_completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    staffId,
    attendanceDate,
    status,
    unitsCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staff_attendance';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffAttendanceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('staff_id')) {
      context.handle(
        _staffIdMeta,
        staffId.isAcceptableOrUnknown(data['staff_id']!, _staffIdMeta),
      );
    } else if (isInserting) {
      context.missing(_staffIdMeta);
    }
    if (data.containsKey('attendance_date')) {
      context.handle(
        _attendanceDateMeta,
        attendanceDate.isAcceptableOrUnknown(
          data['attendance_date']!,
          _attendanceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attendanceDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('units_completed')) {
      context.handle(
        _unitsCompletedMeta,
        unitsCompleted.isAcceptableOrUnknown(
          data['units_completed']!,
          _unitsCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StaffAttendanceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffAttendanceRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      staffId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}staff_id'],
      )!,
      attendanceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attendance_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      unitsCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}units_completed'],
      )!,
    );
  }

  @override
  $StaffAttendanceTable createAlias(String alias) {
    return $StaffAttendanceTable(attachedDatabase, alias);
  }
}

class StaffAttendanceRecord extends DataClass
    implements Insertable<StaffAttendanceRecord> {
  final String id;
  final String staffId;
  final int attendanceDate;
  final String status;
  final int unitsCompleted;
  const StaffAttendanceRecord({
    required this.id,
    required this.staffId,
    required this.attendanceDate,
    required this.status,
    required this.unitsCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['staff_id'] = Variable<String>(staffId);
    map['attendance_date'] = Variable<int>(attendanceDate);
    map['status'] = Variable<String>(status);
    map['units_completed'] = Variable<int>(unitsCompleted);
    return map;
  }

  StaffAttendanceCompanion toCompanion(bool nullToAbsent) {
    return StaffAttendanceCompanion(
      id: Value(id),
      staffId: Value(staffId),
      attendanceDate: Value(attendanceDate),
      status: Value(status),
      unitsCompleted: Value(unitsCompleted),
    );
  }

  factory StaffAttendanceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffAttendanceRecord(
      id: serializer.fromJson<String>(json['id']),
      staffId: serializer.fromJson<String>(json['staffId']),
      attendanceDate: serializer.fromJson<int>(json['attendanceDate']),
      status: serializer.fromJson<String>(json['status']),
      unitsCompleted: serializer.fromJson<int>(json['unitsCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'staffId': serializer.toJson<String>(staffId),
      'attendanceDate': serializer.toJson<int>(attendanceDate),
      'status': serializer.toJson<String>(status),
      'unitsCompleted': serializer.toJson<int>(unitsCompleted),
    };
  }

  StaffAttendanceRecord copyWith({
    String? id,
    String? staffId,
    int? attendanceDate,
    String? status,
    int? unitsCompleted,
  }) => StaffAttendanceRecord(
    id: id ?? this.id,
    staffId: staffId ?? this.staffId,
    attendanceDate: attendanceDate ?? this.attendanceDate,
    status: status ?? this.status,
    unitsCompleted: unitsCompleted ?? this.unitsCompleted,
  );
  StaffAttendanceRecord copyWithCompanion(StaffAttendanceCompanion data) {
    return StaffAttendanceRecord(
      id: data.id.present ? data.id.value : this.id,
      staffId: data.staffId.present ? data.staffId.value : this.staffId,
      attendanceDate: data.attendanceDate.present
          ? data.attendanceDate.value
          : this.attendanceDate,
      status: data.status.present ? data.status.value : this.status,
      unitsCompleted: data.unitsCompleted.present
          ? data.unitsCompleted.value
          : this.unitsCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffAttendanceRecord(')
          ..write('id: $id, ')
          ..write('staffId: $staffId, ')
          ..write('attendanceDate: $attendanceDate, ')
          ..write('status: $status, ')
          ..write('unitsCompleted: $unitsCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, staffId, attendanceDate, status, unitsCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffAttendanceRecord &&
          other.id == this.id &&
          other.staffId == this.staffId &&
          other.attendanceDate == this.attendanceDate &&
          other.status == this.status &&
          other.unitsCompleted == this.unitsCompleted);
}

class StaffAttendanceCompanion extends UpdateCompanion<StaffAttendanceRecord> {
  final Value<String> id;
  final Value<String> staffId;
  final Value<int> attendanceDate;
  final Value<String> status;
  final Value<int> unitsCompleted;
  final Value<int> rowid;
  const StaffAttendanceCompanion({
    this.id = const Value.absent(),
    this.staffId = const Value.absent(),
    this.attendanceDate = const Value.absent(),
    this.status = const Value.absent(),
    this.unitsCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StaffAttendanceCompanion.insert({
    required String id,
    required String staffId,
    required int attendanceDate,
    required String status,
    this.unitsCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       staffId = Value(staffId),
       attendanceDate = Value(attendanceDate),
       status = Value(status);
  static Insertable<StaffAttendanceRecord> custom({
    Expression<String>? id,
    Expression<String>? staffId,
    Expression<int>? attendanceDate,
    Expression<String>? status,
    Expression<int>? unitsCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (staffId != null) 'staff_id': staffId,
      if (attendanceDate != null) 'attendance_date': attendanceDate,
      if (status != null) 'status': status,
      if (unitsCompleted != null) 'units_completed': unitsCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StaffAttendanceCompanion copyWith({
    Value<String>? id,
    Value<String>? staffId,
    Value<int>? attendanceDate,
    Value<String>? status,
    Value<int>? unitsCompleted,
    Value<int>? rowid,
  }) {
    return StaffAttendanceCompanion(
      id: id ?? this.id,
      staffId: staffId ?? this.staffId,
      attendanceDate: attendanceDate ?? this.attendanceDate,
      status: status ?? this.status,
      unitsCompleted: unitsCompleted ?? this.unitsCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (staffId.present) {
      map['staff_id'] = Variable<String>(staffId.value);
    }
    if (attendanceDate.present) {
      map['attendance_date'] = Variable<int>(attendanceDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (unitsCompleted.present) {
      map['units_completed'] = Variable<int>(unitsCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaffAttendanceCompanion(')
          ..write('id: $id, ')
          ..write('staffId: $staffId, ')
          ..write('attendanceDate: $attendanceDate, ')
          ..write('status: $status, ')
          ..write('unitsCompleted: $unitsCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalaryRecordsTable extends SalaryRecords
    with TableInfo<$SalaryRecordsTable, SalaryRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _staffIdMeta = const VerificationMeta(
    'staffId',
  );
  @override
  late final GeneratedColumn<String> staffId = GeneratedColumn<String>(
    'staff_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES staff (id)',
    ),
  );
  static const VerificationMeta _monthYearMeta = const VerificationMeta(
    'monthYear',
  );
  @override
  late final GeneratedColumn<String> monthYear = GeneratedColumn<String>(
    'month_year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _calculatedGrossMeta = const VerificationMeta(
    'calculatedGross',
  );
  @override
  late final GeneratedColumn<double> calculatedGross = GeneratedColumn<double>(
    'calculated_gross',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deductionsMeta = const VerificationMeta(
    'deductions',
  );
  @override
  late final GeneratedColumn<double> deductions = GeneratedColumn<double>(
    'deductions',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netPayableMeta = const VerificationMeta(
    'netPayable',
  );
  @override
  late final GeneratedColumn<double> netPayable = GeneratedColumn<double>(
    'net_payable',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _balanceDueMeta = const VerificationMeta(
    'balanceDue',
  );
  @override
  late final GeneratedColumn<double> balanceDue = GeneratedColumn<double>(
    'balance_due',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isApprovedMeta = const VerificationMeta(
    'isApproved',
  );
  @override
  late final GeneratedColumn<int> isApproved = GeneratedColumn<int>(
    'is_approved',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    staffId,
    monthYear,
    calculatedGross,
    deductions,
    netPayable,
    paidAmount,
    balanceDue,
    isApproved,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('staff_id')) {
      context.handle(
        _staffIdMeta,
        staffId.isAcceptableOrUnknown(data['staff_id']!, _staffIdMeta),
      );
    } else if (isInserting) {
      context.missing(_staffIdMeta);
    }
    if (data.containsKey('month_year')) {
      context.handle(
        _monthYearMeta,
        monthYear.isAcceptableOrUnknown(data['month_year']!, _monthYearMeta),
      );
    } else if (isInserting) {
      context.missing(_monthYearMeta);
    }
    if (data.containsKey('calculated_gross')) {
      context.handle(
        _calculatedGrossMeta,
        calculatedGross.isAcceptableOrUnknown(
          data['calculated_gross']!,
          _calculatedGrossMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calculatedGrossMeta);
    }
    if (data.containsKey('deductions')) {
      context.handle(
        _deductionsMeta,
        deductions.isAcceptableOrUnknown(data['deductions']!, _deductionsMeta),
      );
    } else if (isInserting) {
      context.missing(_deductionsMeta);
    }
    if (data.containsKey('net_payable')) {
      context.handle(
        _netPayableMeta,
        netPayable.isAcceptableOrUnknown(data['net_payable']!, _netPayableMeta),
      );
    } else if (isInserting) {
      context.missing(_netPayableMeta);
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    if (data.containsKey('balance_due')) {
      context.handle(
        _balanceDueMeta,
        balanceDue.isAcceptableOrUnknown(data['balance_due']!, _balanceDueMeta),
      );
    } else if (isInserting) {
      context.missing(_balanceDueMeta);
    }
    if (data.containsKey('is_approved')) {
      context.handle(
        _isApprovedMeta,
        isApproved.isAcceptableOrUnknown(data['is_approved']!, _isApprovedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalaryRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      staffId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}staff_id'],
      )!,
      monthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_year'],
      )!,
      calculatedGross: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calculated_gross'],
      )!,
      deductions: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deductions'],
      )!,
      netPayable: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_payable'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
      balanceDue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_due'],
      )!,
      isApproved: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_approved'],
      )!,
    );
  }

  @override
  $SalaryRecordsTable createAlias(String alias) {
    return $SalaryRecordsTable(attachedDatabase, alias);
  }
}

class SalaryRecord extends DataClass implements Insertable<SalaryRecord> {
  final String id;
  final String staffId;
  final String monthYear;
  final double calculatedGross;
  final double deductions;
  final double netPayable;
  final double paidAmount;
  final double balanceDue;
  final int isApproved;
  const SalaryRecord({
    required this.id,
    required this.staffId,
    required this.monthYear,
    required this.calculatedGross,
    required this.deductions,
    required this.netPayable,
    required this.paidAmount,
    required this.balanceDue,
    required this.isApproved,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['staff_id'] = Variable<String>(staffId);
    map['month_year'] = Variable<String>(monthYear);
    map['calculated_gross'] = Variable<double>(calculatedGross);
    map['deductions'] = Variable<double>(deductions);
    map['net_payable'] = Variable<double>(netPayable);
    map['paid_amount'] = Variable<double>(paidAmount);
    map['balance_due'] = Variable<double>(balanceDue);
    map['is_approved'] = Variable<int>(isApproved);
    return map;
  }

  SalaryRecordsCompanion toCompanion(bool nullToAbsent) {
    return SalaryRecordsCompanion(
      id: Value(id),
      staffId: Value(staffId),
      monthYear: Value(monthYear),
      calculatedGross: Value(calculatedGross),
      deductions: Value(deductions),
      netPayable: Value(netPayable),
      paidAmount: Value(paidAmount),
      balanceDue: Value(balanceDue),
      isApproved: Value(isApproved),
    );
  }

  factory SalaryRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryRecord(
      id: serializer.fromJson<String>(json['id']),
      staffId: serializer.fromJson<String>(json['staffId']),
      monthYear: serializer.fromJson<String>(json['monthYear']),
      calculatedGross: serializer.fromJson<double>(json['calculatedGross']),
      deductions: serializer.fromJson<double>(json['deductions']),
      netPayable: serializer.fromJson<double>(json['netPayable']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
      balanceDue: serializer.fromJson<double>(json['balanceDue']),
      isApproved: serializer.fromJson<int>(json['isApproved']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'staffId': serializer.toJson<String>(staffId),
      'monthYear': serializer.toJson<String>(monthYear),
      'calculatedGross': serializer.toJson<double>(calculatedGross),
      'deductions': serializer.toJson<double>(deductions),
      'netPayable': serializer.toJson<double>(netPayable),
      'paidAmount': serializer.toJson<double>(paidAmount),
      'balanceDue': serializer.toJson<double>(balanceDue),
      'isApproved': serializer.toJson<int>(isApproved),
    };
  }

  SalaryRecord copyWith({
    String? id,
    String? staffId,
    String? monthYear,
    double? calculatedGross,
    double? deductions,
    double? netPayable,
    double? paidAmount,
    double? balanceDue,
    int? isApproved,
  }) => SalaryRecord(
    id: id ?? this.id,
    staffId: staffId ?? this.staffId,
    monthYear: monthYear ?? this.monthYear,
    calculatedGross: calculatedGross ?? this.calculatedGross,
    deductions: deductions ?? this.deductions,
    netPayable: netPayable ?? this.netPayable,
    paidAmount: paidAmount ?? this.paidAmount,
    balanceDue: balanceDue ?? this.balanceDue,
    isApproved: isApproved ?? this.isApproved,
  );
  SalaryRecord copyWithCompanion(SalaryRecordsCompanion data) {
    return SalaryRecord(
      id: data.id.present ? data.id.value : this.id,
      staffId: data.staffId.present ? data.staffId.value : this.staffId,
      monthYear: data.monthYear.present ? data.monthYear.value : this.monthYear,
      calculatedGross: data.calculatedGross.present
          ? data.calculatedGross.value
          : this.calculatedGross,
      deductions: data.deductions.present
          ? data.deductions.value
          : this.deductions,
      netPayable: data.netPayable.present
          ? data.netPayable.value
          : this.netPayable,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      balanceDue: data.balanceDue.present
          ? data.balanceDue.value
          : this.balanceDue,
      isApproved: data.isApproved.present
          ? data.isApproved.value
          : this.isApproved,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryRecord(')
          ..write('id: $id, ')
          ..write('staffId: $staffId, ')
          ..write('monthYear: $monthYear, ')
          ..write('calculatedGross: $calculatedGross, ')
          ..write('deductions: $deductions, ')
          ..write('netPayable: $netPayable, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('isApproved: $isApproved')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    staffId,
    monthYear,
    calculatedGross,
    deductions,
    netPayable,
    paidAmount,
    balanceDue,
    isApproved,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryRecord &&
          other.id == this.id &&
          other.staffId == this.staffId &&
          other.monthYear == this.monthYear &&
          other.calculatedGross == this.calculatedGross &&
          other.deductions == this.deductions &&
          other.netPayable == this.netPayable &&
          other.paidAmount == this.paidAmount &&
          other.balanceDue == this.balanceDue &&
          other.isApproved == this.isApproved);
}

class SalaryRecordsCompanion extends UpdateCompanion<SalaryRecord> {
  final Value<String> id;
  final Value<String> staffId;
  final Value<String> monthYear;
  final Value<double> calculatedGross;
  final Value<double> deductions;
  final Value<double> netPayable;
  final Value<double> paidAmount;
  final Value<double> balanceDue;
  final Value<int> isApproved;
  final Value<int> rowid;
  const SalaryRecordsCompanion({
    this.id = const Value.absent(),
    this.staffId = const Value.absent(),
    this.monthYear = const Value.absent(),
    this.calculatedGross = const Value.absent(),
    this.deductions = const Value.absent(),
    this.netPayable = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.isApproved = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalaryRecordsCompanion.insert({
    required String id,
    required String staffId,
    required String monthYear,
    required double calculatedGross,
    required double deductions,
    required double netPayable,
    this.paidAmount = const Value.absent(),
    required double balanceDue,
    this.isApproved = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       staffId = Value(staffId),
       monthYear = Value(monthYear),
       calculatedGross = Value(calculatedGross),
       deductions = Value(deductions),
       netPayable = Value(netPayable),
       balanceDue = Value(balanceDue);
  static Insertable<SalaryRecord> custom({
    Expression<String>? id,
    Expression<String>? staffId,
    Expression<String>? monthYear,
    Expression<double>? calculatedGross,
    Expression<double>? deductions,
    Expression<double>? netPayable,
    Expression<double>? paidAmount,
    Expression<double>? balanceDue,
    Expression<int>? isApproved,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (staffId != null) 'staff_id': staffId,
      if (monthYear != null) 'month_year': monthYear,
      if (calculatedGross != null) 'calculated_gross': calculatedGross,
      if (deductions != null) 'deductions': deductions,
      if (netPayable != null) 'net_payable': netPayable,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (balanceDue != null) 'balance_due': balanceDue,
      if (isApproved != null) 'is_approved': isApproved,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalaryRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? staffId,
    Value<String>? monthYear,
    Value<double>? calculatedGross,
    Value<double>? deductions,
    Value<double>? netPayable,
    Value<double>? paidAmount,
    Value<double>? balanceDue,
    Value<int>? isApproved,
    Value<int>? rowid,
  }) {
    return SalaryRecordsCompanion(
      id: id ?? this.id,
      staffId: staffId ?? this.staffId,
      monthYear: monthYear ?? this.monthYear,
      calculatedGross: calculatedGross ?? this.calculatedGross,
      deductions: deductions ?? this.deductions,
      netPayable: netPayable ?? this.netPayable,
      paidAmount: paidAmount ?? this.paidAmount,
      balanceDue: balanceDue ?? this.balanceDue,
      isApproved: isApproved ?? this.isApproved,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (staffId.present) {
      map['staff_id'] = Variable<String>(staffId.value);
    }
    if (monthYear.present) {
      map['month_year'] = Variable<String>(monthYear.value);
    }
    if (calculatedGross.present) {
      map['calculated_gross'] = Variable<double>(calculatedGross.value);
    }
    if (deductions.present) {
      map['deductions'] = Variable<double>(deductions.value);
    }
    if (netPayable.present) {
      map['net_payable'] = Variable<double>(netPayable.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (balanceDue.present) {
      map['balance_due'] = Variable<double>(balanceDue.value);
    }
    if (isApproved.present) {
      map['is_approved'] = Variable<int>(isApproved.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryRecordsCompanion(')
          ..write('id: $id, ')
          ..write('staffId: $staffId, ')
          ..write('monthYear: $monthYear, ')
          ..write('calculatedGross: $calculatedGross, ')
          ..write('deductions: $deductions, ')
          ..write('netPayable: $netPayable, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('isApproved: $isApproved, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MiscellaneousExpensesTable extends MiscellaneousExpenses
    with TableInfo<$MiscellaneousExpensesTable, MiscellaneousExpense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MiscellaneousExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expenseDateMeta = const VerificationMeta(
    'expenseDate',
  );
  @override
  late final GeneratedColumn<int> expenseDate = GeneratedColumn<int>(
    'expense_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payeeNameMeta = const VerificationMeta(
    'payeeName',
  );
  @override
  late final GeneratedColumn<String> payeeName = GeneratedColumn<String>(
    'payee_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiptImageBlobMeta = const VerificationMeta(
    'receiptImageBlob',
  );
  @override
  late final GeneratedColumn<Uint8List> receiptImageBlob =
      GeneratedColumn<Uint8List>(
        'receipt_image_blob',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    expenseDate,
    category,
    amount,
    paidAmount,
    paymentMode,
    payeeName,
    receiptImageBlob,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'miscellaneous_expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<MiscellaneousExpense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('expense_date')) {
      context.handle(
        _expenseDateMeta,
        expenseDate.isAcceptableOrUnknown(
          data['expense_date']!,
          _expenseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expenseDateMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_paidAmountMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentModeMeta);
    }
    if (data.containsKey('payee_name')) {
      context.handle(
        _payeeNameMeta,
        payeeName.isAcceptableOrUnknown(data['payee_name']!, _payeeNameMeta),
      );
    }
    if (data.containsKey('receipt_image_blob')) {
      context.handle(
        _receiptImageBlobMeta,
        receiptImageBlob.isAcceptableOrUnknown(
          data['receipt_image_blob']!,
          _receiptImageBlobMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MiscellaneousExpense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MiscellaneousExpense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      expenseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expense_date'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      payeeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payee_name'],
      ),
      receiptImageBlob: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}receipt_image_blob'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $MiscellaneousExpensesTable createAlias(String alias) {
    return $MiscellaneousExpensesTable(attachedDatabase, alias);
  }
}

class MiscellaneousExpense extends DataClass
    implements Insertable<MiscellaneousExpense> {
  final String id;
  final int expenseDate;
  final String category;
  final double amount;
  final double paidAmount;
  final String paymentMode;
  final String? payeeName;
  final Uint8List? receiptImageBlob;
  final String? notes;
  const MiscellaneousExpense({
    required this.id,
    required this.expenseDate,
    required this.category,
    required this.amount,
    required this.paidAmount,
    required this.paymentMode,
    this.payeeName,
    this.receiptImageBlob,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['expense_date'] = Variable<int>(expenseDate);
    map['category'] = Variable<String>(category);
    map['amount'] = Variable<double>(amount);
    map['paid_amount'] = Variable<double>(paidAmount);
    map['payment_mode'] = Variable<String>(paymentMode);
    if (!nullToAbsent || payeeName != null) {
      map['payee_name'] = Variable<String>(payeeName);
    }
    if (!nullToAbsent || receiptImageBlob != null) {
      map['receipt_image_blob'] = Variable<Uint8List>(receiptImageBlob);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  MiscellaneousExpensesCompanion toCompanion(bool nullToAbsent) {
    return MiscellaneousExpensesCompanion(
      id: Value(id),
      expenseDate: Value(expenseDate),
      category: Value(category),
      amount: Value(amount),
      paidAmount: Value(paidAmount),
      paymentMode: Value(paymentMode),
      payeeName: payeeName == null && nullToAbsent
          ? const Value.absent()
          : Value(payeeName),
      receiptImageBlob: receiptImageBlob == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptImageBlob),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory MiscellaneousExpense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MiscellaneousExpense(
      id: serializer.fromJson<String>(json['id']),
      expenseDate: serializer.fromJson<int>(json['expenseDate']),
      category: serializer.fromJson<String>(json['category']),
      amount: serializer.fromJson<double>(json['amount']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      payeeName: serializer.fromJson<String?>(json['payeeName']),
      receiptImageBlob: serializer.fromJson<Uint8List?>(
        json['receiptImageBlob'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'expenseDate': serializer.toJson<int>(expenseDate),
      'category': serializer.toJson<String>(category),
      'amount': serializer.toJson<double>(amount),
      'paidAmount': serializer.toJson<double>(paidAmount),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'payeeName': serializer.toJson<String?>(payeeName),
      'receiptImageBlob': serializer.toJson<Uint8List?>(receiptImageBlob),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  MiscellaneousExpense copyWith({
    String? id,
    int? expenseDate,
    String? category,
    double? amount,
    double? paidAmount,
    String? paymentMode,
    Value<String?> payeeName = const Value.absent(),
    Value<Uint8List?> receiptImageBlob = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => MiscellaneousExpense(
    id: id ?? this.id,
    expenseDate: expenseDate ?? this.expenseDate,
    category: category ?? this.category,
    amount: amount ?? this.amount,
    paidAmount: paidAmount ?? this.paidAmount,
    paymentMode: paymentMode ?? this.paymentMode,
    payeeName: payeeName.present ? payeeName.value : this.payeeName,
    receiptImageBlob: receiptImageBlob.present
        ? receiptImageBlob.value
        : this.receiptImageBlob,
    notes: notes.present ? notes.value : this.notes,
  );
  MiscellaneousExpense copyWithCompanion(MiscellaneousExpensesCompanion data) {
    return MiscellaneousExpense(
      id: data.id.present ? data.id.value : this.id,
      expenseDate: data.expenseDate.present
          ? data.expenseDate.value
          : this.expenseDate,
      category: data.category.present ? data.category.value : this.category,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      payeeName: data.payeeName.present ? data.payeeName.value : this.payeeName,
      receiptImageBlob: data.receiptImageBlob.present
          ? data.receiptImageBlob.value
          : this.receiptImageBlob,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MiscellaneousExpense(')
          ..write('id: $id, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('category: $category, ')
          ..write('amount: $amount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('payeeName: $payeeName, ')
          ..write('receiptImageBlob: $receiptImageBlob, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    expenseDate,
    category,
    amount,
    paidAmount,
    paymentMode,
    payeeName,
    $driftBlobEquality.hash(receiptImageBlob),
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MiscellaneousExpense &&
          other.id == this.id &&
          other.expenseDate == this.expenseDate &&
          other.category == this.category &&
          other.amount == this.amount &&
          other.paidAmount == this.paidAmount &&
          other.paymentMode == this.paymentMode &&
          other.payeeName == this.payeeName &&
          $driftBlobEquality.equals(
            other.receiptImageBlob,
            this.receiptImageBlob,
          ) &&
          other.notes == this.notes);
}

class MiscellaneousExpensesCompanion
    extends UpdateCompanion<MiscellaneousExpense> {
  final Value<String> id;
  final Value<int> expenseDate;
  final Value<String> category;
  final Value<double> amount;
  final Value<double> paidAmount;
  final Value<String> paymentMode;
  final Value<String?> payeeName;
  final Value<Uint8List?> receiptImageBlob;
  final Value<String?> notes;
  final Value<int> rowid;
  const MiscellaneousExpensesCompanion({
    this.id = const Value.absent(),
    this.expenseDate = const Value.absent(),
    this.category = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.payeeName = const Value.absent(),
    this.receiptImageBlob = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MiscellaneousExpensesCompanion.insert({
    required String id,
    required int expenseDate,
    required String category,
    required double amount,
    required double paidAmount,
    required String paymentMode,
    this.payeeName = const Value.absent(),
    this.receiptImageBlob = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       expenseDate = Value(expenseDate),
       category = Value(category),
       amount = Value(amount),
       paidAmount = Value(paidAmount),
       paymentMode = Value(paymentMode);
  static Insertable<MiscellaneousExpense> custom({
    Expression<String>? id,
    Expression<int>? expenseDate,
    Expression<String>? category,
    Expression<double>? amount,
    Expression<double>? paidAmount,
    Expression<String>? paymentMode,
    Expression<String>? payeeName,
    Expression<Uint8List>? receiptImageBlob,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expenseDate != null) 'expense_date': expenseDate,
      if (category != null) 'category': category,
      if (amount != null) 'amount': amount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (payeeName != null) 'payee_name': payeeName,
      if (receiptImageBlob != null) 'receipt_image_blob': receiptImageBlob,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MiscellaneousExpensesCompanion copyWith({
    Value<String>? id,
    Value<int>? expenseDate,
    Value<String>? category,
    Value<double>? amount,
    Value<double>? paidAmount,
    Value<String>? paymentMode,
    Value<String?>? payeeName,
    Value<Uint8List?>? receiptImageBlob,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return MiscellaneousExpensesCompanion(
      id: id ?? this.id,
      expenseDate: expenseDate ?? this.expenseDate,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      paidAmount: paidAmount ?? this.paidAmount,
      paymentMode: paymentMode ?? this.paymentMode,
      payeeName: payeeName ?? this.payeeName,
      receiptImageBlob: receiptImageBlob ?? this.receiptImageBlob,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (expenseDate.present) {
      map['expense_date'] = Variable<int>(expenseDate.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (payeeName.present) {
      map['payee_name'] = Variable<String>(payeeName.value);
    }
    if (receiptImageBlob.present) {
      map['receipt_image_blob'] = Variable<Uint8List>(receiptImageBlob.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MiscellaneousExpensesCompanion(')
          ..write('id: $id, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('category: $category, ')
          ..write('amount: $amount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('payeeName: $payeeName, ')
          ..write('receiptImageBlob: $receiptImageBlob, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CustomersTable customers = $CustomersTable(this);
  late final $WashingOrdersTable washingOrders = $WashingOrdersTable(this);
  late final $OrderLotsTable orderLots = $OrderLotsTable(this);
  late final $WashingProcessesTable washingProcesses = $WashingProcessesTable(
    this,
  );
  late final $WashingOrderItemsTable washingOrderItems =
      $WashingOrderItemsTable(this);
  late final $OrderDispatchesTable orderDispatches = $OrderDispatchesTable(
    this,
  );
  late final $InvoicesTable invoices = $InvoicesTable(this);
  late final $CustomerTransactionsTable customerTransactions =
      $CustomerTransactionsTable(this);
  late final $VendorsTable vendors = $VendorsTable(this);
  late final $VendorTransactionsTable vendorTransactions =
      $VendorTransactionsTable(this);
  late final $RawMaterialsTable rawMaterials = $RawMaterialsTable(this);
  late final $MaterialPurchasesTable materialPurchases =
      $MaterialPurchasesTable(this);
  late final $MaterialPurchaseItemsTable materialPurchaseItems =
      $MaterialPurchaseItemsTable(this);
  late final $InventoryConsumptionTable inventoryConsumption =
      $InventoryConsumptionTable(this);
  late final $StaffTable staff = $StaffTable(this);
  late final $StaffAttendanceTable staffAttendance = $StaffAttendanceTable(
    this,
  );
  late final $SalaryRecordsTable salaryRecords = $SalaryRecordsTable(this);
  late final $MiscellaneousExpensesTable miscellaneousExpenses =
      $MiscellaneousExpensesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    customers,
    washingOrders,
    orderLots,
    washingProcesses,
    washingOrderItems,
    orderDispatches,
    invoices,
    customerTransactions,
    vendors,
    vendorTransactions,
    rawMaterials,
    materialPurchases,
    materialPurchaseItems,
    inventoryConsumption,
    staff,
    staffAttendance,
    salaryRecords,
    miscellaneousExpenses,
  ];
}

typedef $$CustomersTableCreateCompanionBuilder =
    CustomersCompanion Function({
      required String id,
      required String customerCode,
      required String customerName,
      Value<String?> companyName,
      required String mobileNumber,
      Value<String?> address,
      Value<String?> gstNumber,
      Value<double> openingBalance,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$CustomersTableUpdateCompanionBuilder =
    CustomersCompanion Function({
      Value<String> id,
      Value<String> customerCode,
      Value<String> customerName,
      Value<String?> companyName,
      Value<String> mobileNumber,
      Value<String?> address,
      Value<String?> gstNumber,
      Value<double> openingBalance,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$CustomersTableReferences
    extends BaseReferences<_$AppDatabase, $CustomersTable, Customer> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WashingOrdersTable, List<WashingOrder>>
  _washingOrdersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.washingOrders,
    aliasName: 'customers__id__washing_orders__customer_id',
  );

  $$WashingOrdersTableProcessedTableManager get washingOrdersRefs {
    final manager = $$WashingOrdersTableTableManager(
      $_db,
      $_db.washingOrders,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_washingOrdersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InvoicesTable, List<Invoice>> _invoicesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.invoices,
    aliasName: 'customers__id__invoices__customer_id',
  );

  $$InvoicesTableProcessedTableManager get invoicesRefs {
    final manager = $$InvoicesTableTableManager(
      $_db,
      $_db.invoices,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_invoicesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CustomerTransactionsTable,
    List<CustomerTransaction>
  >
  _customerTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerTransactions,
        aliasName: 'customers__id__customer_transactions__customer_id',
      );

  $$CustomerTransactionsTableProcessedTableManager
  get customerTransactionsRefs {
    final manager = $$CustomerTransactionsTableTableManager(
      $_db,
      $_db.customerTransactions,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get openingBalance => $composableBuilder(
    column: $table.openingBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> washingOrdersRefs(
    Expression<bool> Function($$WashingOrdersTableFilterComposer f) f,
  ) {
    final $$WashingOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableFilterComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> invoicesRefs(
    Expression<bool> Function($$InvoicesTableFilterComposer f) f,
  ) {
    final $$InvoicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.invoices,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvoicesTableFilterComposer(
            $db: $db,
            $table: $db.invoices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerTransactionsRefs(
    Expression<bool> Function($$CustomerTransactionsTableFilterComposer f) f,
  ) {
    final $$CustomerTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerTransactions,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.customerTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get openingBalance => $composableBuilder(
    column: $table.openingBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get gstNumber =>
      $composableBuilder(column: $table.gstNumber, builder: (column) => column);

  GeneratedColumn<double> get openingBalance => $composableBuilder(
    column: $table.openingBalance,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> washingOrdersRefs<T extends Object>(
    Expression<T> Function($$WashingOrdersTableAnnotationComposer a) f,
  ) {
    final $$WashingOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> invoicesRefs<T extends Object>(
    Expression<T> Function($$InvoicesTableAnnotationComposer a) f,
  ) {
    final $$InvoicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.invoices,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvoicesTableAnnotationComposer(
            $db: $db,
            $table: $db.invoices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customerTransactionsRefs<T extends Object>(
    Expression<T> Function($$CustomerTransactionsTableAnnotationComposer a) f,
  ) {
    final $$CustomerTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerTransactions,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CustomersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomersTable,
          Customer,
          $$CustomersTableFilterComposer,
          $$CustomersTableOrderingComposer,
          $$CustomersTableAnnotationComposer,
          $$CustomersTableCreateCompanionBuilder,
          $$CustomersTableUpdateCompanionBuilder,
          (Customer, $$CustomersTableReferences),
          Customer,
          PrefetchHooks Function({
            bool washingOrdersRefs,
            bool invoicesRefs,
            bool customerTransactionsRefs,
          })
        > {
  $$CustomersTableTableManager(_$AppDatabase db, $CustomersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String?> companyName = const Value.absent(),
                Value<String> mobileNumber = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<double> openingBalance = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomersCompanion(
                id: id,
                customerCode: customerCode,
                customerName: customerName,
                companyName: companyName,
                mobileNumber: mobileNumber,
                address: address,
                gstNumber: gstNumber,
                openingBalance: openingBalance,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String customerCode,
                required String customerName,
                Value<String?> companyName = const Value.absent(),
                required String mobileNumber,
                Value<String?> address = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<double> openingBalance = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CustomersCompanion.insert(
                id: id,
                customerCode: customerCode,
                customerName: customerName,
                companyName: companyName,
                mobileNumber: mobileNumber,
                address: address,
                gstNumber: gstNumber,
                openingBalance: openingBalance,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomersTable, Customer>(table),
                  $$CustomersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                washingOrdersRefs = false,
                invoicesRefs = false,
                customerTransactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (washingOrdersRefs) db.washingOrders,
                    if (invoicesRefs) db.invoices,
                    if (customerTransactionsRefs) db.customerTransactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (washingOrdersRefs)
                        await $_getPrefetchedData<
                          Customer,
                          $CustomersTable,
                          WashingOrder
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._washingOrdersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).washingOrdersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.customerId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (invoicesRefs)
                        await $_getPrefetchedData<
                          Customer,
                          $CustomersTable,
                          Invoice
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._invoicesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).invoicesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.customerId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (customerTransactionsRefs)
                        await $_getPrefetchedData<
                          Customer,
                          $CustomersTable,
                          CustomerTransaction
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._customerTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).customerTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.customerId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CustomersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomersTable,
      Customer,
      $$CustomersTableFilterComposer,
      $$CustomersTableOrderingComposer,
      $$CustomersTableAnnotationComposer,
      $$CustomersTableCreateCompanionBuilder,
      $$CustomersTableUpdateCompanionBuilder,
      (Customer, $$CustomersTableReferences),
      Customer,
      PrefetchHooks Function({
        bool washingOrdersRefs,
        bool invoicesRefs,
        bool customerTransactionsRefs,
      })
    >;
typedef $$WashingOrdersTableCreateCompanionBuilder =
    WashingOrdersCompanion Function({
      required String id,
      required String orderNumber,
      required String customerId,
      required int orderDate,
      required String garmentType,
      required int totalPieces,
      required String status,
      Value<String?> specialInstructions,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$WashingOrdersTableUpdateCompanionBuilder =
    WashingOrdersCompanion Function({
      Value<String> id,
      Value<String> orderNumber,
      Value<String> customerId,
      Value<int> orderDate,
      Value<String> garmentType,
      Value<int> totalPieces,
      Value<String> status,
      Value<String?> specialInstructions,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$WashingOrdersTableReferences
    extends BaseReferences<_$AppDatabase, $WashingOrdersTable, WashingOrder> {
  $$WashingOrdersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('washing_orders__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OrderLotsTable, List<OrderLot>>
  _orderLotsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderLots,
    aliasName: 'washing_orders__id__order_lots__order_id',
  );

  $$OrderLotsTableProcessedTableManager get orderLotsRefs {
    final manager = $$OrderLotsTableTableManager(
      $_db,
      $_db.orderLots,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderLotsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrderDispatchesTable, List<OrderDispatch>>
  _orderDispatchesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderDispatches,
    aliasName: 'washing_orders__id__order_dispatches__order_id',
  );

  $$OrderDispatchesTableProcessedTableManager get orderDispatchesRefs {
    final manager = $$OrderDispatchesTableTableManager(
      $_db,
      $_db.orderDispatches,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _orderDispatchesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InvoicesTable, List<Invoice>> _invoicesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.invoices,
    aliasName: 'washing_orders__id__invoices__order_id',
  );

  $$InvoicesTableProcessedTableManager get invoicesRefs {
    final manager = $$InvoicesTableTableManager(
      $_db,
      $_db.invoices,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_invoicesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WashingOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $WashingOrdersTable> {
  $$WashingOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderDate => $composableBuilder(
    column: $table.orderDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentType => $composableBuilder(
    column: $table.garmentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPieces => $composableBuilder(
    column: $table.totalPieces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialInstructions => $composableBuilder(
    column: $table.specialInstructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> orderLotsRefs(
    Expression<bool> Function($$OrderLotsTableFilterComposer f) f,
  ) {
    final $$OrderLotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableFilterComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> orderDispatchesRefs(
    Expression<bool> Function($$OrderDispatchesTableFilterComposer f) f,
  ) {
    final $$OrderDispatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderDispatches,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderDispatchesTableFilterComposer(
            $db: $db,
            $table: $db.orderDispatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> invoicesRefs(
    Expression<bool> Function($$InvoicesTableFilterComposer f) f,
  ) {
    final $$InvoicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.invoices,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvoicesTableFilterComposer(
            $db: $db,
            $table: $db.invoices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WashingOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $WashingOrdersTable> {
  $$WashingOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderDate => $composableBuilder(
    column: $table.orderDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentType => $composableBuilder(
    column: $table.garmentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPieces => $composableBuilder(
    column: $table.totalPieces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialInstructions => $composableBuilder(
    column: $table.specialInstructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WashingOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $WashingOrdersTable> {
  $$WashingOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderDate =>
      $composableBuilder(column: $table.orderDate, builder: (column) => column);

  GeneratedColumn<String> get garmentType => $composableBuilder(
    column: $table.garmentType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalPieces => $composableBuilder(
    column: $table.totalPieces,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get specialInstructions => $composableBuilder(
    column: $table.specialInstructions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> orderLotsRefs<T extends Object>(
    Expression<T> Function($$OrderLotsTableAnnotationComposer a) f,
  ) {
    final $$OrderLotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> orderDispatchesRefs<T extends Object>(
    Expression<T> Function($$OrderDispatchesTableAnnotationComposer a) f,
  ) {
    final $$OrderDispatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderDispatches,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderDispatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.orderDispatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> invoicesRefs<T extends Object>(
    Expression<T> Function($$InvoicesTableAnnotationComposer a) f,
  ) {
    final $$InvoicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.invoices,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvoicesTableAnnotationComposer(
            $db: $db,
            $table: $db.invoices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WashingOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WashingOrdersTable,
          WashingOrder,
          $$WashingOrdersTableFilterComposer,
          $$WashingOrdersTableOrderingComposer,
          $$WashingOrdersTableAnnotationComposer,
          $$WashingOrdersTableCreateCompanionBuilder,
          $$WashingOrdersTableUpdateCompanionBuilder,
          (WashingOrder, $$WashingOrdersTableReferences),
          WashingOrder,
          PrefetchHooks Function({
            bool customerId,
            bool orderLotsRefs,
            bool orderDispatchesRefs,
            bool invoicesRefs,
          })
        > {
  $$WashingOrdersTableTableManager(_$AppDatabase db, $WashingOrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WashingOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WashingOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WashingOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orderNumber = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<int> orderDate = const Value.absent(),
                Value<String> garmentType = const Value.absent(),
                Value<int> totalPieces = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> specialInstructions = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WashingOrdersCompanion(
                id: id,
                orderNumber: orderNumber,
                customerId: customerId,
                orderDate: orderDate,
                garmentType: garmentType,
                totalPieces: totalPieces,
                status: status,
                specialInstructions: specialInstructions,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orderNumber,
                required String customerId,
                required int orderDate,
                required String garmentType,
                required int totalPieces,
                required String status,
                Value<String?> specialInstructions = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => WashingOrdersCompanion.insert(
                id: id,
                orderNumber: orderNumber,
                customerId: customerId,
                orderDate: orderDate,
                garmentType: garmentType,
                totalPieces: totalPieces,
                status: status,
                specialInstructions: specialInstructions,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WashingOrdersTable, WashingOrder>(table),
                  $$WashingOrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerId = false,
                orderLotsRefs = false,
                orderDispatchesRefs = false,
                invoicesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (orderLotsRefs) db.orderLots,
                    if (orderDispatchesRefs) db.orderDispatches,
                    if (invoicesRefs) db.invoices,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (customerId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.customerId,
                                    referencedTable:
                                        $$WashingOrdersTableReferences
                                            ._customerIdTable(db),
                                    referencedColumn:
                                        $$WashingOrdersTableReferences
                                            ._customerIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (orderLotsRefs)
                        await $_getPrefetchedData<
                          WashingOrder,
                          $WashingOrdersTable,
                          OrderLot
                        >(
                          currentTable: table,
                          referencedTable: $$WashingOrdersTableReferences
                              ._orderLotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WashingOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).orderLotsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.orderId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (orderDispatchesRefs)
                        await $_getPrefetchedData<
                          WashingOrder,
                          $WashingOrdersTable,
                          OrderDispatch
                        >(
                          currentTable: table,
                          referencedTable: $$WashingOrdersTableReferences
                              ._orderDispatchesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WashingOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).orderDispatchesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.orderId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (invoicesRefs)
                        await $_getPrefetchedData<
                          WashingOrder,
                          $WashingOrdersTable,
                          Invoice
                        >(
                          currentTable: table,
                          referencedTable: $$WashingOrdersTableReferences
                              ._invoicesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WashingOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).invoicesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.orderId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WashingOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WashingOrdersTable,
      WashingOrder,
      $$WashingOrdersTableFilterComposer,
      $$WashingOrdersTableOrderingComposer,
      $$WashingOrdersTableAnnotationComposer,
      $$WashingOrdersTableCreateCompanionBuilder,
      $$WashingOrdersTableUpdateCompanionBuilder,
      (WashingOrder, $$WashingOrdersTableReferences),
      WashingOrder,
      PrefetchHooks Function({
        bool customerId,
        bool orderLotsRefs,
        bool orderDispatchesRefs,
        bool invoicesRefs,
      })
    >;
typedef $$OrderLotsTableCreateCompanionBuilder =
    OrderLotsCompanion Function({
      required String id,
      required String orderId,
      required String lotNumber,
      required int lotPieces,
      required String preWashStatus,
      Value<String?> remarks,
      Value<int> rowid,
    });
typedef $$OrderLotsTableUpdateCompanionBuilder =
    OrderLotsCompanion Function({
      Value<String> id,
      Value<String> orderId,
      Value<String> lotNumber,
      Value<int> lotPieces,
      Value<String> preWashStatus,
      Value<String?> remarks,
      Value<int> rowid,
    });

final class $$OrderLotsTableReferences
    extends BaseReferences<_$AppDatabase, $OrderLotsTable, OrderLot> {
  $$OrderLotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WashingOrdersTable _orderIdTable(_$AppDatabase db) =>
      db.washingOrders.createAlias('order_lots__order_id__washing_orders__id');

  $$WashingOrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<String>('order_id')!;

    final manager = $$WashingOrdersTableTableManager(
      $_db,
      $_db.washingOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WashingOrderItemsTable, List<WashingOrderItem>>
  _washingOrderItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.washingOrderItems,
        aliasName: 'order_lots__id__washing_order_items__lot_id',
      );

  $$WashingOrderItemsTableProcessedTableManager get washingOrderItemsRefs {
    final manager = $$WashingOrderItemsTableTableManager(
      $_db,
      $_db.washingOrderItems,
    ).filter((f) => f.lotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _washingOrderItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrderDispatchesTable, List<OrderDispatch>>
  _orderDispatchesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderDispatches,
    aliasName: 'order_lots__id__order_dispatches__lot_id',
  );

  $$OrderDispatchesTableProcessedTableManager get orderDispatchesRefs {
    final manager = $$OrderDispatchesTableTableManager(
      $_db,
      $_db.orderDispatches,
    ).filter((f) => f.lotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _orderDispatchesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InventoryConsumptionTable,
    List<InventoryConsumptionData>
  >
  _inventoryConsumptionRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryConsumption,
        aliasName: 'order_lots__id__inventory_consumption__lot_id',
      );

  $$InventoryConsumptionTableProcessedTableManager
  get inventoryConsumptionRefs {
    final manager = $$InventoryConsumptionTableTableManager(
      $_db,
      $_db.inventoryConsumption,
    ).filter((f) => f.lotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryConsumptionRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrderLotsTableFilterComposer
    extends Composer<_$AppDatabase, $OrderLotsTable> {
  $$OrderLotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lotNumber => $composableBuilder(
    column: $table.lotNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lotPieces => $composableBuilder(
    column: $table.lotPieces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preWashStatus => $composableBuilder(
    column: $table.preWashStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  $$WashingOrdersTableFilterComposer get orderId {
    final $$WashingOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableFilterComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> washingOrderItemsRefs(
    Expression<bool> Function($$WashingOrderItemsTableFilterComposer f) f,
  ) {
    final $$WashingOrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.washingOrderItems,
      getReferencedColumn: (t) => t.lotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.washingOrderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> orderDispatchesRefs(
    Expression<bool> Function($$OrderDispatchesTableFilterComposer f) f,
  ) {
    final $$OrderDispatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderDispatches,
      getReferencedColumn: (t) => t.lotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderDispatchesTableFilterComposer(
            $db: $db,
            $table: $db.orderDispatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inventoryConsumptionRefs(
    Expression<bool> Function($$InventoryConsumptionTableFilterComposer f) f,
  ) {
    final $$InventoryConsumptionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryConsumption,
      getReferencedColumn: (t) => t.lotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryConsumptionTableFilterComposer(
            $db: $db,
            $table: $db.inventoryConsumption,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrderLotsTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderLotsTable> {
  $$OrderLotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lotNumber => $composableBuilder(
    column: $table.lotNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lotPieces => $composableBuilder(
    column: $table.lotPieces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preWashStatus => $composableBuilder(
    column: $table.preWashStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  $$WashingOrdersTableOrderingComposer get orderId {
    final $$WashingOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderLotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderLotsTable> {
  $$OrderLotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lotNumber =>
      $composableBuilder(column: $table.lotNumber, builder: (column) => column);

  GeneratedColumn<int> get lotPieces =>
      $composableBuilder(column: $table.lotPieces, builder: (column) => column);

  GeneratedColumn<String> get preWashStatus => $composableBuilder(
    column: $table.preWashStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  $$WashingOrdersTableAnnotationComposer get orderId {
    final $$WashingOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> washingOrderItemsRefs<T extends Object>(
    Expression<T> Function($$WashingOrderItemsTableAnnotationComposer a) f,
  ) {
    final $$WashingOrderItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.washingOrderItems,
          getReferencedColumn: (t) => t.lotId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WashingOrderItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.washingOrderItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> orderDispatchesRefs<T extends Object>(
    Expression<T> Function($$OrderDispatchesTableAnnotationComposer a) f,
  ) {
    final $$OrderDispatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderDispatches,
      getReferencedColumn: (t) => t.lotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderDispatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.orderDispatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inventoryConsumptionRefs<T extends Object>(
    Expression<T> Function($$InventoryConsumptionTableAnnotationComposer a) f,
  ) {
    final $$InventoryConsumptionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryConsumption,
          getReferencedColumn: (t) => t.lotId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryConsumptionTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryConsumption,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OrderLotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderLotsTable,
          OrderLot,
          $$OrderLotsTableFilterComposer,
          $$OrderLotsTableOrderingComposer,
          $$OrderLotsTableAnnotationComposer,
          $$OrderLotsTableCreateCompanionBuilder,
          $$OrderLotsTableUpdateCompanionBuilder,
          (OrderLot, $$OrderLotsTableReferences),
          OrderLot,
          PrefetchHooks Function({
            bool orderId,
            bool washingOrderItemsRefs,
            bool orderDispatchesRefs,
            bool inventoryConsumptionRefs,
          })
        > {
  $$OrderLotsTableTableManager(_$AppDatabase db, $OrderLotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderLotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderLotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderLotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> lotNumber = const Value.absent(),
                Value<int> lotPieces = const Value.absent(),
                Value<String> preWashStatus = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderLotsCompanion(
                id: id,
                orderId: orderId,
                lotNumber: lotNumber,
                lotPieces: lotPieces,
                preWashStatus: preWashStatus,
                remarks: remarks,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orderId,
                required String lotNumber,
                required int lotPieces,
                required String preWashStatus,
                Value<String?> remarks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderLotsCompanion.insert(
                id: id,
                orderId: orderId,
                lotNumber: lotNumber,
                lotPieces: lotPieces,
                preWashStatus: preWashStatus,
                remarks: remarks,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderLotsTable, OrderLot>(table),
                  $$OrderLotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                orderId = false,
                washingOrderItemsRefs = false,
                orderDispatchesRefs = false,
                inventoryConsumptionRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (washingOrderItemsRefs) db.washingOrderItems,
                    if (orderDispatchesRefs) db.orderDispatches,
                    if (inventoryConsumptionRefs) db.inventoryConsumption,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (orderId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.orderId,
                                    referencedTable: $$OrderLotsTableReferences
                                        ._orderIdTable(db),
                                    referencedColumn: $$OrderLotsTableReferences
                                        ._orderIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (washingOrderItemsRefs)
                        await $_getPrefetchedData<
                          OrderLot,
                          $OrderLotsTable,
                          WashingOrderItem
                        >(
                          currentTable: table,
                          referencedTable: $$OrderLotsTableReferences
                              ._washingOrderItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrderLotsTableReferences(
                                db,
                                table,
                                p0,
                              ).washingOrderItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lotId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (orderDispatchesRefs)
                        await $_getPrefetchedData<
                          OrderLot,
                          $OrderLotsTable,
                          OrderDispatch
                        >(
                          currentTable: table,
                          referencedTable: $$OrderLotsTableReferences
                              ._orderDispatchesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrderLotsTableReferences(
                                db,
                                table,
                                p0,
                              ).orderDispatchesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lotId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (inventoryConsumptionRefs)
                        await $_getPrefetchedData<
                          OrderLot,
                          $OrderLotsTable,
                          InventoryConsumptionData
                        >(
                          currentTable: table,
                          referencedTable: $$OrderLotsTableReferences
                              ._inventoryConsumptionRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrderLotsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryConsumptionRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lotId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrderLotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderLotsTable,
      OrderLot,
      $$OrderLotsTableFilterComposer,
      $$OrderLotsTableOrderingComposer,
      $$OrderLotsTableAnnotationComposer,
      $$OrderLotsTableCreateCompanionBuilder,
      $$OrderLotsTableUpdateCompanionBuilder,
      (OrderLot, $$OrderLotsTableReferences),
      OrderLot,
      PrefetchHooks Function({
        bool orderId,
        bool washingOrderItemsRefs,
        bool orderDispatchesRefs,
        bool inventoryConsumptionRefs,
      })
    >;
typedef $$WashingProcessesTableCreateCompanionBuilder =
    WashingProcessesCompanion Function({
      required String id,
      required String processCode,
      required String processName,
      required double defaultRate,
      Value<int> rowid,
    });
typedef $$WashingProcessesTableUpdateCompanionBuilder =
    WashingProcessesCompanion Function({
      Value<String> id,
      Value<String> processCode,
      Value<String> processName,
      Value<double> defaultRate,
      Value<int> rowid,
    });

class $$WashingProcessesTableFilterComposer
    extends Composer<_$AppDatabase, $WashingProcessesTable> {
  $$WashingProcessesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get processCode => $composableBuilder(
    column: $table.processCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get processName => $composableBuilder(
    column: $table.processName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultRate => $composableBuilder(
    column: $table.defaultRate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WashingProcessesTableOrderingComposer
    extends Composer<_$AppDatabase, $WashingProcessesTable> {
  $$WashingProcessesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get processCode => $composableBuilder(
    column: $table.processCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get processName => $composableBuilder(
    column: $table.processName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultRate => $composableBuilder(
    column: $table.defaultRate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WashingProcessesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WashingProcessesTable> {
  $$WashingProcessesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get processCode => $composableBuilder(
    column: $table.processCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get processName => $composableBuilder(
    column: $table.processName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultRate => $composableBuilder(
    column: $table.defaultRate,
    builder: (column) => column,
  );
}

class $$WashingProcessesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WashingProcessesTable,
          WashingProcess,
          $$WashingProcessesTableFilterComposer,
          $$WashingProcessesTableOrderingComposer,
          $$WashingProcessesTableAnnotationComposer,
          $$WashingProcessesTableCreateCompanionBuilder,
          $$WashingProcessesTableUpdateCompanionBuilder,
          (
            WashingProcess,
            BaseReferences<
              _$AppDatabase,
              $WashingProcessesTable,
              WashingProcess
            >,
          ),
          WashingProcess,
          PrefetchHooks Function()
        > {
  $$WashingProcessesTableTableManager(
    _$AppDatabase db,
    $WashingProcessesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WashingProcessesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WashingProcessesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WashingProcessesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> processCode = const Value.absent(),
                Value<String> processName = const Value.absent(),
                Value<double> defaultRate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WashingProcessesCompanion(
                id: id,
                processCode: processCode,
                processName: processName,
                defaultRate: defaultRate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String processCode,
                required String processName,
                required double defaultRate,
                Value<int> rowid = const Value.absent(),
              }) => WashingProcessesCompanion.insert(
                id: id,
                processCode: processCode,
                processName: processName,
                defaultRate: defaultRate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WashingProcessesTable, WashingProcess>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WashingProcessesTable,
                    WashingProcess
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WashingProcessesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WashingProcessesTable,
      WashingProcess,
      $$WashingProcessesTableFilterComposer,
      $$WashingProcessesTableOrderingComposer,
      $$WashingProcessesTableAnnotationComposer,
      $$WashingProcessesTableCreateCompanionBuilder,
      $$WashingProcessesTableUpdateCompanionBuilder,
      (
        WashingProcess,
        BaseReferences<_$AppDatabase, $WashingProcessesTable, WashingProcess>,
      ),
      WashingProcess,
      PrefetchHooks Function()
    >;
typedef $$WashingOrderItemsTableCreateCompanionBuilder =
    WashingOrderItemsCompanion Function({
      required String id,
      required String lotId,
      required String processCode,
      required int quantity,
      required double rateApplied,
      required double totalAmount,
      Value<int> rowid,
    });
typedef $$WashingOrderItemsTableUpdateCompanionBuilder =
    WashingOrderItemsCompanion Function({
      Value<String> id,
      Value<String> lotId,
      Value<String> processCode,
      Value<int> quantity,
      Value<double> rateApplied,
      Value<double> totalAmount,
      Value<int> rowid,
    });

final class $$WashingOrderItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WashingOrderItemsTable,
          WashingOrderItem
        > {
  $$WashingOrderItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OrderLotsTable _lotIdTable(_$AppDatabase db) =>
      db.orderLots.createAlias('washing_order_items__lot_id__order_lots__id');

  $$OrderLotsTableProcessedTableManager get lotId {
    final $_column = $_itemColumn<String>('lot_id')!;

    final manager = $$OrderLotsTableTableManager(
      $_db,
      $_db.orderLots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WashingOrderItemsTableFilterComposer
    extends Composer<_$AppDatabase, $WashingOrderItemsTable> {
  $$WashingOrderItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get processCode => $composableBuilder(
    column: $table.processCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rateApplied => $composableBuilder(
    column: $table.rateApplied,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  $$OrderLotsTableFilterComposer get lotId {
    final $$OrderLotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableFilterComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WashingOrderItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $WashingOrderItemsTable> {
  $$WashingOrderItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get processCode => $composableBuilder(
    column: $table.processCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rateApplied => $composableBuilder(
    column: $table.rateApplied,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrderLotsTableOrderingComposer get lotId {
    final $$OrderLotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableOrderingComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WashingOrderItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WashingOrderItemsTable> {
  $$WashingOrderItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get processCode => $composableBuilder(
    column: $table.processCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get rateApplied => $composableBuilder(
    column: $table.rateApplied,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  $$OrderLotsTableAnnotationComposer get lotId {
    final $$OrderLotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WashingOrderItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WashingOrderItemsTable,
          WashingOrderItem,
          $$WashingOrderItemsTableFilterComposer,
          $$WashingOrderItemsTableOrderingComposer,
          $$WashingOrderItemsTableAnnotationComposer,
          $$WashingOrderItemsTableCreateCompanionBuilder,
          $$WashingOrderItemsTableUpdateCompanionBuilder,
          (WashingOrderItem, $$WashingOrderItemsTableReferences),
          WashingOrderItem,
          PrefetchHooks Function({bool lotId})
        > {
  $$WashingOrderItemsTableTableManager(
    _$AppDatabase db,
    $WashingOrderItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WashingOrderItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WashingOrderItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WashingOrderItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> lotId = const Value.absent(),
                Value<String> processCode = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<double> rateApplied = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WashingOrderItemsCompanion(
                id: id,
                lotId: lotId,
                processCode: processCode,
                quantity: quantity,
                rateApplied: rateApplied,
                totalAmount: totalAmount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String lotId,
                required String processCode,
                required int quantity,
                required double rateApplied,
                required double totalAmount,
                Value<int> rowid = const Value.absent(),
              }) => WashingOrderItemsCompanion.insert(
                id: id,
                lotId: lotId,
                processCode: processCode,
                quantity: quantity,
                rateApplied: rateApplied,
                totalAmount: totalAmount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WashingOrderItemsTable, WashingOrderItem>(table),
                  $$WashingOrderItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (lotId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lotId,
                                referencedTable:
                                    $$WashingOrderItemsTableReferences
                                        ._lotIdTable(db),
                                referencedColumn:
                                    $$WashingOrderItemsTableReferences
                                        ._lotIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WashingOrderItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WashingOrderItemsTable,
      WashingOrderItem,
      $$WashingOrderItemsTableFilterComposer,
      $$WashingOrderItemsTableOrderingComposer,
      $$WashingOrderItemsTableAnnotationComposer,
      $$WashingOrderItemsTableCreateCompanionBuilder,
      $$WashingOrderItemsTableUpdateCompanionBuilder,
      (WashingOrderItem, $$WashingOrderItemsTableReferences),
      WashingOrderItem,
      PrefetchHooks Function({bool lotId})
    >;
typedef $$OrderDispatchesTableCreateCompanionBuilder =
    OrderDispatchesCompanion Function({
      required String id,
      required String orderId,
      required String lotId,
      required int dispatchDate,
      required String receivingFirm,
      required String challanNumber,
      required int quantity,
      Value<String?> gatePassSignature,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$OrderDispatchesTableUpdateCompanionBuilder =
    OrderDispatchesCompanion Function({
      Value<String> id,
      Value<String> orderId,
      Value<String> lotId,
      Value<int> dispatchDate,
      Value<String> receivingFirm,
      Value<String> challanNumber,
      Value<int> quantity,
      Value<String?> gatePassSignature,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$OrderDispatchesTableReferences
    extends
        BaseReferences<_$AppDatabase, $OrderDispatchesTable, OrderDispatch> {
  $$OrderDispatchesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WashingOrdersTable _orderIdTable(_$AppDatabase db) => db.washingOrders
      .createAlias('order_dispatches__order_id__washing_orders__id');

  $$WashingOrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<String>('order_id')!;

    final manager = $$WashingOrdersTableTableManager(
      $_db,
      $_db.washingOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrderLotsTable _lotIdTable(_$AppDatabase db) =>
      db.orderLots.createAlias('order_dispatches__lot_id__order_lots__id');

  $$OrderLotsTableProcessedTableManager get lotId {
    final $_column = $_itemColumn<String>('lot_id')!;

    final manager = $$OrderLotsTableTableManager(
      $_db,
      $_db.orderLots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OrderDispatchesTableFilterComposer
    extends Composer<_$AppDatabase, $OrderDispatchesTable> {
  $$OrderDispatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dispatchDate => $composableBuilder(
    column: $table.dispatchDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receivingFirm => $composableBuilder(
    column: $table.receivingFirm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challanNumber => $composableBuilder(
    column: $table.challanNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gatePassSignature => $composableBuilder(
    column: $table.gatePassSignature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$WashingOrdersTableFilterComposer get orderId {
    final $$WashingOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableFilterComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderLotsTableFilterComposer get lotId {
    final $$OrderLotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableFilterComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderDispatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderDispatchesTable> {
  $$OrderDispatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dispatchDate => $composableBuilder(
    column: $table.dispatchDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receivingFirm => $composableBuilder(
    column: $table.receivingFirm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challanNumber => $composableBuilder(
    column: $table.challanNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gatePassSignature => $composableBuilder(
    column: $table.gatePassSignature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$WashingOrdersTableOrderingComposer get orderId {
    final $$WashingOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderLotsTableOrderingComposer get lotId {
    final $$OrderLotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableOrderingComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderDispatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderDispatchesTable> {
  $$OrderDispatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dispatchDate => $composableBuilder(
    column: $table.dispatchDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receivingFirm => $composableBuilder(
    column: $table.receivingFirm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get challanNumber => $composableBuilder(
    column: $table.challanNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get gatePassSignature => $composableBuilder(
    column: $table.gatePassSignature,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$WashingOrdersTableAnnotationComposer get orderId {
    final $$WashingOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderLotsTableAnnotationComposer get lotId {
    final $$OrderLotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderDispatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderDispatchesTable,
          OrderDispatch,
          $$OrderDispatchesTableFilterComposer,
          $$OrderDispatchesTableOrderingComposer,
          $$OrderDispatchesTableAnnotationComposer,
          $$OrderDispatchesTableCreateCompanionBuilder,
          $$OrderDispatchesTableUpdateCompanionBuilder,
          (OrderDispatch, $$OrderDispatchesTableReferences),
          OrderDispatch,
          PrefetchHooks Function({bool orderId, bool lotId})
        > {
  $$OrderDispatchesTableTableManager(
    _$AppDatabase db,
    $OrderDispatchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderDispatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderDispatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderDispatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> lotId = const Value.absent(),
                Value<int> dispatchDate = const Value.absent(),
                Value<String> receivingFirm = const Value.absent(),
                Value<String> challanNumber = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String?> gatePassSignature = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderDispatchesCompanion(
                id: id,
                orderId: orderId,
                lotId: lotId,
                dispatchDate: dispatchDate,
                receivingFirm: receivingFirm,
                challanNumber: challanNumber,
                quantity: quantity,
                gatePassSignature: gatePassSignature,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orderId,
                required String lotId,
                required int dispatchDate,
                required String receivingFirm,
                required String challanNumber,
                required int quantity,
                Value<String?> gatePassSignature = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderDispatchesCompanion.insert(
                id: id,
                orderId: orderId,
                lotId: lotId,
                dispatchDate: dispatchDate,
                receivingFirm: receivingFirm,
                challanNumber: challanNumber,
                quantity: quantity,
                gatePassSignature: gatePassSignature,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderDispatchesTable, OrderDispatch>(table),
                  $$OrderDispatchesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderId = false, lotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.orderId,
                                referencedTable:
                                    $$OrderDispatchesTableReferences
                                        ._orderIdTable(db),
                                referencedColumn:
                                    $$OrderDispatchesTableReferences
                                        ._orderIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (lotId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lotId,
                                referencedTable:
                                    $$OrderDispatchesTableReferences
                                        ._lotIdTable(db),
                                referencedColumn:
                                    $$OrderDispatchesTableReferences
                                        ._lotIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$OrderDispatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderDispatchesTable,
      OrderDispatch,
      $$OrderDispatchesTableFilterComposer,
      $$OrderDispatchesTableOrderingComposer,
      $$OrderDispatchesTableAnnotationComposer,
      $$OrderDispatchesTableCreateCompanionBuilder,
      $$OrderDispatchesTableUpdateCompanionBuilder,
      (OrderDispatch, $$OrderDispatchesTableReferences),
      OrderDispatch,
      PrefetchHooks Function({bool orderId, bool lotId})
    >;
typedef $$InvoicesTableCreateCompanionBuilder =
    InvoicesCompanion Function({
      required String id,
      required String invoiceNumber,
      required String customerId,
      required String orderId,
      required int invoiceDate,
      required double subtotal,
      Value<double> discountAmount,
      Value<double> taxAmount,
      required double finalTotal,
      Value<String?> challanNumber,
      required String status,
      Value<int> rowid,
    });
typedef $$InvoicesTableUpdateCompanionBuilder =
    InvoicesCompanion Function({
      Value<String> id,
      Value<String> invoiceNumber,
      Value<String> customerId,
      Value<String> orderId,
      Value<int> invoiceDate,
      Value<double> subtotal,
      Value<double> discountAmount,
      Value<double> taxAmount,
      Value<double> finalTotal,
      Value<String?> challanNumber,
      Value<String> status,
      Value<int> rowid,
    });

final class $$InvoicesTableReferences
    extends BaseReferences<_$AppDatabase, $InvoicesTable, Invoice> {
  $$InvoicesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('invoices__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WashingOrdersTable _orderIdTable(_$AppDatabase db) =>
      db.washingOrders.createAlias('invoices__order_id__washing_orders__id');

  $$WashingOrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<String>('order_id')!;

    final manager = $$WashingOrdersTableTableManager(
      $_db,
      $_db.washingOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InvoicesTableFilterComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taxAmount => $composableBuilder(
    column: $table.taxAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get finalTotal => $composableBuilder(
    column: $table.finalTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challanNumber => $composableBuilder(
    column: $table.challanNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WashingOrdersTableFilterComposer get orderId {
    final $$WashingOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableFilterComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoicesTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taxAmount => $composableBuilder(
    column: $table.taxAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get finalTotal => $composableBuilder(
    column: $table.finalTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challanNumber => $composableBuilder(
    column: $table.challanNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WashingOrdersTableOrderingComposer get orderId {
    final $$WashingOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get taxAmount =>
      $composableBuilder(column: $table.taxAmount, builder: (column) => column);

  GeneratedColumn<double> get finalTotal => $composableBuilder(
    column: $table.finalTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get challanNumber => $composableBuilder(
    column: $table.challanNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WashingOrdersTableAnnotationComposer get orderId {
    final $$WashingOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.washingOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WashingOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.washingOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvoicesTable,
          Invoice,
          $$InvoicesTableFilterComposer,
          $$InvoicesTableOrderingComposer,
          $$InvoicesTableAnnotationComposer,
          $$InvoicesTableCreateCompanionBuilder,
          $$InvoicesTableUpdateCompanionBuilder,
          (Invoice, $$InvoicesTableReferences),
          Invoice,
          PrefetchHooks Function({bool customerId, bool orderId})
        > {
  $$InvoicesTableTableManager(_$AppDatabase db, $InvoicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvoicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> invoiceNumber = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<int> invoiceDate = const Value.absent(),
                Value<double> subtotal = const Value.absent(),
                Value<double> discountAmount = const Value.absent(),
                Value<double> taxAmount = const Value.absent(),
                Value<double> finalTotal = const Value.absent(),
                Value<String?> challanNumber = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoicesCompanion(
                id: id,
                invoiceNumber: invoiceNumber,
                customerId: customerId,
                orderId: orderId,
                invoiceDate: invoiceDate,
                subtotal: subtotal,
                discountAmount: discountAmount,
                taxAmount: taxAmount,
                finalTotal: finalTotal,
                challanNumber: challanNumber,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String invoiceNumber,
                required String customerId,
                required String orderId,
                required int invoiceDate,
                required double subtotal,
                Value<double> discountAmount = const Value.absent(),
                Value<double> taxAmount = const Value.absent(),
                required double finalTotal,
                Value<String?> challanNumber = const Value.absent(),
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => InvoicesCompanion.insert(
                id: id,
                invoiceNumber: invoiceNumber,
                customerId: customerId,
                orderId: orderId,
                invoiceDate: invoiceDate,
                subtotal: subtotal,
                discountAmount: discountAmount,
                taxAmount: taxAmount,
                finalTotal: finalTotal,
                challanNumber: challanNumber,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InvoicesTable, Invoice>(table),
                  $$InvoicesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customerId = false, orderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (customerId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.customerId,
                                referencedTable: $$InvoicesTableReferences
                                    ._customerIdTable(db),
                                referencedColumn: $$InvoicesTableReferences
                                    ._customerIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (orderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.orderId,
                                referencedTable: $$InvoicesTableReferences
                                    ._orderIdTable(db),
                                referencedColumn: $$InvoicesTableReferences
                                    ._orderIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InvoicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvoicesTable,
      Invoice,
      $$InvoicesTableFilterComposer,
      $$InvoicesTableOrderingComposer,
      $$InvoicesTableAnnotationComposer,
      $$InvoicesTableCreateCompanionBuilder,
      $$InvoicesTableUpdateCompanionBuilder,
      (Invoice, $$InvoicesTableReferences),
      Invoice,
      PrefetchHooks Function({bool customerId, bool orderId})
    >;
typedef $$CustomerTransactionsTableCreateCompanionBuilder =
    CustomerTransactionsCompanion Function({
      required String id,
      required String customerId,
      required int transactionDate,
      required String transactionType,
      Value<String?> referenceId,
      Value<double> debitAmount,
      Value<double> creditAmount,
      required double balanceAfter,
      Value<String?> paymentMode,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$CustomerTransactionsTableUpdateCompanionBuilder =
    CustomerTransactionsCompanion Function({
      Value<String> id,
      Value<String> customerId,
      Value<int> transactionDate,
      Value<String> transactionType,
      Value<String?> referenceId,
      Value<double> debitAmount,
      Value<double> creditAmount,
      Value<double> balanceAfter,
      Value<String?> paymentMode,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$CustomerTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomerTransactionsTable,
          CustomerTransaction
        > {
  $$CustomerTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomersTable _customerIdTable(_$AppDatabase db) => db.customers
      .createAlias('customer_transactions__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomerTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerTransactionsTable> {
  $$CustomerTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerTransactionsTable> {
  $$CustomerTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerTransactionsTable> {
  $$CustomerTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerTransactionsTable,
          CustomerTransaction,
          $$CustomerTransactionsTableFilterComposer,
          $$CustomerTransactionsTableOrderingComposer,
          $$CustomerTransactionsTableAnnotationComposer,
          $$CustomerTransactionsTableCreateCompanionBuilder,
          $$CustomerTransactionsTableUpdateCompanionBuilder,
          (CustomerTransaction, $$CustomerTransactionsTableReferences),
          CustomerTransaction,
          PrefetchHooks Function({bool customerId})
        > {
  $$CustomerTransactionsTableTableManager(
    _$AppDatabase db,
    $CustomerTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CustomerTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<int> transactionDate = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String?> referenceId = const Value.absent(),
                Value<double> debitAmount = const Value.absent(),
                Value<double> creditAmount = const Value.absent(),
                Value<double> balanceAfter = const Value.absent(),
                Value<String?> paymentMode = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerTransactionsCompanion(
                id: id,
                customerId: customerId,
                transactionDate: transactionDate,
                transactionType: transactionType,
                referenceId: referenceId,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                balanceAfter: balanceAfter,
                paymentMode: paymentMode,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String customerId,
                required int transactionDate,
                required String transactionType,
                Value<String?> referenceId = const Value.absent(),
                Value<double> debitAmount = const Value.absent(),
                Value<double> creditAmount = const Value.absent(),
                required double balanceAfter,
                Value<String?> paymentMode = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerTransactionsCompanion.insert(
                id: id,
                customerId: customerId,
                transactionDate: transactionDate,
                transactionType: transactionType,
                referenceId: referenceId,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                balanceAfter: balanceAfter,
                paymentMode: paymentMode,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomerTransactionsTable, CustomerTransaction>(
                    table,
                  ),
                  $$CustomerTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (customerId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.customerId,
                                referencedTable:
                                    $$CustomerTransactionsTableReferences
                                        ._customerIdTable(db),
                                referencedColumn:
                                    $$CustomerTransactionsTableReferences
                                        ._customerIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustomerTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerTransactionsTable,
      CustomerTransaction,
      $$CustomerTransactionsTableFilterComposer,
      $$CustomerTransactionsTableOrderingComposer,
      $$CustomerTransactionsTableAnnotationComposer,
      $$CustomerTransactionsTableCreateCompanionBuilder,
      $$CustomerTransactionsTableUpdateCompanionBuilder,
      (CustomerTransaction, $$CustomerTransactionsTableReferences),
      CustomerTransaction,
      PrefetchHooks Function({bool customerId})
    >;
typedef $$VendorsTableCreateCompanionBuilder =
    VendorsCompanion Function({
      required String id,
      required String vendorName,
      required String mobileNumber,
      Value<String?> gstNumber,
      Value<double> openingBalance,
      Value<int> rowid,
    });
typedef $$VendorsTableUpdateCompanionBuilder =
    VendorsCompanion Function({
      Value<String> id,
      Value<String> vendorName,
      Value<String> mobileNumber,
      Value<String?> gstNumber,
      Value<double> openingBalance,
      Value<int> rowid,
    });

final class $$VendorsTableReferences
    extends BaseReferences<_$AppDatabase, $VendorsTable, Vendor> {
  $$VendorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VendorTransactionsTable, List<VendorTransaction>>
  _vendorTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vendorTransactions,
        aliasName: 'vendors__id__vendor_transactions__vendor_id',
      );

  $$VendorTransactionsTableProcessedTableManager get vendorTransactionsRefs {
    final manager = $$VendorTransactionsTableTableManager(
      $_db,
      $_db.vendorTransactions,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vendorTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MaterialPurchasesTable, List<MaterialPurchase>>
  _materialPurchasesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.materialPurchases,
        aliasName: 'vendors__id__material_purchases__vendor_id',
      );

  $$MaterialPurchasesTableProcessedTableManager get materialPurchasesRefs {
    final manager = $$MaterialPurchasesTableTableManager(
      $_db,
      $_db.materialPurchases,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _materialPurchasesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VendorsTableFilterComposer
    extends Composer<_$AppDatabase, $VendorsTable> {
  $$VendorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vendorName => $composableBuilder(
    column: $table.vendorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get openingBalance => $composableBuilder(
    column: $table.openingBalance,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vendorTransactionsRefs(
    Expression<bool> Function($$VendorTransactionsTableFilterComposer f) f,
  ) {
    final $$VendorTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorTransactions,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.vendorTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> materialPurchasesRefs(
    Expression<bool> Function($$MaterialPurchasesTableFilterComposer f) f,
  ) {
    final $$MaterialPurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materialPurchases,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialPurchasesTableFilterComposer(
            $db: $db,
            $table: $db.materialPurchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VendorsTableOrderingComposer
    extends Composer<_$AppDatabase, $VendorsTable> {
  $$VendorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vendorName => $composableBuilder(
    column: $table.vendorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get openingBalance => $composableBuilder(
    column: $table.openingBalance,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VendorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VendorsTable> {
  $$VendorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vendorName => $composableBuilder(
    column: $table.vendorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gstNumber =>
      $composableBuilder(column: $table.gstNumber, builder: (column) => column);

  GeneratedColumn<double> get openingBalance => $composableBuilder(
    column: $table.openingBalance,
    builder: (column) => column,
  );

  Expression<T> vendorTransactionsRefs<T extends Object>(
    Expression<T> Function($$VendorTransactionsTableAnnotationComposer a) f,
  ) {
    final $$VendorTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vendorTransactions,
          getReferencedColumn: (t) => t.vendorId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VendorTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.vendorTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> materialPurchasesRefs<T extends Object>(
    Expression<T> Function($$MaterialPurchasesTableAnnotationComposer a) f,
  ) {
    final $$MaterialPurchasesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.materialPurchases,
          getReferencedColumn: (t) => t.vendorId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaterialPurchasesTableAnnotationComposer(
                $db: $db,
                $table: $db.materialPurchases,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VendorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VendorsTable,
          Vendor,
          $$VendorsTableFilterComposer,
          $$VendorsTableOrderingComposer,
          $$VendorsTableAnnotationComposer,
          $$VendorsTableCreateCompanionBuilder,
          $$VendorsTableUpdateCompanionBuilder,
          (Vendor, $$VendorsTableReferences),
          Vendor,
          PrefetchHooks Function({
            bool vendorTransactionsRefs,
            bool materialPurchasesRefs,
          })
        > {
  $$VendorsTableTableManager(_$AppDatabase db, $VendorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VendorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VendorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VendorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vendorName = const Value.absent(),
                Value<String> mobileNumber = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<double> openingBalance = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorsCompanion(
                id: id,
                vendorName: vendorName,
                mobileNumber: mobileNumber,
                gstNumber: gstNumber,
                openingBalance: openingBalance,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vendorName,
                required String mobileNumber,
                Value<String?> gstNumber = const Value.absent(),
                Value<double> openingBalance = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorsCompanion.insert(
                id: id,
                vendorName: vendorName,
                mobileNumber: mobileNumber,
                gstNumber: gstNumber,
                openingBalance: openingBalance,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VendorsTable, Vendor>(table),
                  $$VendorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vendorTransactionsRefs = false,
                materialPurchasesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (vendorTransactionsRefs) db.vendorTransactions,
                    if (materialPurchasesRefs) db.materialPurchases,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (vendorTransactionsRefs)
                        await $_getPrefetchedData<
                          Vendor,
                          $VendorsTable,
                          VendorTransaction
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._vendorTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).vendorTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vendorId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (materialPurchasesRefs)
                        await $_getPrefetchedData<
                          Vendor,
                          $VendorsTable,
                          MaterialPurchase
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._materialPurchasesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).materialPurchasesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vendorId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VendorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VendorsTable,
      Vendor,
      $$VendorsTableFilterComposer,
      $$VendorsTableOrderingComposer,
      $$VendorsTableAnnotationComposer,
      $$VendorsTableCreateCompanionBuilder,
      $$VendorsTableUpdateCompanionBuilder,
      (Vendor, $$VendorsTableReferences),
      Vendor,
      PrefetchHooks Function({
        bool vendorTransactionsRefs,
        bool materialPurchasesRefs,
      })
    >;
typedef $$VendorTransactionsTableCreateCompanionBuilder =
    VendorTransactionsCompanion Function({
      required String id,
      required String vendorId,
      required int transactionDate,
      required String transactionType,
      Value<String?> referenceId,
      Value<double> debitAmount,
      Value<double> creditAmount,
      required double balanceAfter,
      Value<String?> paymentMode,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$VendorTransactionsTableUpdateCompanionBuilder =
    VendorTransactionsCompanion Function({
      Value<String> id,
      Value<String> vendorId,
      Value<int> transactionDate,
      Value<String> transactionType,
      Value<String?> referenceId,
      Value<double> debitAmount,
      Value<double> creditAmount,
      Value<double> balanceAfter,
      Value<String?> paymentMode,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$VendorTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VendorTransactionsTable,
          VendorTransaction
        > {
  $$VendorTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('vendor_transactions__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager get vendorId {
    final $_column = $_itemColumn<String>('vendor_id')!;

    final manager = $$VendorsTableTableManager(
      $_db,
      $_db.vendors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VendorTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $VendorTransactionsTable> {
  $$VendorTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$VendorsTableFilterComposer get vendorId {
    final $$VendorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableFilterComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VendorTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $VendorTransactionsTable> {
  $$VendorTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$VendorsTableOrderingComposer get vendorId {
    final $$VendorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableOrderingComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VendorTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VendorTransactionsTable> {
  $$VendorTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$VendorsTableAnnotationComposer get vendorId {
    final $$VendorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableAnnotationComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VendorTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VendorTransactionsTable,
          VendorTransaction,
          $$VendorTransactionsTableFilterComposer,
          $$VendorTransactionsTableOrderingComposer,
          $$VendorTransactionsTableAnnotationComposer,
          $$VendorTransactionsTableCreateCompanionBuilder,
          $$VendorTransactionsTableUpdateCompanionBuilder,
          (VendorTransaction, $$VendorTransactionsTableReferences),
          VendorTransaction,
          PrefetchHooks Function({bool vendorId})
        > {
  $$VendorTransactionsTableTableManager(
    _$AppDatabase db,
    $VendorTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VendorTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VendorTransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VendorTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vendorId = const Value.absent(),
                Value<int> transactionDate = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String?> referenceId = const Value.absent(),
                Value<double> debitAmount = const Value.absent(),
                Value<double> creditAmount = const Value.absent(),
                Value<double> balanceAfter = const Value.absent(),
                Value<String?> paymentMode = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorTransactionsCompanion(
                id: id,
                vendorId: vendorId,
                transactionDate: transactionDate,
                transactionType: transactionType,
                referenceId: referenceId,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                balanceAfter: balanceAfter,
                paymentMode: paymentMode,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vendorId,
                required int transactionDate,
                required String transactionType,
                Value<String?> referenceId = const Value.absent(),
                Value<double> debitAmount = const Value.absent(),
                Value<double> creditAmount = const Value.absent(),
                required double balanceAfter,
                Value<String?> paymentMode = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorTransactionsCompanion.insert(
                id: id,
                vendorId: vendorId,
                transactionDate: transactionDate,
                transactionType: transactionType,
                referenceId: referenceId,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                balanceAfter: balanceAfter,
                paymentMode: paymentMode,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VendorTransactionsTable, VendorTransaction>(
                    table,
                  ),
                  $$VendorTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vendorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vendorId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vendorId,
                                referencedTable:
                                    $$VendorTransactionsTableReferences
                                        ._vendorIdTable(db),
                                referencedColumn:
                                    $$VendorTransactionsTableReferences
                                        ._vendorIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VendorTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VendorTransactionsTable,
      VendorTransaction,
      $$VendorTransactionsTableFilterComposer,
      $$VendorTransactionsTableOrderingComposer,
      $$VendorTransactionsTableAnnotationComposer,
      $$VendorTransactionsTableCreateCompanionBuilder,
      $$VendorTransactionsTableUpdateCompanionBuilder,
      (VendorTransaction, $$VendorTransactionsTableReferences),
      VendorTransaction,
      PrefetchHooks Function({bool vendorId})
    >;
typedef $$RawMaterialsTableCreateCompanionBuilder =
    RawMaterialsCompanion Function({
      required String id,
      required String materialCode,
      required String materialName,
      required String unitOfMeasure,
      Value<double> currentStock,
      Value<double> reorderLevel,
      Value<int> rowid,
    });
typedef $$RawMaterialsTableUpdateCompanionBuilder =
    RawMaterialsCompanion Function({
      Value<String> id,
      Value<String> materialCode,
      Value<String> materialName,
      Value<String> unitOfMeasure,
      Value<double> currentStock,
      Value<double> reorderLevel,
      Value<int> rowid,
    });

final class $$RawMaterialsTableReferences
    extends BaseReferences<_$AppDatabase, $RawMaterialsTable, RawMaterial> {
  $$RawMaterialsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $MaterialPurchaseItemsTable,
    List<MaterialPurchaseItem>
  >
  _materialPurchaseItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.materialPurchaseItems,
        aliasName: 'raw_materials__id__material_purchase_items__material_id',
      );

  $$MaterialPurchaseItemsTableProcessedTableManager
  get materialPurchaseItemsRefs {
    final manager = $$MaterialPurchaseItemsTableTableManager(
      $_db,
      $_db.materialPurchaseItems,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _materialPurchaseItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InventoryConsumptionTable,
    List<InventoryConsumptionData>
  >
  _inventoryConsumptionRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryConsumption,
        aliasName: 'raw_materials__id__inventory_consumption__material_id',
      );

  $$InventoryConsumptionTableProcessedTableManager
  get inventoryConsumptionRefs {
    final manager = $$InventoryConsumptionTableTableManager(
      $_db,
      $_db.inventoryConsumption,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryConsumptionRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RawMaterialsTableFilterComposer
    extends Composer<_$AppDatabase, $RawMaterialsTable> {
  $$RawMaterialsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitOfMeasure => $composableBuilder(
    column: $table.unitOfMeasure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentStock => $composableBuilder(
    column: $table.currentStock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get reorderLevel => $composableBuilder(
    column: $table.reorderLevel,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> materialPurchaseItemsRefs(
    Expression<bool> Function($$MaterialPurchaseItemsTableFilterComposer f) f,
  ) {
    final $$MaterialPurchaseItemsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.materialPurchaseItems,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaterialPurchaseItemsTableFilterComposer(
                $db: $db,
                $table: $db.materialPurchaseItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> inventoryConsumptionRefs(
    Expression<bool> Function($$InventoryConsumptionTableFilterComposer f) f,
  ) {
    final $$InventoryConsumptionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryConsumption,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryConsumptionTableFilterComposer(
            $db: $db,
            $table: $db.inventoryConsumption,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RawMaterialsTableOrderingComposer
    extends Composer<_$AppDatabase, $RawMaterialsTable> {
  $$RawMaterialsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitOfMeasure => $composableBuilder(
    column: $table.unitOfMeasure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentStock => $composableBuilder(
    column: $table.currentStock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get reorderLevel => $composableBuilder(
    column: $table.reorderLevel,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RawMaterialsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RawMaterialsTable> {
  $$RawMaterialsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitOfMeasure => $composableBuilder(
    column: $table.unitOfMeasure,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentStock => $composableBuilder(
    column: $table.currentStock,
    builder: (column) => column,
  );

  GeneratedColumn<double> get reorderLevel => $composableBuilder(
    column: $table.reorderLevel,
    builder: (column) => column,
  );

  Expression<T> materialPurchaseItemsRefs<T extends Object>(
    Expression<T> Function($$MaterialPurchaseItemsTableAnnotationComposer a) f,
  ) {
    final $$MaterialPurchaseItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.materialPurchaseItems,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaterialPurchaseItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.materialPurchaseItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inventoryConsumptionRefs<T extends Object>(
    Expression<T> Function($$InventoryConsumptionTableAnnotationComposer a) f,
  ) {
    final $$InventoryConsumptionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryConsumption,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryConsumptionTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryConsumption,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RawMaterialsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RawMaterialsTable,
          RawMaterial,
          $$RawMaterialsTableFilterComposer,
          $$RawMaterialsTableOrderingComposer,
          $$RawMaterialsTableAnnotationComposer,
          $$RawMaterialsTableCreateCompanionBuilder,
          $$RawMaterialsTableUpdateCompanionBuilder,
          (RawMaterial, $$RawMaterialsTableReferences),
          RawMaterial,
          PrefetchHooks Function({
            bool materialPurchaseItemsRefs,
            bool inventoryConsumptionRefs,
          })
        > {
  $$RawMaterialsTableTableManager(_$AppDatabase db, $RawMaterialsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RawMaterialsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RawMaterialsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RawMaterialsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> materialCode = const Value.absent(),
                Value<String> materialName = const Value.absent(),
                Value<String> unitOfMeasure = const Value.absent(),
                Value<double> currentStock = const Value.absent(),
                Value<double> reorderLevel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RawMaterialsCompanion(
                id: id,
                materialCode: materialCode,
                materialName: materialName,
                unitOfMeasure: unitOfMeasure,
                currentStock: currentStock,
                reorderLevel: reorderLevel,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String materialCode,
                required String materialName,
                required String unitOfMeasure,
                Value<double> currentStock = const Value.absent(),
                Value<double> reorderLevel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RawMaterialsCompanion.insert(
                id: id,
                materialCode: materialCode,
                materialName: materialName,
                unitOfMeasure: unitOfMeasure,
                currentStock: currentStock,
                reorderLevel: reorderLevel,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RawMaterialsTable, RawMaterial>(table),
                  $$RawMaterialsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                materialPurchaseItemsRefs = false,
                inventoryConsumptionRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (materialPurchaseItemsRefs) db.materialPurchaseItems,
                    if (inventoryConsumptionRefs) db.inventoryConsumption,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (materialPurchaseItemsRefs)
                        await $_getPrefetchedData<
                          RawMaterial,
                          $RawMaterialsTable,
                          MaterialPurchaseItem
                        >(
                          currentTable: table,
                          referencedTable: $$RawMaterialsTableReferences
                              ._materialPurchaseItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RawMaterialsTableReferences(
                                db,
                                table,
                                p0,
                              ).materialPurchaseItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.materialId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (inventoryConsumptionRefs)
                        await $_getPrefetchedData<
                          RawMaterial,
                          $RawMaterialsTable,
                          InventoryConsumptionData
                        >(
                          currentTable: table,
                          referencedTable: $$RawMaterialsTableReferences
                              ._inventoryConsumptionRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RawMaterialsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryConsumptionRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.materialId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RawMaterialsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RawMaterialsTable,
      RawMaterial,
      $$RawMaterialsTableFilterComposer,
      $$RawMaterialsTableOrderingComposer,
      $$RawMaterialsTableAnnotationComposer,
      $$RawMaterialsTableCreateCompanionBuilder,
      $$RawMaterialsTableUpdateCompanionBuilder,
      (RawMaterial, $$RawMaterialsTableReferences),
      RawMaterial,
      PrefetchHooks Function({
        bool materialPurchaseItemsRefs,
        bool inventoryConsumptionRefs,
      })
    >;
typedef $$MaterialPurchasesTableCreateCompanionBuilder =
    MaterialPurchasesCompanion Function({
      required String id,
      required String purchaseNumber,
      required String vendorId,
      required int purchaseDate,
      required double totalAmount,
      required double paidAmount,
      required double balanceDue,
      Value<int> rowid,
    });
typedef $$MaterialPurchasesTableUpdateCompanionBuilder =
    MaterialPurchasesCompanion Function({
      Value<String> id,
      Value<String> purchaseNumber,
      Value<String> vendorId,
      Value<int> purchaseDate,
      Value<double> totalAmount,
      Value<double> paidAmount,
      Value<double> balanceDue,
      Value<int> rowid,
    });

final class $$MaterialPurchasesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MaterialPurchasesTable,
          MaterialPurchase
        > {
  $$MaterialPurchasesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('material_purchases__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager get vendorId {
    final $_column = $_itemColumn<String>('vendor_id')!;

    final manager = $$VendorsTableTableManager(
      $_db,
      $_db.vendors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MaterialPurchaseItemsTable,
    List<MaterialPurchaseItem>
  >
  _materialPurchaseItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.materialPurchaseItems,
        aliasName:
            'material_purchases__id__material_purchase_items__purchase_id',
      );

  $$MaterialPurchaseItemsTableProcessedTableManager
  get materialPurchaseItemsRefs {
    final manager = $$MaterialPurchaseItemsTableTableManager(
      $_db,
      $_db.materialPurchaseItems,
    ).filter((f) => f.purchaseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _materialPurchaseItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaterialPurchasesTableFilterComposer
    extends Composer<_$AppDatabase, $MaterialPurchasesTable> {
  $$MaterialPurchasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchaseNumber => $composableBuilder(
    column: $table.purchaseNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => ColumnFilters(column),
  );

  $$VendorsTableFilterComposer get vendorId {
    final $$VendorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableFilterComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> materialPurchaseItemsRefs(
    Expression<bool> Function($$MaterialPurchaseItemsTableFilterComposer f) f,
  ) {
    final $$MaterialPurchaseItemsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.materialPurchaseItems,
          getReferencedColumn: (t) => t.purchaseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaterialPurchaseItemsTableFilterComposer(
                $db: $db,
                $table: $db.materialPurchaseItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaterialPurchasesTableOrderingComposer
    extends Composer<_$AppDatabase, $MaterialPurchasesTable> {
  $$MaterialPurchasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseNumber => $composableBuilder(
    column: $table.purchaseNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => ColumnOrderings(column),
  );

  $$VendorsTableOrderingComposer get vendorId {
    final $$VendorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableOrderingComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaterialPurchasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaterialPurchasesTable> {
  $$MaterialPurchasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get purchaseNumber => $composableBuilder(
    column: $table.purchaseNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => column,
  );

  $$VendorsTableAnnotationComposer get vendorId {
    final $$VendorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableAnnotationComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> materialPurchaseItemsRefs<T extends Object>(
    Expression<T> Function($$MaterialPurchaseItemsTableAnnotationComposer a) f,
  ) {
    final $$MaterialPurchaseItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.materialPurchaseItems,
          getReferencedColumn: (t) => t.purchaseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaterialPurchaseItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.materialPurchaseItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaterialPurchasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaterialPurchasesTable,
          MaterialPurchase,
          $$MaterialPurchasesTableFilterComposer,
          $$MaterialPurchasesTableOrderingComposer,
          $$MaterialPurchasesTableAnnotationComposer,
          $$MaterialPurchasesTableCreateCompanionBuilder,
          $$MaterialPurchasesTableUpdateCompanionBuilder,
          (MaterialPurchase, $$MaterialPurchasesTableReferences),
          MaterialPurchase,
          PrefetchHooks Function({
            bool vendorId,
            bool materialPurchaseItemsRefs,
          })
        > {
  $$MaterialPurchasesTableTableManager(
    _$AppDatabase db,
    $MaterialPurchasesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaterialPurchasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaterialPurchasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaterialPurchasesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> purchaseNumber = const Value.absent(),
                Value<String> vendorId = const Value.absent(),
                Value<int> purchaseDate = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<double> balanceDue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaterialPurchasesCompanion(
                id: id,
                purchaseNumber: purchaseNumber,
                vendorId: vendorId,
                purchaseDate: purchaseDate,
                totalAmount: totalAmount,
                paidAmount: paidAmount,
                balanceDue: balanceDue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String purchaseNumber,
                required String vendorId,
                required int purchaseDate,
                required double totalAmount,
                required double paidAmount,
                required double balanceDue,
                Value<int> rowid = const Value.absent(),
              }) => MaterialPurchasesCompanion.insert(
                id: id,
                purchaseNumber: purchaseNumber,
                vendorId: vendorId,
                purchaseDate: purchaseDate,
                totalAmount: totalAmount,
                paidAmount: paidAmount,
                balanceDue: balanceDue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaterialPurchasesTable, MaterialPurchase>(table),
                  $$MaterialPurchasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vendorId = false, materialPurchaseItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (materialPurchaseItemsRefs) db.materialPurchaseItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vendorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vendorId,
                                    referencedTable:
                                        $$MaterialPurchasesTableReferences
                                            ._vendorIdTable(db),
                                    referencedColumn:
                                        $$MaterialPurchasesTableReferences
                                            ._vendorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (materialPurchaseItemsRefs)
                        await $_getPrefetchedData<
                          MaterialPurchase,
                          $MaterialPurchasesTable,
                          MaterialPurchaseItem
                        >(
                          currentTable: table,
                          referencedTable: $$MaterialPurchasesTableReferences
                              ._materialPurchaseItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MaterialPurchasesTableReferences(
                                db,
                                table,
                                p0,
                              ).materialPurchaseItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.purchaseId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MaterialPurchasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaterialPurchasesTable,
      MaterialPurchase,
      $$MaterialPurchasesTableFilterComposer,
      $$MaterialPurchasesTableOrderingComposer,
      $$MaterialPurchasesTableAnnotationComposer,
      $$MaterialPurchasesTableCreateCompanionBuilder,
      $$MaterialPurchasesTableUpdateCompanionBuilder,
      (MaterialPurchase, $$MaterialPurchasesTableReferences),
      MaterialPurchase,
      PrefetchHooks Function({bool vendorId, bool materialPurchaseItemsRefs})
    >;
typedef $$MaterialPurchaseItemsTableCreateCompanionBuilder =
    MaterialPurchaseItemsCompanion Function({
      required String id,
      required String purchaseId,
      required String materialId,
      required double quantity,
      required double purchaseRate,
      required double totalCost,
      Value<int> rowid,
    });
typedef $$MaterialPurchaseItemsTableUpdateCompanionBuilder =
    MaterialPurchaseItemsCompanion Function({
      Value<String> id,
      Value<String> purchaseId,
      Value<String> materialId,
      Value<double> quantity,
      Value<double> purchaseRate,
      Value<double> totalCost,
      Value<int> rowid,
    });

final class $$MaterialPurchaseItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MaterialPurchaseItemsTable,
          MaterialPurchaseItem
        > {
  $$MaterialPurchaseItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MaterialPurchasesTable _purchaseIdTable(_$AppDatabase db) =>
      db.materialPurchases.createAlias(
        'material_purchase_items__purchase_id__material_purchases__id',
      );

  $$MaterialPurchasesTableProcessedTableManager get purchaseId {
    final $_column = $_itemColumn<String>('purchase_id')!;

    final manager = $$MaterialPurchasesTableTableManager(
      $_db,
      $_db.materialPurchases,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RawMaterialsTable _materialIdTable(_$AppDatabase db) => db
      .rawMaterials
      .createAlias('material_purchase_items__material_id__raw_materials__id');

  $$RawMaterialsTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$RawMaterialsTableTableManager(
      $_db,
      $_db.rawMaterials,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MaterialPurchaseItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MaterialPurchaseItemsTable> {
  $$MaterialPurchaseItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchaseRate => $composableBuilder(
    column: $table.purchaseRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCost => $composableBuilder(
    column: $table.totalCost,
    builder: (column) => ColumnFilters(column),
  );

  $$MaterialPurchasesTableFilterComposer get purchaseId {
    final $$MaterialPurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.materialPurchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialPurchasesTableFilterComposer(
            $db: $db,
            $table: $db.materialPurchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RawMaterialsTableFilterComposer get materialId {
    final $$RawMaterialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.rawMaterials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RawMaterialsTableFilterComposer(
            $db: $db,
            $table: $db.rawMaterials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaterialPurchaseItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MaterialPurchaseItemsTable> {
  $$MaterialPurchaseItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchaseRate => $composableBuilder(
    column: $table.purchaseRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCost => $composableBuilder(
    column: $table.totalCost,
    builder: (column) => ColumnOrderings(column),
  );

  $$MaterialPurchasesTableOrderingComposer get purchaseId {
    final $$MaterialPurchasesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.materialPurchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialPurchasesTableOrderingComposer(
            $db: $db,
            $table: $db.materialPurchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RawMaterialsTableOrderingComposer get materialId {
    final $$RawMaterialsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.rawMaterials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RawMaterialsTableOrderingComposer(
            $db: $db,
            $table: $db.rawMaterials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaterialPurchaseItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaterialPurchaseItemsTable> {
  $$MaterialPurchaseItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get purchaseRate => $composableBuilder(
    column: $table.purchaseRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalCost =>
      $composableBuilder(column: $table.totalCost, builder: (column) => column);

  $$MaterialPurchasesTableAnnotationComposer get purchaseId {
    final $$MaterialPurchasesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.purchaseId,
          referencedTable: $db.materialPurchases,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaterialPurchasesTableAnnotationComposer(
                $db: $db,
                $table: $db.materialPurchases,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$RawMaterialsTableAnnotationComposer get materialId {
    final $$RawMaterialsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.rawMaterials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RawMaterialsTableAnnotationComposer(
            $db: $db,
            $table: $db.rawMaterials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaterialPurchaseItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaterialPurchaseItemsTable,
          MaterialPurchaseItem,
          $$MaterialPurchaseItemsTableFilterComposer,
          $$MaterialPurchaseItemsTableOrderingComposer,
          $$MaterialPurchaseItemsTableAnnotationComposer,
          $$MaterialPurchaseItemsTableCreateCompanionBuilder,
          $$MaterialPurchaseItemsTableUpdateCompanionBuilder,
          (MaterialPurchaseItem, $$MaterialPurchaseItemsTableReferences),
          MaterialPurchaseItem,
          PrefetchHooks Function({bool purchaseId, bool materialId})
        > {
  $$MaterialPurchaseItemsTableTableManager(
    _$AppDatabase db,
    $MaterialPurchaseItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaterialPurchaseItemsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MaterialPurchaseItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MaterialPurchaseItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> purchaseId = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> purchaseRate = const Value.absent(),
                Value<double> totalCost = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaterialPurchaseItemsCompanion(
                id: id,
                purchaseId: purchaseId,
                materialId: materialId,
                quantity: quantity,
                purchaseRate: purchaseRate,
                totalCost: totalCost,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String purchaseId,
                required String materialId,
                required double quantity,
                required double purchaseRate,
                required double totalCost,
                Value<int> rowid = const Value.absent(),
              }) => MaterialPurchaseItemsCompanion.insert(
                id: id,
                purchaseId: purchaseId,
                materialId: materialId,
                quantity: quantity,
                purchaseRate: purchaseRate,
                totalCost: totalCost,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MaterialPurchaseItemsTable,
                    MaterialPurchaseItem
                  >(table),
                  $$MaterialPurchaseItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({purchaseId = false, materialId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (purchaseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.purchaseId,
                                referencedTable:
                                    $$MaterialPurchaseItemsTableReferences
                                        ._purchaseIdTable(db),
                                referencedColumn:
                                    $$MaterialPurchaseItemsTableReferences
                                        ._purchaseIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (materialId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.materialId,
                                referencedTable:
                                    $$MaterialPurchaseItemsTableReferences
                                        ._materialIdTable(db),
                                referencedColumn:
                                    $$MaterialPurchaseItemsTableReferences
                                        ._materialIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MaterialPurchaseItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaterialPurchaseItemsTable,
      MaterialPurchaseItem,
      $$MaterialPurchaseItemsTableFilterComposer,
      $$MaterialPurchaseItemsTableOrderingComposer,
      $$MaterialPurchaseItemsTableAnnotationComposer,
      $$MaterialPurchaseItemsTableCreateCompanionBuilder,
      $$MaterialPurchaseItemsTableUpdateCompanionBuilder,
      (MaterialPurchaseItem, $$MaterialPurchaseItemsTableReferences),
      MaterialPurchaseItem,
      PrefetchHooks Function({bool purchaseId, bool materialId})
    >;
typedef $$InventoryConsumptionTableCreateCompanionBuilder =
    InventoryConsumptionCompanion Function({
      required String id,
      required int consumptionDate,
      required String materialId,
      Value<String?> lotId,
      required double quantityUsed,
      required double calculatedCost,
      Value<int> rowid,
    });
typedef $$InventoryConsumptionTableUpdateCompanionBuilder =
    InventoryConsumptionCompanion Function({
      Value<String> id,
      Value<int> consumptionDate,
      Value<String> materialId,
      Value<String?> lotId,
      Value<double> quantityUsed,
      Value<double> calculatedCost,
      Value<int> rowid,
    });

final class $$InventoryConsumptionTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InventoryConsumptionTable,
          InventoryConsumptionData
        > {
  $$InventoryConsumptionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RawMaterialsTable _materialIdTable(_$AppDatabase db) => db
      .rawMaterials
      .createAlias('inventory_consumption__material_id__raw_materials__id');

  $$RawMaterialsTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$RawMaterialsTableTableManager(
      $_db,
      $_db.rawMaterials,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrderLotsTable _lotIdTable(_$AppDatabase db) =>
      db.orderLots.createAlias('inventory_consumption__lot_id__order_lots__id');

  $$OrderLotsTableProcessedTableManager? get lotId {
    final $_column = $_itemColumn<String>('lot_id');
    if ($_column == null) return null;
    final manager = $$OrderLotsTableTableManager(
      $_db,
      $_db.orderLots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InventoryConsumptionTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryConsumptionTable> {
  $$InventoryConsumptionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consumptionDate => $composableBuilder(
    column: $table.consumptionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityUsed => $composableBuilder(
    column: $table.quantityUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calculatedCost => $composableBuilder(
    column: $table.calculatedCost,
    builder: (column) => ColumnFilters(column),
  );

  $$RawMaterialsTableFilterComposer get materialId {
    final $$RawMaterialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.rawMaterials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RawMaterialsTableFilterComposer(
            $db: $db,
            $table: $db.rawMaterials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderLotsTableFilterComposer get lotId {
    final $$OrderLotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableFilterComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryConsumptionTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryConsumptionTable> {
  $$InventoryConsumptionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consumptionDate => $composableBuilder(
    column: $table.consumptionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityUsed => $composableBuilder(
    column: $table.quantityUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calculatedCost => $composableBuilder(
    column: $table.calculatedCost,
    builder: (column) => ColumnOrderings(column),
  );

  $$RawMaterialsTableOrderingComposer get materialId {
    final $$RawMaterialsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.rawMaterials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RawMaterialsTableOrderingComposer(
            $db: $db,
            $table: $db.rawMaterials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderLotsTableOrderingComposer get lotId {
    final $$OrderLotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableOrderingComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryConsumptionTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryConsumptionTable> {
  $$InventoryConsumptionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get consumptionDate => $composableBuilder(
    column: $table.consumptionDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantityUsed => $composableBuilder(
    column: $table.quantityUsed,
    builder: (column) => column,
  );

  GeneratedColumn<double> get calculatedCost => $composableBuilder(
    column: $table.calculatedCost,
    builder: (column) => column,
  );

  $$RawMaterialsTableAnnotationComposer get materialId {
    final $$RawMaterialsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.rawMaterials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RawMaterialsTableAnnotationComposer(
            $db: $db,
            $table: $db.rawMaterials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderLotsTableAnnotationComposer get lotId {
    final $$OrderLotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lotId,
      referencedTable: $db.orderLots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderLotsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryConsumptionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryConsumptionTable,
          InventoryConsumptionData,
          $$InventoryConsumptionTableFilterComposer,
          $$InventoryConsumptionTableOrderingComposer,
          $$InventoryConsumptionTableAnnotationComposer,
          $$InventoryConsumptionTableCreateCompanionBuilder,
          $$InventoryConsumptionTableUpdateCompanionBuilder,
          (InventoryConsumptionData, $$InventoryConsumptionTableReferences),
          InventoryConsumptionData,
          PrefetchHooks Function({bool materialId, bool lotId})
        > {
  $$InventoryConsumptionTableTableManager(
    _$AppDatabase db,
    $InventoryConsumptionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryConsumptionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryConsumptionTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InventoryConsumptionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> consumptionDate = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<String?> lotId = const Value.absent(),
                Value<double> quantityUsed = const Value.absent(),
                Value<double> calculatedCost = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryConsumptionCompanion(
                id: id,
                consumptionDate: consumptionDate,
                materialId: materialId,
                lotId: lotId,
                quantityUsed: quantityUsed,
                calculatedCost: calculatedCost,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int consumptionDate,
                required String materialId,
                Value<String?> lotId = const Value.absent(),
                required double quantityUsed,
                required double calculatedCost,
                Value<int> rowid = const Value.absent(),
              }) => InventoryConsumptionCompanion.insert(
                id: id,
                consumptionDate: consumptionDate,
                materialId: materialId,
                lotId: lotId,
                quantityUsed: quantityUsed,
                calculatedCost: calculatedCost,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $InventoryConsumptionTable,
                    InventoryConsumptionData
                  >(table),
                  $$InventoryConsumptionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({materialId = false, lotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (materialId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.materialId,
                                referencedTable:
                                    $$InventoryConsumptionTableReferences
                                        ._materialIdTable(db),
                                referencedColumn:
                                    $$InventoryConsumptionTableReferences
                                        ._materialIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (lotId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lotId,
                                referencedTable:
                                    $$InventoryConsumptionTableReferences
                                        ._lotIdTable(db),
                                referencedColumn:
                                    $$InventoryConsumptionTableReferences
                                        ._lotIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InventoryConsumptionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryConsumptionTable,
      InventoryConsumptionData,
      $$InventoryConsumptionTableFilterComposer,
      $$InventoryConsumptionTableOrderingComposer,
      $$InventoryConsumptionTableAnnotationComposer,
      $$InventoryConsumptionTableCreateCompanionBuilder,
      $$InventoryConsumptionTableUpdateCompanionBuilder,
      (InventoryConsumptionData, $$InventoryConsumptionTableReferences),
      InventoryConsumptionData,
      PrefetchHooks Function({bool materialId, bool lotId})
    >;
typedef $$StaffTableCreateCompanionBuilder =
    StaffCompanion Function({
      required String id,
      required String staffCode,
      required String fullName,
      required String mobileNumber,
      required String designation,
      required String salaryType,
      required double baseSalaryRate,
      Value<int?> joiningDate,
      Value<int> isActive,
      Value<int> rowid,
    });
typedef $$StaffTableUpdateCompanionBuilder =
    StaffCompanion Function({
      Value<String> id,
      Value<String> staffCode,
      Value<String> fullName,
      Value<String> mobileNumber,
      Value<String> designation,
      Value<String> salaryType,
      Value<double> baseSalaryRate,
      Value<int?> joiningDate,
      Value<int> isActive,
      Value<int> rowid,
    });

final class $$StaffTableReferences
    extends BaseReferences<_$AppDatabase, $StaffTable, StaffMember> {
  $$StaffTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StaffAttendanceTable, List<StaffAttendanceRecord>>
  _staffAttendanceRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.staffAttendance,
    aliasName: 'staff__id__staff_attendance__staff_id',
  );

  $$StaffAttendanceTableProcessedTableManager get staffAttendanceRefs {
    final manager = $$StaffAttendanceTableTableManager(
      $_db,
      $_db.staffAttendance,
    ).filter((f) => f.staffId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _staffAttendanceRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SalaryRecordsTable, List<SalaryRecord>>
  _salaryRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.salaryRecords,
    aliasName: 'staff__id__salary_records__staff_id',
  );

  $$SalaryRecordsTableProcessedTableManager get salaryRecordsRefs {
    final manager = $$SalaryRecordsTableTableManager(
      $_db,
      $_db.salaryRecords,
    ).filter((f) => f.staffId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_salaryRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StaffTableFilterComposer extends Composer<_$AppDatabase, $StaffTable> {
  $$StaffTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get staffCode => $composableBuilder(
    column: $table.staffCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get designation => $composableBuilder(
    column: $table.designation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salaryType => $composableBuilder(
    column: $table.salaryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseSalaryRate => $composableBuilder(
    column: $table.baseSalaryRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> staffAttendanceRefs(
    Expression<bool> Function($$StaffAttendanceTableFilterComposer f) f,
  ) {
    final $$StaffAttendanceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.staffAttendance,
      getReferencedColumn: (t) => t.staffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffAttendanceTableFilterComposer(
            $db: $db,
            $table: $db.staffAttendance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> salaryRecordsRefs(
    Expression<bool> Function($$SalaryRecordsTableFilterComposer f) f,
  ) {
    final $$SalaryRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.staffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableFilterComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StaffTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffTable> {
  $$StaffTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get staffCode => $composableBuilder(
    column: $table.staffCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get designation => $composableBuilder(
    column: $table.designation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salaryType => $composableBuilder(
    column: $table.salaryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseSalaryRate => $composableBuilder(
    column: $table.baseSalaryRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StaffTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffTable> {
  $$StaffTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get staffCode =>
      $composableBuilder(column: $table.staffCode, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get designation => $composableBuilder(
    column: $table.designation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get salaryType => $composableBuilder(
    column: $table.salaryType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get baseSalaryRate => $composableBuilder(
    column: $table.baseSalaryRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> staffAttendanceRefs<T extends Object>(
    Expression<T> Function($$StaffAttendanceTableAnnotationComposer a) f,
  ) {
    final $$StaffAttendanceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.staffAttendance,
      getReferencedColumn: (t) => t.staffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffAttendanceTableAnnotationComposer(
            $db: $db,
            $table: $db.staffAttendance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> salaryRecordsRefs<T extends Object>(
    Expression<T> Function($$SalaryRecordsTableAnnotationComposer a) f,
  ) {
    final $$SalaryRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.staffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StaffTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffTable,
          StaffMember,
          $$StaffTableFilterComposer,
          $$StaffTableOrderingComposer,
          $$StaffTableAnnotationComposer,
          $$StaffTableCreateCompanionBuilder,
          $$StaffTableUpdateCompanionBuilder,
          (StaffMember, $$StaffTableReferences),
          StaffMember,
          PrefetchHooks Function({
            bool staffAttendanceRefs,
            bool salaryRecordsRefs,
          })
        > {
  $$StaffTableTableManager(_$AppDatabase db, $StaffTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> staffCode = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> mobileNumber = const Value.absent(),
                Value<String> designation = const Value.absent(),
                Value<String> salaryType = const Value.absent(),
                Value<double> baseSalaryRate = const Value.absent(),
                Value<int?> joiningDate = const Value.absent(),
                Value<int> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffCompanion(
                id: id,
                staffCode: staffCode,
                fullName: fullName,
                mobileNumber: mobileNumber,
                designation: designation,
                salaryType: salaryType,
                baseSalaryRate: baseSalaryRate,
                joiningDate: joiningDate,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String staffCode,
                required String fullName,
                required String mobileNumber,
                required String designation,
                required String salaryType,
                required double baseSalaryRate,
                Value<int?> joiningDate = const Value.absent(),
                Value<int> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffCompanion.insert(
                id: id,
                staffCode: staffCode,
                fullName: fullName,
                mobileNumber: mobileNumber,
                designation: designation,
                salaryType: salaryType,
                baseSalaryRate: baseSalaryRate,
                joiningDate: joiningDate,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StaffTable, StaffMember>(table),
                  $$StaffTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({staffAttendanceRefs = false, salaryRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (staffAttendanceRefs) db.staffAttendance,
                    if (salaryRecordsRefs) db.salaryRecords,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (staffAttendanceRefs)
                        await $_getPrefetchedData<
                          StaffMember,
                          $StaffTable,
                          StaffAttendanceRecord
                        >(
                          currentTable: table,
                          referencedTable: $$StaffTableReferences
                              ._staffAttendanceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StaffTableReferences(
                                db,
                                table,
                                p0,
                              ).staffAttendanceRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.staffId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (salaryRecordsRefs)
                        await $_getPrefetchedData<
                          StaffMember,
                          $StaffTable,
                          SalaryRecord
                        >(
                          currentTable: table,
                          referencedTable: $$StaffTableReferences
                              ._salaryRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StaffTableReferences(
                                db,
                                table,
                                p0,
                              ).salaryRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.staffId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StaffTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffTable,
      StaffMember,
      $$StaffTableFilterComposer,
      $$StaffTableOrderingComposer,
      $$StaffTableAnnotationComposer,
      $$StaffTableCreateCompanionBuilder,
      $$StaffTableUpdateCompanionBuilder,
      (StaffMember, $$StaffTableReferences),
      StaffMember,
      PrefetchHooks Function({bool staffAttendanceRefs, bool salaryRecordsRefs})
    >;
typedef $$StaffAttendanceTableCreateCompanionBuilder =
    StaffAttendanceCompanion Function({
      required String id,
      required String staffId,
      required int attendanceDate,
      required String status,
      Value<int> unitsCompleted,
      Value<int> rowid,
    });
typedef $$StaffAttendanceTableUpdateCompanionBuilder =
    StaffAttendanceCompanion Function({
      Value<String> id,
      Value<String> staffId,
      Value<int> attendanceDate,
      Value<String> status,
      Value<int> unitsCompleted,
      Value<int> rowid,
    });

final class $$StaffAttendanceTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StaffAttendanceTable,
          StaffAttendanceRecord
        > {
  $$StaffAttendanceTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StaffTable _staffIdTable(_$AppDatabase db) =>
      db.staff.createAlias('staff_attendance__staff_id__staff__id');

  $$StaffTableProcessedTableManager get staffId {
    final $_column = $_itemColumn<String>('staff_id')!;

    final manager = $$StaffTableTableManager(
      $_db,
      $_db.staff,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_staffIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StaffAttendanceTableFilterComposer
    extends Composer<_$AppDatabase, $StaffAttendanceTable> {
  $$StaffAttendanceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attendanceDate => $composableBuilder(
    column: $table.attendanceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitsCompleted => $composableBuilder(
    column: $table.unitsCompleted,
    builder: (column) => ColumnFilters(column),
  );

  $$StaffTableFilterComposer get staffId {
    final $$StaffTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staff,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffTableFilterComposer(
            $db: $db,
            $table: $db.staff,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StaffAttendanceTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffAttendanceTable> {
  $$StaffAttendanceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attendanceDate => $composableBuilder(
    column: $table.attendanceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitsCompleted => $composableBuilder(
    column: $table.unitsCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  $$StaffTableOrderingComposer get staffId {
    final $$StaffTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staff,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffTableOrderingComposer(
            $db: $db,
            $table: $db.staff,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StaffAttendanceTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffAttendanceTable> {
  $$StaffAttendanceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get attendanceDate => $composableBuilder(
    column: $table.attendanceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get unitsCompleted => $composableBuilder(
    column: $table.unitsCompleted,
    builder: (column) => column,
  );

  $$StaffTableAnnotationComposer get staffId {
    final $$StaffTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staff,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffTableAnnotationComposer(
            $db: $db,
            $table: $db.staff,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StaffAttendanceTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffAttendanceTable,
          StaffAttendanceRecord,
          $$StaffAttendanceTableFilterComposer,
          $$StaffAttendanceTableOrderingComposer,
          $$StaffAttendanceTableAnnotationComposer,
          $$StaffAttendanceTableCreateCompanionBuilder,
          $$StaffAttendanceTableUpdateCompanionBuilder,
          (StaffAttendanceRecord, $$StaffAttendanceTableReferences),
          StaffAttendanceRecord,
          PrefetchHooks Function({bool staffId})
        > {
  $$StaffAttendanceTableTableManager(
    _$AppDatabase db,
    $StaffAttendanceTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffAttendanceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffAttendanceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffAttendanceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> staffId = const Value.absent(),
                Value<int> attendanceDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> unitsCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffAttendanceCompanion(
                id: id,
                staffId: staffId,
                attendanceDate: attendanceDate,
                status: status,
                unitsCompleted: unitsCompleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String staffId,
                required int attendanceDate,
                required String status,
                Value<int> unitsCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffAttendanceCompanion.insert(
                id: id,
                staffId: staffId,
                attendanceDate: attendanceDate,
                status: status,
                unitsCompleted: unitsCompleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StaffAttendanceTable, StaffAttendanceRecord>(
                    table,
                  ),
                  $$StaffAttendanceTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({staffId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (staffId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.staffId,
                                referencedTable:
                                    $$StaffAttendanceTableReferences
                                        ._staffIdTable(db),
                                referencedColumn:
                                    $$StaffAttendanceTableReferences
                                        ._staffIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StaffAttendanceTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffAttendanceTable,
      StaffAttendanceRecord,
      $$StaffAttendanceTableFilterComposer,
      $$StaffAttendanceTableOrderingComposer,
      $$StaffAttendanceTableAnnotationComposer,
      $$StaffAttendanceTableCreateCompanionBuilder,
      $$StaffAttendanceTableUpdateCompanionBuilder,
      (StaffAttendanceRecord, $$StaffAttendanceTableReferences),
      StaffAttendanceRecord,
      PrefetchHooks Function({bool staffId})
    >;
typedef $$SalaryRecordsTableCreateCompanionBuilder =
    SalaryRecordsCompanion Function({
      required String id,
      required String staffId,
      required String monthYear,
      required double calculatedGross,
      required double deductions,
      required double netPayable,
      Value<double> paidAmount,
      required double balanceDue,
      Value<int> isApproved,
      Value<int> rowid,
    });
typedef $$SalaryRecordsTableUpdateCompanionBuilder =
    SalaryRecordsCompanion Function({
      Value<String> id,
      Value<String> staffId,
      Value<String> monthYear,
      Value<double> calculatedGross,
      Value<double> deductions,
      Value<double> netPayable,
      Value<double> paidAmount,
      Value<double> balanceDue,
      Value<int> isApproved,
      Value<int> rowid,
    });

final class $$SalaryRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $SalaryRecordsTable, SalaryRecord> {
  $$SalaryRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StaffTable _staffIdTable(_$AppDatabase db) =>
      db.staff.createAlias('salary_records__staff_id__staff__id');

  $$StaffTableProcessedTableManager get staffId {
    final $_column = $_itemColumn<String>('staff_id')!;

    final manager = $$StaffTableTableManager(
      $_db,
      $_db.staff,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_staffIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SalaryRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryRecordsTable> {
  $$SalaryRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calculatedGross => $composableBuilder(
    column: $table.calculatedGross,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deductions => $composableBuilder(
    column: $table.deductions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netPayable => $composableBuilder(
    column: $table.netPayable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isApproved => $composableBuilder(
    column: $table.isApproved,
    builder: (column) => ColumnFilters(column),
  );

  $$StaffTableFilterComposer get staffId {
    final $$StaffTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staff,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffTableFilterComposer(
            $db: $db,
            $table: $db.staff,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryRecordsTable> {
  $$SalaryRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calculatedGross => $composableBuilder(
    column: $table.calculatedGross,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deductions => $composableBuilder(
    column: $table.deductions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netPayable => $composableBuilder(
    column: $table.netPayable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isApproved => $composableBuilder(
    column: $table.isApproved,
    builder: (column) => ColumnOrderings(column),
  );

  $$StaffTableOrderingComposer get staffId {
    final $$StaffTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staff,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffTableOrderingComposer(
            $db: $db,
            $table: $db.staff,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryRecordsTable> {
  $$SalaryRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get monthYear =>
      $composableBuilder(column: $table.monthYear, builder: (column) => column);

  GeneratedColumn<double> get calculatedGross => $composableBuilder(
    column: $table.calculatedGross,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deductions => $composableBuilder(
    column: $table.deductions,
    builder: (column) => column,
  );

  GeneratedColumn<double> get netPayable => $composableBuilder(
    column: $table.netPayable,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isApproved => $composableBuilder(
    column: $table.isApproved,
    builder: (column) => column,
  );

  $$StaffTableAnnotationComposer get staffId {
    final $$StaffTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staff,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffTableAnnotationComposer(
            $db: $db,
            $table: $db.staff,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryRecordsTable,
          SalaryRecord,
          $$SalaryRecordsTableFilterComposer,
          $$SalaryRecordsTableOrderingComposer,
          $$SalaryRecordsTableAnnotationComposer,
          $$SalaryRecordsTableCreateCompanionBuilder,
          $$SalaryRecordsTableUpdateCompanionBuilder,
          (SalaryRecord, $$SalaryRecordsTableReferences),
          SalaryRecord,
          PrefetchHooks Function({bool staffId})
        > {
  $$SalaryRecordsTableTableManager(_$AppDatabase db, $SalaryRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> staffId = const Value.absent(),
                Value<String> monthYear = const Value.absent(),
                Value<double> calculatedGross = const Value.absent(),
                Value<double> deductions = const Value.absent(),
                Value<double> netPayable = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<double> balanceDue = const Value.absent(),
                Value<int> isApproved = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalaryRecordsCompanion(
                id: id,
                staffId: staffId,
                monthYear: monthYear,
                calculatedGross: calculatedGross,
                deductions: deductions,
                netPayable: netPayable,
                paidAmount: paidAmount,
                balanceDue: balanceDue,
                isApproved: isApproved,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String staffId,
                required String monthYear,
                required double calculatedGross,
                required double deductions,
                required double netPayable,
                Value<double> paidAmount = const Value.absent(),
                required double balanceDue,
                Value<int> isApproved = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalaryRecordsCompanion.insert(
                id: id,
                staffId: staffId,
                monthYear: monthYear,
                calculatedGross: calculatedGross,
                deductions: deductions,
                netPayable: netPayable,
                paidAmount: paidAmount,
                balanceDue: balanceDue,
                isApproved: isApproved,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalaryRecordsTable, SalaryRecord>(table),
                  $$SalaryRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({staffId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (staffId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.staffId,
                                referencedTable: $$SalaryRecordsTableReferences
                                    ._staffIdTable(db),
                                referencedColumn: $$SalaryRecordsTableReferences
                                    ._staffIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SalaryRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryRecordsTable,
      SalaryRecord,
      $$SalaryRecordsTableFilterComposer,
      $$SalaryRecordsTableOrderingComposer,
      $$SalaryRecordsTableAnnotationComposer,
      $$SalaryRecordsTableCreateCompanionBuilder,
      $$SalaryRecordsTableUpdateCompanionBuilder,
      (SalaryRecord, $$SalaryRecordsTableReferences),
      SalaryRecord,
      PrefetchHooks Function({bool staffId})
    >;
typedef $$MiscellaneousExpensesTableCreateCompanionBuilder =
    MiscellaneousExpensesCompanion Function({
      required String id,
      required int expenseDate,
      required String category,
      required double amount,
      required double paidAmount,
      required String paymentMode,
      Value<String?> payeeName,
      Value<Uint8List?> receiptImageBlob,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$MiscellaneousExpensesTableUpdateCompanionBuilder =
    MiscellaneousExpensesCompanion Function({
      Value<String> id,
      Value<int> expenseDate,
      Value<String> category,
      Value<double> amount,
      Value<double> paidAmount,
      Value<String> paymentMode,
      Value<String?> payeeName,
      Value<Uint8List?> receiptImageBlob,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$MiscellaneousExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $MiscellaneousExpensesTable> {
  $$MiscellaneousExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payeeName => $composableBuilder(
    column: $table.payeeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get receiptImageBlob => $composableBuilder(
    column: $table.receiptImageBlob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MiscellaneousExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $MiscellaneousExpensesTable> {
  $$MiscellaneousExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payeeName => $composableBuilder(
    column: $table.payeeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get receiptImageBlob => $composableBuilder(
    column: $table.receiptImageBlob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MiscellaneousExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MiscellaneousExpensesTable> {
  $$MiscellaneousExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payeeName =>
      $composableBuilder(column: $table.payeeName, builder: (column) => column);

  GeneratedColumn<Uint8List> get receiptImageBlob => $composableBuilder(
    column: $table.receiptImageBlob,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$MiscellaneousExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MiscellaneousExpensesTable,
          MiscellaneousExpense,
          $$MiscellaneousExpensesTableFilterComposer,
          $$MiscellaneousExpensesTableOrderingComposer,
          $$MiscellaneousExpensesTableAnnotationComposer,
          $$MiscellaneousExpensesTableCreateCompanionBuilder,
          $$MiscellaneousExpensesTableUpdateCompanionBuilder,
          (
            MiscellaneousExpense,
            BaseReferences<
              _$AppDatabase,
              $MiscellaneousExpensesTable,
              MiscellaneousExpense
            >,
          ),
          MiscellaneousExpense,
          PrefetchHooks Function()
        > {
  $$MiscellaneousExpensesTableTableManager(
    _$AppDatabase db,
    $MiscellaneousExpensesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MiscellaneousExpensesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MiscellaneousExpensesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MiscellaneousExpensesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> expenseDate = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String?> payeeName = const Value.absent(),
                Value<Uint8List?> receiptImageBlob = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MiscellaneousExpensesCompanion(
                id: id,
                expenseDate: expenseDate,
                category: category,
                amount: amount,
                paidAmount: paidAmount,
                paymentMode: paymentMode,
                payeeName: payeeName,
                receiptImageBlob: receiptImageBlob,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int expenseDate,
                required String category,
                required double amount,
                required double paidAmount,
                required String paymentMode,
                Value<String?> payeeName = const Value.absent(),
                Value<Uint8List?> receiptImageBlob = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MiscellaneousExpensesCompanion.insert(
                id: id,
                expenseDate: expenseDate,
                category: category,
                amount: amount,
                paidAmount: paidAmount,
                paymentMode: paymentMode,
                payeeName: payeeName,
                receiptImageBlob: receiptImageBlob,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MiscellaneousExpensesTable,
                    MiscellaneousExpense
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MiscellaneousExpensesTable,
                    MiscellaneousExpense
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MiscellaneousExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MiscellaneousExpensesTable,
      MiscellaneousExpense,
      $$MiscellaneousExpensesTableFilterComposer,
      $$MiscellaneousExpensesTableOrderingComposer,
      $$MiscellaneousExpensesTableAnnotationComposer,
      $$MiscellaneousExpensesTableCreateCompanionBuilder,
      $$MiscellaneousExpensesTableUpdateCompanionBuilder,
      (
        MiscellaneousExpense,
        BaseReferences<
          _$AppDatabase,
          $MiscellaneousExpensesTable,
          MiscellaneousExpense
        >,
      ),
      MiscellaneousExpense,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$WashingOrdersTableTableManager get washingOrders =>
      $$WashingOrdersTableTableManager(_db, _db.washingOrders);
  $$OrderLotsTableTableManager get orderLots =>
      $$OrderLotsTableTableManager(_db, _db.orderLots);
  $$WashingProcessesTableTableManager get washingProcesses =>
      $$WashingProcessesTableTableManager(_db, _db.washingProcesses);
  $$WashingOrderItemsTableTableManager get washingOrderItems =>
      $$WashingOrderItemsTableTableManager(_db, _db.washingOrderItems);
  $$OrderDispatchesTableTableManager get orderDispatches =>
      $$OrderDispatchesTableTableManager(_db, _db.orderDispatches);
  $$InvoicesTableTableManager get invoices =>
      $$InvoicesTableTableManager(_db, _db.invoices);
  $$CustomerTransactionsTableTableManager get customerTransactions =>
      $$CustomerTransactionsTableTableManager(_db, _db.customerTransactions);
  $$VendorsTableTableManager get vendors =>
      $$VendorsTableTableManager(_db, _db.vendors);
  $$VendorTransactionsTableTableManager get vendorTransactions =>
      $$VendorTransactionsTableTableManager(_db, _db.vendorTransactions);
  $$RawMaterialsTableTableManager get rawMaterials =>
      $$RawMaterialsTableTableManager(_db, _db.rawMaterials);
  $$MaterialPurchasesTableTableManager get materialPurchases =>
      $$MaterialPurchasesTableTableManager(_db, _db.materialPurchases);
  $$MaterialPurchaseItemsTableTableManager get materialPurchaseItems =>
      $$MaterialPurchaseItemsTableTableManager(_db, _db.materialPurchaseItems);
  $$InventoryConsumptionTableTableManager get inventoryConsumption =>
      $$InventoryConsumptionTableTableManager(_db, _db.inventoryConsumption);
  $$StaffTableTableManager get staff =>
      $$StaffTableTableManager(_db, _db.staff);
  $$StaffAttendanceTableTableManager get staffAttendance =>
      $$StaffAttendanceTableTableManager(_db, _db.staffAttendance);
  $$SalaryRecordsTableTableManager get salaryRecords =>
      $$SalaryRecordsTableTableManager(_db, _db.salaryRecords);
  $$MiscellaneousExpensesTableTableManager get miscellaneousExpenses =>
      $$MiscellaneousExpensesTableTableManager(_db, _db.miscellaneousExpenses);
}
