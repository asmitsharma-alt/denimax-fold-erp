# 👖 DENIMAX Fold ERP

<p align="center">
  <img src="play_store_512.png" alt="DENIMAX Fold ERP Logo" width="140" height="140" style="border-radius: 28px;" />
</p>

<p align="center">
  <strong>Industrial Denim Washing & Garment Finishing ERP System</strong><br>
  <em>Engineered specifically for Samsung Galaxy Z Fold (Cover & Main Foldable Displays), Tablets, and High-Performance Android Devices.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x%20%7C%20Dart-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/State_Management-Riverpod%203.x-00E5FF?logo=riverpod&logoColor=black" alt="Riverpod" />
  <img src="https://img.shields.io/badge/Local_Database-Drift%20SQLite%20(Offline--First)-003B57?logo=sqlite&logoColor=white" alt="Drift" />
  <img src="https://img.shields.io/badge/Device-Samsung%20Galaxy%20Z%20Fold%20%7C%20Android-3DDC84?logo=android&logoColor=white" alt="Android" />
  <img src="https://img.shields.io/badge/Printing-ESC%2FPOS%202%22%20Bluetooth%20%2B%20A4%20PDF-FF6F00" alt="Printing" />
  <img src="https://img.shields.io/badge/Security-Samsung%20Knox%20Biometrics-000000" alt="Knox" />
  <img src="https://img.shields.io/badge/Tests-16%2F16%20Passing-success" alt="Tests" />
  <img src="https://img.shields.io/badge/License-Proprietary%20%2F%20Commercial-blue" alt="License" />
</p>

---

## 📖 Table of Contents

- [Overview](#-overview)
- [Key Features](#-key-features)
  - [1. Production & Multi-Wash Lot Engine](#1-production--multi-wash-lot-engine)
  - [2. Dispatch Logistics, Gate Pass & S-Pen Signatures](#2-dispatch-logistics-gate-pass--s-pen-signatures)
  - [3. Dynamic Billing & Duplicate Prevention](#3-dynamic-billing--duplicate-prevention)
  - [4. Dual-Mode Printing (2" Thermal & Vector A4)](#4-dual-mode-printing-2-thermal--vector-a4)
  - [5. NPCI Dynamic UPI QR & FIFO Payment Settlement](#5-npci-dynamic-upi-qr--fifo-payment-settlement)
  - [6. Staff Attendance & Interactive Calendar](#6-staff-attendance--interactive-calendar)
  - [7. Chemical Inventory & Batch Consumption](#7-chemical-inventory--batch-consumption)
  - [8. Downloads Folder Backup & 1-Tap Restore Hub](#8-downloads-folder-backup--1-tap-restore-hub)
  - [9. Shop Profile Customization](#9-shop-profile-customization)
  - [10. Samsung Knox & Biometric Protection](#10-samsung-knox--biometric-protection)
- [System Architecture & Flow](#-system-architecture--flow)
- [Technology Stack](#-technology-stack)
- [Directory Layout](#-directory-layout)
- [Getting Started](#-getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation & Build](#installation--build)
  - [Running Unit & Integration Tests](#running-unit--integration-tests)
- [Release Builds](#-release-builds)
- [Screenshots](#-screenshots)

---

## 🌟 Overview

**DENIMAX Fold ERP** is a full-featured, offline-first Enterprise Resource Planning (ERP) application custom-built for industrial denim washing plants, dry laundries, and textile finishing mills.

Unlike generic POS applications, **DENIMAX** models the physical reality of wet garment processing:
- Garment intakes are split into washing lots with specialized chemical recipes (DX, ICE, SEMI, MONKEY, etc.).
- Multiple washes can run concurrently across industrial wash wheels and tumble dryers.
- Dispatch challans account for finished garments and damaged/destroyed pieces.
- Billing can be combined across multiple lots or issued per delivery challan.
- Customer ledger entries are automatically settled in chronological (FIFO) sequence as payments arrive.
- Receipts and gate passes print instantly to 2" Bluetooth thermal slips and professional A4 PDFs.

Designed with an **Adaptive Dual-Screen Shell**, the UI seamlessly expands from single-column mobile view on a phone's outer cover screen into a rich multi-pane master-detail dashboard when unfolded on tablet and Samsung Galaxy Z Fold displays.

---

## 🚀 Key Features

### 1. Production & Multi-Wash Lot Engine
- **8 Factory Wash Treatments**: Built-in pricing catalog for standard industrial processes:
  - `DX` — Standard Denim Wash (Base: ₹25/pc)
  - `DX2` — Super Dark Double Wash (Base: ₹5/pc)
  - `ICE` — Ice / Acid Bleach Treatment (Base: ₹5/pc)
  - `SEMI` — Semi-Bleach Wash (Base: ₹5/pc)
  - `MONKEY` — Potassium Permanganate Spray / Sponge (Base: ₹15/pc)
  - `WH` — Whisker Laser & Manual Scraping (Base: ₹10/pc)
  - `TAG` — Garment Tagging & Pinning (Base: ₹5/pc)
  - `TOWELL` — Towel Bleach Wash (Base: ₹15/pc)
- **Catalog Rate Customization**: Factory operators can customize base rates per piece directly from Settings or override rates per lot intake.
- **Pipeline Stage Tracking**: Live status workflow (`Received` ➔ `In Wash` ➔ `Drying/Finishing` ➔ `Ready for Dispatch` ➔ `Dispatched`).

### 2. Dispatch Logistics, Gate Pass & S-Pen Signatures
- **Delivery Challan Generation**: Create numbered challans (`CH-YYYYMMDD-XXXX`) tracking vehicle number, driver name, delivery address, and receiving firm.
- **S-Pen & Touch Signature Capture**: Integrates digital stylus sign-off directly onto delivery challans before dispatch.
- **Damaged Garments Accounting**: Allows operators to dispatch short deliveries with damaged/destroyed garment tracking (e.g. 80 good pcs dispatched and 20 damaged out of 100 intake). Orders cleanly transition to `Dispatched` without blocking billing.

### 3. Dynamic Billing & Duplicate Prevention
- **Flexible Invoicing Choices**:
  - **Combined Consolidated Invoice**: Sums all dispatched lots in a single order into one comprehensive bill.
  - **Per-Challan Separate Invoices**: Automatically generates separate tax invoices for individual partial dispatches.
- **Strict Duplicate Protection**: Prevents duplicate billing and ledger double-debits. Clicking "Bill Challan" on an already-billed order/challan instantly routes to the existing invoice.
- **Damaged Garments Deduction**: Unfinished or destroyed pieces are automatically deducted so clients are only charged for successfully finished garments.

### 4. Dual-Mode Printing (2" Thermal & Vector A4)
- **2" Bluetooth ESC/POS Thermal Printing**:
  - Auto-discovery of nearby Bluetooth SPP thermal printers.
  - Custom 256-byte chunked buffer throttling to avoid hardware buffer overflows on battery-powered mobile printers.
  - 5000ms motor drain prevention delay.
  - Thermal templates for **Tax Invoices**, **Gate Passes**, **Job Routing Slips**, and **Hardware Diagnostic Self-Tests**.
- **Vector A4 PDF Printing**:
  - High-resolution, multi-page PDF generator via `pdf` and `printing` packages.
  - Formatted with dynamic shop headers, line-item summaries, tax computations, payment QR, and authorized signatory blocks.

### 5. NPCI Dynamic UPI QR & FIFO Payment Settlement
- **Locked Amount UPI QR**: Generates strict NPCI-compliant payment QR codes (`upi://pay?pa=...&am=...&cu=INR&mode=02`) with locked amounts (strictly omitting `mam`) preventing customer under-payments.
- **Date-Wise FIFO Auto-Settlement**: Recording customer payments automatically reconciles outstanding invoices chronologically (oldest invoice first):
  - Fully covered invoices transition `Unpaid` ➔ `Paid`.
  - Partially covered invoices transition `Unpaid` ➔ `PartiallyPaid`.
  - Works dynamically when recording payments in Customer Khata or when generating new bills against pre-existing customer credit balances.

### 6. Staff Attendance & Interactive Calendar
- **Radio-Toggle Attendance**: Clean, non-default attendance chips (`Present`, `Half Day`, `Absent`, `Leave`). Attendance begins unselected (`null`), requiring intentional operator taps.
- **Joining-Date Enforcement**: Staff members are dynamically filtered so employees are only marked and shown on or after their verified Date of Joining.
- **Interactive Monthly Attendance Calendar**: Tapping an employee card opens an interactive calendar with color-coded day tiles, monthly shift tallies, and one-tap status adjustments.
- **Payroll & Advance Deductions**: Wage calculations with overtime support, attendance ratios, cash advance subtractions, and printable salary vouchers.

### 7. Chemical Inventory & Batch Consumption
- **Real-Time Chemical Ledger**: Tracks factory chemicals (Sodium Hypochlorite, Caustic Soda, Enzymes, Pumice Stones, Resins, Silicon Softeners).
- **Automated Lot Consumption**: Deducts chemical stock proportional to wash recipes and piece volumes.
- **Low-Stock Alerts**: Proactive warnings when critical chemicals hit minimum safety thresholds.

### 8. Downloads Folder Backup & 1-Tap Restore Hub
- **Public Downloads Target**: Backups are written directly to the device's public Downloads directory (`/storage/emulated/0/Download`) as timestamped snapshots (`DENIMAX_Backup_YYYYMMDD_HHMMSS.denimax`).
- **Atomic SQLite WAL Checkpointing**: Executes `PRAGMA wal_checkpoint(TRUNCATE)` before backup to guarantee all journaled transactions are merged.
- **Downloads Hub & Auto-Discovery**: Automatically lists all backups detected in the Downloads folder with date, size, and a **LATEST** indicator badge.
- **Safe 1-Tap Restore**: Automatically generates a safety copy of current data, safely terminates database locks, replaces the SQLite file, and invalidates Riverpod providers to trigger an instant reactive UI refresh.

### 9. Shop Profile Customization
- **Settings Profile Editor**: Custom input fields in Settings for:
  - **Shop / Business Name** (e.g. `DENIMAX GARMENT WASHING PLANT`)
  - **Factory / Plant Address** (e.g. `LAL GUTAWA, NEAR GUTAWA BANDH, RANCHI`)
  - **Contact Mobile Numbers** (e.g. `6205819401 / 9939336939`)
- **Universal Dynamic Synchronization**: Updates are instantly reflected across all A4 PDFs, thermal receipts, gate passes, routing slips, and QR payment labels.

### 10. Samsung Knox & Biometric Protection
- **Biometric App Lock**: Integrated with `local_auth` to authenticate operators via Samsung Knox fingerprint sensors or secure system PIN before unlocking Khata balances and financial audits.

---

## 📐 System Architecture & Flow

```mermaid
flowchart TD
    subgraph Intake_and_Planning
        IN[Garment Intake: 100 pcs] --> LOT[Lot Batching: DX Wash @ Rs 25/pc]
        LOT --> STAGE[Live Wash Pipeline: Wash -> Dry -> Finish]
    end

    subgraph Dispatch_and_Logistics
        STAGE --> DISP["Dispatch Gate Pass: 80 Good pcs<br/>Damaged / Lost: 20 pcs<br/>Final Delivery: Yes"]
        DISP --> SIGN[S-Pen Stylus Signature]
        SIGN --> GATEPASS["2' Thermal Gate Pass Slip (ESC/POS)"]
    end

    subgraph Billing_and_Deduplication
        DISP --> MODE{"Billing Mode"}
        MODE -->|"Separate Challan"| INV_CH["Challan-Specific Invoice"]
        MODE -->|"Consolidated"| INV_ALL["Combined Order Invoice"]
        INV_CH --> DEDUP{"Check Existing Bill"}
        INV_ALL --> DEDUP
        DEDUP -->|"First Generation"| BILL["Post Invoice: 80 pcs * Rs 25 = Rs 2,000<br/>(20 Damaged Pcs Excluded)"]
        DEDUP -->|"Subsequent Calls"| RETURN_OLD["Return Existing Invoice<br/>(0 Duplicates, 0 Ledger Double-Debits)"]
    end

    subgraph Settlement_and_Khata
        BILL --> KHATA["Customer Khata Ledger (Debit)"]
        PAY["Party Payment: Rs 5,000 (Credit)"] --> FIFO["FIFO Reconciliation Engine"]
        FIFO --> SETTLE["Mark Oldest Unpaid Invoices -> Paid"]
    end

    subgraph Output_and_Storage
        BILL --> A4["Vector A4 PDF Invoice"]
        BILL --> THERM["2' Thermal Invoice Slip + NPCI Locked QR"]
        KHATA --> DB[("Local SQLite Database (Drift)")]
        DB --> BKP["Auto-Export Snapshot -> Downloads Folder"]
    end
```

---

## 🛠 Technology Stack

| Layer | Technology | Purpose |
|---|---|---|
| **Framework** | [Flutter 3.x](https://flutter.dev/) | Cross-platform mobile/foldable UI framework |
| **Language** | [Dart 3.x](https://dart.dev/) | Strongly-typed, AOT-compiled language |
| **State Management** | [Flutter Riverpod 3.x](https://riverpod.dev/) | Reactive, compile-safe dependency injection & streams |
| **Database** | [Drift](https://drift.simonbinder.eu/) + [sqlite3](https://pub.dev/packages/sqlite3_flutter_libs) | Offline-first reactive SQLite with schema migrations |
| **Local Storage** | [shared_preferences](https://pub.dev/packages/shared_preferences) | Persistent key-value settings & shop profile cache |
| **Thermal Printing** | [blue_thermal_printer](https://pub.dev/packages/blue_thermal_printer) | 2" (58mm) Bluetooth ESC/POS with buffer throttling |
| **Document Export** | [pdf](https://pub.dev/packages/pdf) & [printing](https://pub.dev/packages/printing) | High-fidelity vector A4 PDF tax invoices & reports |
| **Biometrics** | [local_auth](https://pub.dev/packages/local_auth) | Samsung Knox fingerprint and system PIN verification |
| **Signatures** | [signature](https://pub.dev/packages/signature) | Low-latency touch/S-Pen stylus signature capture pad |
| **Charts** | [fl_chart](https://pub.dev/packages/fl_chart) | Production volume & financial P&L analytics |
| **QR Code** | [qr_flutter](https://pub.dev/packages/qr_flutter) | NPCI-compliant dynamic UPI QR rendering |

---

## 📂 Directory Layout

```
denimax_fold_erp/
├── android/                        # Native Android Gradle configuration & permissions
├── assets/                         # Factory fonts, logos, and icon assets
├── lib/
│   ├── core/
│   │   ├── constants/              # AppColors, AppConstants
│   │   ├── database/               # Drift AppDatabase, Tables, Migrations, DatabaseProvider
│   │   ├── printer/                # ThermalPrinterService (ESC/POS), PdfInvoiceGenerator (A4)
│   │   ├── responsive/             # FoldAdaptiveScaffold (Cover & Main Foldable Displays)
│   │   ├── security/               # BiometricsService (Samsung Knox local_auth)
│   │   ├── services/               # AppSettingsService, BackupRestoreService
│   │   └── theme/                  # Dark High-Contrast Industrial Theme
│   ├── features/
│   │   ├── billing/                # InvoicesView, BillingProviders (Consolidated & Challan Bills)
│   │   ├── customers/              # CustomersView, CustomerProviders, FIFO Settlement Engine
│   │   ├── expenses/               # ExpensesView, ExpenseProviders
│   │   ├── inventory/              # InventoryView, InventoryProviders (Chemicals & Raw Materials)
│   │   ├── khata/                  # KhataHubView, Customer Ledger 360
│   │   ├── payroll/                # PayrollView, Attendance Calendar, Salary Slips
│   │   ├── production/             # OrdersView, LotIntakeModal, FloorLandscapeView
│   │   ├── reports/                # FinancialReportView (P&L Charts, Cash Flow, Balances)
│   │   └── settings/               # SettingsView (Shop Profile, Wash Rates, Backup Hub)
│   └── main.dart                   # Application bootstrap & ProviderScope initialization
├── screenshots/                    # Complete UI walk-through and verification screenshots
├── test/                           # Automated unit, integration, and widget test suite
├── pubspec.yaml                    # Package dependencies and asset manifests
└── README.md                       # Master documentation
```

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>= 3.12.2`)
- [Android Studio](https://developer.android.com/studio) / Android SDK (Platform SDK 34+)
- Connected Android device or emulator (Physical device with Bluetooth recommended for thermal printing)

### Installation & Build

1. **Clone the repository**:
   ```bash
   git clone https://github.com/your-username/denimax_fold_erp.git
   cd denimax_fold_erp
   ```

2. **Install Flutter dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run code generation** (generates Drift database bindings):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application**:
   ```bash
   flutter run
   ```

### Running Unit & Integration Tests

The test suite covers database migrations, FIFO payment allocations, damaged garment logistics, duplicate invoice protection, and shop profile persistence:

```bash
flutter test
```

Expected output:
```
00:00 +0: Default 8 Washing Processes are seeded with exact PRD base rates
00:01 +1: Accrual Integrity Test
00:01 +5: Invoice snapshots Dispatch Challan Number from OrderDispatches
00:01 +7: Staff joiningDate filtering and non-default attendance toggle behavior
00:01 +8: Damaged goods dispatch handling and strict duplicate invoice prevention
00:01 +9: Party payment auto-updates unpaid invoices to Paid date-wise (FIFO)
00:01 +10: UPI QR Code Fixed Amount Tests
00:01 +11: Shop Name, Address, and Phone Numbers in AppSettingsService can be changed and persisted
00:01 +13: BackupRestoreService formats file sizes and performs database backup and restore
00:03 +14: DenimaxFoldErpApp boots into production and lot engine view
00:05 +15: All tests passed!
```

---

## 📦 Release Builds

To build an optimized standalone production APK:

```bash
flutter build apk --release
```

The resulting binary will be created at:
```
build/app/outputs/flutter-apk/app-release.apk
```

To install directly to a connected Android phone via ADB:
```bash
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

---

## 📸 Screenshots

| Production Orders & Lots | Order Details & Wash Treatments | Customer 360 & Khata Ledger |
|:---:|:---:|:---:|
| <img src="screenshots/screen_01_home.png" width="240" /> | <img src="screenshots/screen_07_order_detail.png" width="240" /> | <img src="screenshots/screen_31_customer_360.png" width="240" /> |

| Tax Invoices & Challans | S-Pen Gate Pass Sign-Off | Factory Settings & Backup Hub |
|:---:|:---:|:---:|
| <img src="screenshots/screen_12_invoices.png" width="240" /> | <img src="screenshots/screen_51_spen_drawn.png" width="240" /> | <img src="screenshots/screen_57_settings_view.png" width="240" /> |

---

## 📄 License & Intellectual Property

Copyright © 2026 DENIMAX Garment Washing Plant. All rights reserved.  
Proprietary Industrial Enterprise Resource Planning Software.
