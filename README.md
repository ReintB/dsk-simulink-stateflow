# DSK Simulink dan Stateflow

Kumpulan model Simulink dan Stateflow untuk mata kuliah **Praktikum Dasar Sistem Kontrol**, Teknologi Rekayasa Otomasi, Sekolah Vokasi, Universitas Diponegoro.

Isinya mencakup **Materi 3** (pemodelan sistem dan kontrol PID) dan **Materi 4** (Finite State Machine dengan Stateflow).

Disusun oleh Reinhart Barus, NIM 40040325650081, Kelas C.

## Kebutuhan

- MATLAB R2024b (versi lain mungkin bisa, tetapi diuji hanya pada R2024b)
- Simulink
- Stateflow (untuk Materi 4)

## Cara menggunakan

1. Unduh repo ini (**Code > Download ZIP**) lalu ekstrak, atau kloning:
   ```
   git clone https://github.com/ReintB/dsk-simulink-stateflow.git
   ```
2. Buka MATLAB dan jadikan folder hasil ekstrak sebagai **Current Folder**.
3. Untuk Materi 3 Praktikum 1 sampai 5, jalankan sekali di Command Window:
   ```matlab
   param
   ```
   Perintah ini memuat variabel seperti `A`, `R`, `m`, `c`, `k`, dan `Kp`. Ulangi hanya jika Anda menjalankan `clear` atau menutup MATLAB.
4. Ketik nama model di Command Window untuk membukanya, misalnya:
   ```matlab
   m3_01_tank_tanpa_pengendali
   ```
5. Tekan **Run**, lalu lihat hasilnya di Scope atau Display.

Materi 3 Praktikum 6 sampai 10 dan seluruh Materi 4 tidak memerlukan `param`.

## Daftar file

### Materi 3: Pemodelan dan kontrol PID

| No | File | Isi |
|----|------|-----|
| 1 | `m3_01_tank_tanpa_pengendali.slx` | Tank level tanpa pengendali |
| 2 | `m3_02_tank_kontrol_P.slx` | Tank level dengan kontrol proporsional |
| 3 | `m3_03_tank_kontrol_PID.slx` | Tank level dengan kontrol PID |
| 4 | `m3_04_msd_domain_waktu.slx` | Mass-spring-damper, domain waktu |
| 5 | `m3_05_msd_transfer_function.slx` | Mass-spring-damper, transfer function dan perbandingan |
| 6 | `m3_06_motor_dc_domain_waktu.slx` | DC servo motor, domain waktu |
| 7 | `m3_07_motor_dc_domain_s.slx` | DC servo motor, domain s |
| 8 | `m3_08_quarter_car_domain_waktu.slx` | Quarter car, domain waktu |
| 9 | `m3_09_quarter_car_domain_s.slx` | Quarter car, domain s |
| 10 | `m3_10_variasi_redaman.m` | Variasi koefisien redaman (menggunakan model praktikum 9) |

Praktikum 10 dijalankan dengan:
```matlab
m3_10_variasi_redaman
```
Hasilnya grafik tiga kurva dengan puncak sekitar 1,75; 1,46; dan 1,23 untuk `c1` = 500, 1500, 4000. Contoh hasil ada di `m3_10_hasil_variasi_redaman.png` dan `.fig`.

### Materi 4: Finite State Machine (Stateflow)

| No | File | Isi |
|----|------|-----|
| 1 | `m4_01_komponen_stateflow.slx` | Komponen Stateflow |
| 2 | `m4_02_mp3_player.slx` | MP3 player |
| 3 | `m4_03_traffic_light.slx` | Traffic light |
| 4 | `m4_04_lampu_sein.slx` | Lampu sein mobil |
| 5 | `m4_05_state_actions.slx` | State actions: entry, during, exit |
| 6 | `m4_06_integrasi.slx` | Integrasi MATLAB Function dan Simulink Function |

Beberapa model Materi 4 memakai **Manual Switch** sebagai input. Klik dua kali saklar saat simulasi berjalan untuk mengubah nilainya. Pastikan semua saklar di posisi atas sebelum Run. Untuk model yang Stop Time-nya `inf`, tekan **Stop** setelah selesai.

### File `buat_*.m`

Skrip `buat_m3_06.m` sampai `buat_m3_09.m` dan `buat_m4_01.m` sampai `buat_m4_06.m` membuat ulang model dari kode. Gunakan hanya jika model rusak atau hilang.

> **Peringatan:** menjalankan skrip ini menimpa model yang bernama sama. Simpan salinan terlebih dahulu.

## Catatan

- Parameter motor DC dan quarter car adalah **nilai contoh**, bukan data dari materi kuliah.
- Saat menutup model setelah demo, pilih **tidak menyimpan** supaya posisi saklar tidak berubah.

## Struktur folder

```
.
├── param.m
├── m3_01_... sampai m3_09_*.slx
├── m3_10_variasi_redaman.m
├── m3_10_hasil_variasi_redaman.png / .fig
├── m4_01_... sampai m4_06_*.slx
└── buat_*.m
```
