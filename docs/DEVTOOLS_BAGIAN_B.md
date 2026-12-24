# Bagian B — Performance & Optimization (`hr_mini`)

## Perangkat dan mode pengujian

- **Perangkat:** Vivo V2434 (`10DF8T03C2001AM`)
- **Mode:** build `profile`
- **Rendering engine:** Impeller
- **Rute teruji:** `/karyawan` (optimal), dengan pembanding baseline `/karyawan-lambat`
- **Validasi awal:** `flutter analyze` bersih; 24 unit/widget test lulus

## Ringkasan bukti DevTools (`/karyawan`)

| Bukti | Metrik utama | Catatan |
| :--- | :--- | :--- |
| **B.1 Performance / FPS** | Rata-rata `60 FPS`, frame time di bawah `17 ms`, tanpa jank terlihat | Engine Impeller; tombol Performance Overlay nonaktif di sesi ini |
| **B.2 CPU Profiler** | Durasi `1.2 s`, `2659` sampel (`2227 Hz`, depth `128`, `Bottom Up` dan `CPU Flame Chart`) | Siklus frame normal (`drawFrame`, `flushPaint`, `compositeFrame`) tanpa hotspot aplikasi dominan |
| **B.3 Memory** | `All Classes` Dart Heap `15.6 MB`, grafik stabil | `_KaryawanTile` dan `OctoImage` masing-masing 13 instance (`0.4 KB` / `1.4 KB`) |

## Lampiran screenshot

- **B.1:** tab **Performance** (`image_45c2a7.png`) dan bukti pencarian `"rina"` (`image_45c326.png`).
- **B.2:** CPU Profiler **Bottom Up** (`image_45b01b.png`, `image_45a572.png`) dan **CPU Flame Chart** (`image_45a138.png`).
- **B.3:** tab **Memory** (`image_45ac5a.png`).

> Catatan lampiran: keenam file screenshot di atas belum ditemukan di folder `docs/`. Salin file tersebut ke folder itu agar referensi lampiran dapat dibuka.

## Perbandingan baseline dan optimal

Metrik baseline tidak dicantumkan karena belum direkam. Pengujian kedua rute sebaiknya memakai perangkat, mode, dan aksi yang sama.

| Metrik | Baseline `/karyawan-lambat` | Optimal `/karyawan` |
| :--- | :--- | :--- |
| Rata-rata FPS | Belum direkam | `60 FPS` |
| Frame time | Belum direkam | Di bawah `17 ms` |
| Jank pada tangkapan Performance | Belum direkam | Tidak terlihat |
| CPU Profiler | Belum direkam | `1.2 s`, `2659` sampel, `2227 Hz`, depth `128`; Bottom Up dan CPU Flame Chart |
| Memory | Belum direkam | Dart Heap `15.6 MB`, grafik stabil; `_KaryawanTile` 13 instance (`0.4 KB`), `OctoImage` 13 instance (`1.4 KB`) |
| Aksi pembanding | Buka daftar, cari `rina`, hapus pencarian, lalu scroll | Buka daftar, cari `rina`, hapus pencarian, lalu scroll |

## Cara menjalankan di Vivo V2434

ADB berada di `C:\Users\ACER\AppData\Local\Android\sdk\platform-tools`. Untuk menambahkannya ke PATH PowerShell saat ini:

```powershell
$env:ANDROID_HOME = 'C:\Users\ACER\AppData\Local\Android\sdk'
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
$env:HOME = $env:USERPROFILE
$env:ANDROID_USER_HOME = Join-Path $env:USERPROFILE '.android'
$env:Path = "$env:ANDROID_HOME\platform-tools;$env:Path"
adb devices -l
```

Skrip workspace mengatur path ADB, Git, Flutter, dan Android home sebelum menjalankan profile pada perangkat:

```powershell
# Rute optimal
.\tools\run_profile.ps1 -Route /karyawan

# Rute baseline
.\tools\run_profile.ps1 -Route /karyawan-lambat
```

Biarkan proses berjalan dan buka URL `Flutter DevTools debugger and profiler` yang dicetak terminal pada browser di komputer yang sama. URL VM Service berubah setiap kali aplikasi dijalankan ulang.

## Optimisasi pada kode

| Area | Implementasi |
| :--- | :--- |
| Pembuatan item | `ListView.builder` membangun item sesuai kebutuhan; `itemExtent: 72` memberi tinggi item tetap. |
| Identitas item | Setiap `ListTile` memakai `ValueKey(k.nik)`. |
| Gambar | `CachedNetworkImage` memakai cache dan `memCacheWidth: 144` untuk mengendalikan ukuran decode avatar. |
| Rebuild | `_KolomCari` mengirim query menggunakan `context.read`; `_DaftarKaryawan` saja yang mendengarkan notifier menggunakan `context.watch`. |
| Baseline | `HalamanKaryawanLambat` sengaja menggunakan `setState`, `ListView(children: ...)`, dan `Image.network` sebagai pembanding. |
| Siklus hidup | `ChangeNotifierProvider` memiliki notifier dan memanggil disposal saat provider dilepas. `HalamanJam` membatalkan `Timer` di `dispose()`. |
| Repaint | `HalamanJam` memakai `RepaintBoundary` untuk teks jam. `ListView.builder` sudah memasang repaint boundary per item secara default. |

## Kesimpulan

Pada sesi profile di Vivo V2434, rute optimal `/karyawan` mencatat rata-rata `60 FPS`, frame time di bawah `17 ms`, dan tanpa jank terlihat. CPU Profiler menunjukkan siklus frame normal tanpa hotspot aplikasi dominan. Memory mencatat Dart Heap `15.6 MB` dengan grafik stabil. Data baseline belum direkam dan screenshot yang disebutkan di atas belum ditemukan di folder `docs/`.
