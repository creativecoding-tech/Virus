## Virus 🦠

__Virus__ adalah sebuah project seni generatif (_generative art_) interaktif yang dibangun menggunakan __Processing__.

📺 __Demo__: [Tonton di YouTube](https://youtu.be/8DLKwIkF2oc)

Project ini memvisualisasikan koleksi kurva Bézier yang tersebar dalam pola grid 5x4, yang dapat bertransformasi menjadi pola spiral Phyllotaxis organik. Setiap pola terdiri dari 80 kurva Bézier yang juga disusun menggunakan pola Phyllotaxis, dengan control point yang beranimasi secara dinamis, menciptakan efek visual yang menyerupai organisme mikroskopis yang bergerak.

## Fitur Utama

- __Grid Pattern__: 20 pola kurva (5 kolom x 4 baris) yang tersebar merata di layar
- __Mode Phyllotaxis__: Transformasi dari grid teratur menjadi pola spiral berdasarkan Golden Angle (137.5°)
- __Kurva Bézier Phyllotaxis__: Setiap pola mengandung 80 kurva yang juga disusun menggunakan pola Phyllotaxis
- __Dual-Level Phyllotaxis__:
  - **Level 1**: 20 pattern center yang bertransformasi dari grid ke spiral Phyllotaxis
  - **Level 2**: 80 kurva dalam setiap pattern disusun dengan Phyllotaxis (Golden Angle)
- __Oscillating Control Point__: Control point bergerak dalam pola spiral dengan easing smooth (sine wave)
- __Efek Jejak (Trails)__: Menggunakan teknik alpha blending untuk menciptakan efek jejak gerakan yang halus
- __Dual Mode Rendering__: Mode Grid dan mode Phyllotaxis dengan transisi interpolasi yang smooth
- __Full Screen Mode__: Visualisasi ditampilkan dalam mode layar penuh

## Kontrol (Controls)

Anda dapat berinteraksi dengan visualisasi menggunakan input berikut:

| Input | Aksi |
| --- | --- |
| __Klik Mouse__ | Toggle animasi (start/stop) |
| __Tekan 'A'__ | Toggle antara Grid mode dan Phyllotaxis mode |

Animasi dimulai dalam keadaan terhenti. Klik mouse untuk memulai/menghentikan animasi. Tekan 'A' untuk mengubah layout dari grid ke pola spiral Phyllotaxis.

## Cara Menjalankan

1. Pastikan Anda sudah menginstal Processing IDE.
2. Clone atau download repositori ini.
3. Buka file `Virus.pde`.
4. Tekan tombol __Run__ (Play) atau tekan `Ctrl+R` (Windows/Linux) / `Cmd+R` (Mac).

## Teknis

Project ini menggunakan:

- __Processing 3+__ dengan renderer `P2D` untuk performa optimal
- __BezierCurve class__ untuk mengelola setiap kurva secara independen
- __Algoritma Phyllotaxis__: Menggunakan Golden Angle (137.5°) dan rumus:
  - `angle = index × 137.5°`
  - `radius = min(width,height) × 0.35 × sqrt(index) / sqrt(totalPatterns)`
  - `x = width/2 + radius × cos(angle)`
  - `y = height/2 + radius × sin(angle)`
- __Lerp Interpolation__: Transisi smooth antara posisi grid dan posisi Phyllotaxis
- __Sine Wave Easing__: Control point beranimasi dengan pola ease-in-out menggunakan fungsi sinus
- __Alpha Blending__: Layer semi-transparan untuk efek trails yang artistik

### Struktur File

- `Virus.pde` - File utama yang mengatur setup grid, animasi Phyllotaxis, dan kontrol interaksi
- `BezierCurve.pde` - Class untuk mengelola setiap kurva Bézier (anchor points, control point, animasi)

## Konsep Matematika

Project ini menggabungkan beberapa konsep geometri dan animasi:

1. __Grid Regular__: Struktur 5x4 dengan spacing dinamis berdasarkan ukuran layar
2. __Dual-Level Phyllotaxis__:
   - **Level 1 (Pattern Position)**: 20 pattern center dengan rumus:
     - `angle = index × 137.5°` (Golden Angle)
     - `radius = min(width,height) × 0.35 × sqrt(index) / sqrt(totalPatterns)`
   - **Level 2 (Curve Distribution)**: 80 kurva per pattern dengan rumus:
     - `angle = index × 137.5°`
     - `radius = scaleFactor × sqrt(index)`
3. __Kurva Bézier__: Kurva parametrik dengan 2 anchor points dan 1 control point yang beranimasi
4. __Easing Function__: Smooth ease-in-out menggunakan `sin(t - HALF_PI)` untuk osilasi natural
5. __Linear Interpolation (Lerp)__: Transisi posisi dengan formula `position = lerp(current, target, 0.05)`

## Parameter

Parameter penting yang dapat dimodifikasi:

- `goldenAngle = 137.5` - Sudut emas untuk pola Phyllotaxis
- `scaleFactor = 6` - Mengontrol spacing antar titik dalam setiap pola
- `cols = 5, rows = 4` - Dimensi grid
- `curvesPerPattern = 80` - Jumlah kurva per pola
- `lerpSpeed = 0.05` - Kecepatan transisi antar mode
- `cycleDuration = 120` - Frame per siklus osilasi control point

## Lisensi

Proyek ini dilisensikan di bawah __Apache License 2.0__. Lihat file LICENSE untuk detail selengkapnya.

---

_Dibuat untuk eksplorasi visualisasi pola Phyllotaxis dengan kurva Bézier yang dinamis._
