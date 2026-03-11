# Firebase Firestore Schema Documentation

## Database Structure

```
firestore/
└── artifacts/
    └── {appId}/ (contoh: hse-core-final)
        └── public/
            └── data/
                ├── driverRecruitment/
                │   └── {docId}
                ├── leaveRequests/
                │   └── {docId}
                ├── fleetDrivers/
                │   └── {docId}
                ├── fleetVehicles/
                │   └── {docId}
                ├── safetyPatrol/
                │   └── {docId}
                ├── incidents/
                │   └── {docId}
                ├── auditApar/
                │   └── {docId}
                ├── uks/
                │   └── {docId}
                ├── logistik/
                │   └── {docId}
                ├── masterBarang/
                │   └── {docId}
                └── customerItems/
                    └── {docId}
```

---

## Collection Schemas

### 📋 driverRecruitment
**Purpose**: Track recruitment pipeline driver

```javascript
{
  date: "2024-03-11",                    // Tanggal aplikasi
  name: "Bambang Sudrajat",              // Nama calon driver
  phone: "081234567890",                 // No. WhatsApp
  address: "Jl. Merdeka No. 123",        // Alamat tinggal
  sim: "B1 Umum",                        // Jenis SIM
  experience: 5,                         // Tahun pengalaman
  reference: "Pak Bondan",               // Referensi (opsional)
  status: "Applied",                     // Applied|Interview|Test Drive|Medical Checkup|Accepted|Rejected
  notes: "Pengalaman highway",           // Keterangan
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 🚗 fleetDrivers
**Purpose**: Master data driver aktif

```javascript
{
  name: "Bambang Sudrajat",              // Nama lengkap
  sim_type: "B1 Umum",                   // Golongan SIM
  sim_expiry: "2025-12-31",              // Masa berlaku SIM
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 🚙 fleetVehicles
**Purpose**: Master data kendaraan

```javascript
{
  plate: "B 1234 CD",                    // Plat nomor
  model: "Mitsubishi Canter",            // Tipe unit
  stnk_expiry: "2025-06-15",             // Masa STNK
  tax_expiry: "2025-03-31",              // Masa pajak
  kir_expiry: "2025-08-20",              // Masa KIR
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 📅 leaveRequests
**Purpose**: Pengajuan cuti/ijin

```javascript
{
  employee_name: "Bambang Sudrajat",     // Nama karyawan
  reason_type: "Cuti Tahunan",           // Cuti Tahunan|Sakit|Ijin Khusus|Ijin Pulang Cepat
  start_date: "2024-03-15",              // Mulai tanggal
  est_arrival: "2024-03-20",             // Estimasi hadir
  act_arrival: "2024-03-20",             // Aktual hadir
  status: "Approved",                    // Pending|Approved|Rejected
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 🔍 safetyPatrol
**Purpose**: Hasil inspeksi HSE

```javascript
{
  date: "2024-03-11",                    // Tanggal patrol
  area: "Warehouse A",                   // Lokasi/area
  findings: "Alat safety incomplete",    // Temuan detail
  status: "Open",                        // Open|In Progress|Closed
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### ⚠️ incidents
**Purpose**: Laporan insiden

```javascript
{
  date: "2024-03-11T14:30:00",           // Waktu kejadian
  type: "Kecelakaan Kerja",              // Kecelakaan Kerja|Nearmiss|Kerusakan Aset|Pencurian|Lainnya
  findings: "Karyawan terpeleset...",    // Temuan kejadian detail
  status: "Investigating",                // Pending|Investigating|Resolved
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 🔥 auditApar
**Purpose**: Inspeksi APAR (Fire Safety)

```javascript
{
  code: "APAR-001",                      // Kode APAR
  location: "Entrance",                  // Lokasi penempatan
  status: "Good",                        // Good|Expired|Pressure Low|No Tag
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 🏥 uks
**Purpose**: Rekam medis UKS

```javascript
{
  date: "2024-03-11T09:30:00",           // Waktu kunjungan
  name: "Bambang Sudrajat",              // Nama karyawan
  dept: "Logistik",                      // Produksi|Logistik|Office|Driver|Workshop
  category: "Ringan",                    // Ringan|Kecelakaan Kerja|Darurat
  temp: "36.5",                          // Suhu dalam °C
  bp: "120/80",                          // Tekanan darah
  spo2: "98",                            // SPO2 dalam %
  complaint: "Demam dan batuk",          // Keluhan/simptom
  rest_status: "Istirahat",              // Bekerja Kembali|Istirahat|Ijin Pulang|Rujuk RS
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 📦 logistik
**Purpose**: Transaksi barang masuk/keluar

```javascript
{
  date: "2024-03-11",                    // Tanggal transaksi
  type: "Masuk",                         // Masuk|Keluar
  category: "APD",                       // P3K|APD|Umum
  item: "Safety Helmet",                 // Nama barang (dari masterBarang)
  qty: 10,                               // Jumlah
  recipient: "Ahmad",                    // Penerima (jika Keluar)
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 📋 masterBarang
**Purpose**: Master item untuk inventory

```javascript
{
  category: "APD",                       // P3K|APD|Umum
  name: "Safety Helmet Yellow",          // Nama barang
  unit: "Pcs",                           // Pcs|Box|Set|Unit|Roll|Pasang
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

### 🔄 customerItems
**Purpose**: Retur dan klaim customer

```javascript
{
  cust: "PT Jaya Sentosa",               // Nama customer
  item: "Bearing 6205",                  // Nama barang
  qty: 5,                                // Jumlah
  unit: "Pcs",                           // Satuan
  status: "Klaim",                       // Damage|Loss|Return|Klaim
  notes: "Rusak saat pengiriman",        // Keterangan detail
  timestamp: Timestamp(...)               // Waktu input (auto)
}
```

---

## Data Types Reference

| Type | Format | Contoh | Catatan |
|------|--------|--------|---------|
| date | YYYY-MM-DD | 2024-03-11 | HTML date input |
| datetime-local | YYYY-MM-DDTHH:MM | 2024-03-11T14:30 | HTML datetime-local |
| text | String | "value" | Free text input |
| number | Number | 10, 5.5 | Numeric value |
| select | String | "Status" | From predefined options |
| textarea | String (multi-line) | "Long text..." | Multi-line text |
| Timestamp | Firestore Timestamp | serverTimestamp() | Auto-generated |

---

## Performance Tips

### Indexing
Untuk query yang lebih cepat, create composite indexes:
- `driverRecruitment`: status, timestamp
- `leaveRequests`: employee_name, start_date
- `logistik`: category, date
- `incidents`: status, date

### Pagination
Untuk collection besar, implement pagination:
```javascript
// Fetch 20 documents
const first = await db.collection('incidents')
  .orderBy('date', 'desc')
  .limit(20)
  .get();

// Next page
const next = await db.collection('incidents')
  .orderBy('date', 'desc')
  .startAfter(lastVisible)
  .limit(20)
  .get();
```

### Real-time Listeners
- Gunakan `onSnapshot()` untuk live updates
- Atur listener hanya untuk collection yang needed
- Unsubscribe listener pada cleanup

---

## Backup & Restore

### Automated Backups (Firebase Features)
Firebase Auto Backup tersedia untuk Blaze plan

### Manual Export
```bash
gcloud firestore export gs://bucket-name/backup-name
```

---

## Troubleshooting

**Q: Document tidak muncul di app**  
A: Check Firestore rules, pastikan authenticated user punya akses

**Q: Real-time listener tidak update**  
A: Verify listener active, check network connection

**Q: Storage quota exceeded**  
A: Archive old data, upgrade Firebase plan

---

**Last Updated**: March 2026
