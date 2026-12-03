# ZC-HPP — Planning

> Point of Sale untuk kalkulasi **HPP (Harga Pokok Penjualan)** & **Untung**
> Perencanaan v1.0 — menunggu persetujuan sebelum implementasi.

---

## 1. Ringkasan Produk

Aplikasi untuk menghitung **biaya produksi per satuan** dari daftar bahan,
lalu membandingkannya dengan **harga jual** agar terlihat **untung & margin**.

Dua skenario utama:

| Skenario | Input | Output |
|---|---|---|
| **Minuman (es sachet)** | Cup Rp500, rentengan 1:1.5, gula 15g, sedotan, kresek | HPP/sachet, Untung, Margin |
| **Makanan (wonton)** | Ayam hari ini Rp30rb, tepung, bumbu, total produksi 200 pcs | HPP/pcs, Untung, Margin |

**Inti produk:** HPP dihitung dari **Resep (BOM)** × **Harga bahan saat ini**.
Jadi kalau harga ayam naik atau cup diganti yang lebih murah, HPP ikut berubah
otomatis tanpa perlu menghitung ulang manual.

---

## 2. Alur Pengguna

```
Masuk App
  └─> Pilih Produk (es sachet / wonton)
        └─> Tampilkan Resep (daftar bahan + qty)
              └─> Kalkulator HPP otomatis
                    └─> Tampilkan: HPP/satuan, Untung, Margin
                          └─> Simpan Log Produksi
                                └─> Lihat Laporan HPP harian
```

---

## 3. Fitur per Fase

### Phase 1 — MVP (wajib)

| # | Fitur | Detail |
|---|---|---|
| 1 | **Manajemen Produk** | CRUD produk: nama, kategori (minuman/makanan), harga jual, satuan (sachet/pcs), deskripsi |
| 2 | **Manajemen Bahan** | CRUD bahan: nama, kategori, satuan (ml/g/kg/pcs), harga beli, supplier, stok |
| 3 | **Manajemen Resep (BOM)** | Tambah/edit bahan per produk: nama bahan + jumlah per satuan. Versi resep (v1, v2...) |
| 4 | **Kalkulator HPP** | HPP/satuan = Σ (qty bahan × harga beli) ÷ jumlah produksi |
| 5 | **Kalkulator Untung** | Untung = (harga jual − HPP) × jumlah; Margin % = untung ÷ omzet |
| 6 | **Log Produksi** | Catat jumlah produksi per sesi (misal: 200 sachet hari ini) |
| 7 | **Laporan HPP** | Rincian HPP per produk & per bahan, filter tanggal |

**Catatan penting:** untuk es sachet, konsep **rentengan** (misal 1:1.5)
dihandling sebagai jenis bahan khusus — kuantitas dihitung dari rasio,
bukan angka absolut. Ini yang bikin HPP minuman akurat.

### Phase 2 — Power Features

| # | Fitur | Detail |
|---|---|---|
| 8 | **Manajemen Supplier & Pembelian** | Supplier + riwayat pembelian, harga beli per transaksi |
| 9 | **Manajemen Stok** | Stok masuk/keluar saat log produksi, stok minimum |
| 10 | **Notifikasi Bahan Habis** | Peringatan bahan mendekati stok minimum |
| 11 | **Ekspor/Impor CSV** | Backup data produk/bahan/resep |
| 12 | **History HPP** | Arsip HPP versi (harga HPP bulan lalu vs sekarang) |

### Phase 3 — Advanced

| # | Fitur | Detail |
|---|---|---|
| 13 | **Multi-user / Role** | Owner, Admin, Kasir |
| 14 | **Cloud Sync (Firebase)** | Backup otomatis ke cloud |
| 15 | **Ekspor PDF / Cetak** | Laporan HPP & untung untuk cetak |

---

## 4. Data Model

```dart
// data/models/

class Produk {
  id, name, category: 'minuman'|'makanan',
  sellingPrice: double, unit: 'sachet'|'pcs', description, isActive
}

class Resep {
  id, productId, version: int,
  // materials:
  //   { materialId, quantity: double, unit, type: 'absolut'|'rasio' }
}

class Bahan {
  id, name, category, unit,
  costPerUnit: double, purchasePrice: double,
  supplierId, stockOnHand: double, stockMinimum: double,
  updatedAt: DateTime
}

class LogProduksi {
  id, productId, recipeVersion: int,
  producedAt: DateTime, producedQty: int,
  hppPerUnit: double, totalCost: double,
  sellingTotal: double, grossProfit: double, marginPercent: double
}

class Supplier {
  id, name, contact, createdAt
}
```

### Rumus

```dart
HPP/satuan = Σ (qty_bahan × harga_beli_bahan) ÷ producedQty

Gross Profit = (hargaJual − HPP) × jumlahProduksi
Margin %     = grossProfit ÷ omzet
```

`type: 'rasio'` (untuk rentengan) dihitung sebagai:
`qty = (1 × hargaSirup) + (ratio × hargaAir)` — dengan air dianggap Rp0.

---

## 5. Arsitektur & Tech Stack

Karena ini keluarga ZC, **ikuti pola ZC-POS** biar konsisten:

```
lib/
├── app/              DI, routing (GoRouter)
├── core/             Result<T>, constants, services, themes, utilities
├── data/             datasources (local/remote), models, repositories
├── domain/           entities, repositories (abstract), usecases
└── presentation/     providers, screens, widgets (app_*)
```

**Stack:**
- Flutter 3.x + Dart 3.8
- Riverpod 2.x (Notifier/State) + GoRouter 17
- Material 3
- sqflite (local-first) + shared_preferences
- Firebase Firestore (opsional, Phase 2)
- `unified_esc_pos_printer` untuk cetak laporan (opsional)

**Reuse dari ZC-POS:**
- `AppSizes`, `AppColors`, `AppTheme` (Lato + Poppins)
- Widgets: `AppButton`, `AppTextField`, `AppDialog`,
  `AppEmptyState`, `AppProgressIndicator`, `AppErrorWidget`, `AppSnackBar`
- Pola error handling: `Result<T>`

---

## 6. Estimasi Effort

| Fase | Fitur | Estimasi |
|---|---|---|
| Phase 1 | 7 fitur MVP | **2–3 minggu** (1 developer) |
| Phase 2 | 5 fitur | **2 minggu** |
| Phase 3 | 3 fitur | **2 minggu** |

Total ~7 minggu untuk full project.

---

## 7. Asumsi

1. Aplikasi **offline-first** (bisa jalan tanpa internet) seperti ZC-POS.
2. Data tersimpan **lokal (SQLite)** dulu, cloud (Firebase) baru Phase 2.
3. Satu perangkat satu user (Phase 3 baru multi-user).
4. Harga bahan bisa diubah manual, HPP dihitung ulang otomatis.

---

## 8. Pertanyaan yang Perlu Diklarifikasi

Sebelum mulai, aku perlu konfirmasi:

1. **Platform:** Mobile (Android/iOS) seperti ZC-POS, atau **Web** dulu (lebih cepat dipakai owner toko)?
2. **User:** Single user atau multi-user (beberapa kasir)?
3. **Cloud:** Langsung pakai Firebase, atau murni lokal dulu?
4. **Prioritas:** Mau fokus ke **akurasi HPP** dulu atau **kemudahan laporan/print** dulu?
5. **Data awal:** Ada data bahan/produk yang mau langsung diinput, atau dari nol?

---

## 9. Keputusan yang Perlu Kamu Setujui

- [ ] **Arsitektur mengikuti ZC-POS** (Clean Architecture + Riverpod + Material 3)
- [ ] **Design system reuse** dari ZC-POS (AppTheme/AppSizes/AppColors/widgets)
- [ ] **Offline-first + SQLite**, Firebase menyusul Phase 2
- [ ] **Rasio (rentengan)** sebagai fitur wajib di Phase 1
- [ ] **Scope Phase 1** = 7 fitur MVP di atas
- [ ] **Estimasi 2–3 minggu** untuk Phase 1

---

## Status

> **Menunggu persetujuan.** Kalau semua di atas oke, aku mulai bangun ZC-HPP.
