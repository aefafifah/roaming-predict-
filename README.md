# UAS Big Data AI – Prediksi Permintaan Pasar Roaming

Proyek ini merupakan implementasi sistem **Big Data dan Artificial Intelligence** untuk melakukan **prediksi permintaan pasar roaming** berdasarkan **analisis pola musiman bulanan**. Sistem dibangun dengan memanfaatkan simulasi **Hadoop MapReduce**, **PySpark**, metode **Machine Learning**, serta **Time Series Forecasting** untuk mendukung pengambilan keputusan bisnis berbasis data.

---

## Deskripsi Proyek

Tujuan utama proyek ini adalah menganalisis data transaksi roaming berskala besar guna:

- Mengidentifikasi pola musiman bulanan (peak season dan low season)
- Melakukan prediksi permintaan pasar roaming
- Menyediakan rekomendasi strategis bagi kebutuhan bisnis

Sistem dirancang sebagai **pipeline Big Data end-to-end**, mencakup proses pemuatan data, pemrosesan terdistribusi, pemodelan, evaluasi, serta visualisasi hasil analisis.

---

## Fitur Utama

- Analisis pola musiman bulanan
- Pemrosesan data skala besar menggunakan Hadoop MapReduce (simulasi) dan PySpark
- Implementasi tiga model Machine Learning:
  1. Linear Regression  
  2. Random Forest Regressor  
  3. Gradient Boosting Regressor
- Prediksi time series menggunakan Holt-Winters Exponential Smoothing
- Visualisasi hasil analisis dalam 12 grafik dashboard
- Rekomendasi bisnis berbasis data

---

## Teknologi yang Digunakan

### Bahasa dan Library

- Python 3.12.2
- Pandas, NumPy
- Scikit-learn
- Matplotlib, Seaborn
- Statsmodels
- Joblib

### Big Data Tools

- PySpark
- Hadoop MapReduce (Simulation)

---

## Alur Kerja Proyek

### Bagian 1 – Analisis Data dan Machine Learning

1. **Setup Environment**
   - Inisialisasi PySpark dan Hadoop MapReduce simulation

2. **Data Loading dan Preprocessing**
   - Memuat data CSV (±89.000 baris)
   - Pembersihan data dan penanganan missing values
   - Feature engineering dengan kolom `month`

3. **Big Data Processing**
   - Agregasi data bulanan menggunakan MapReduce simulation
   - Analisis terdistribusi menggunakan PySpark SQL

4. **Machine Learning**
   - Pelatihan tiga model Machine Learning
   - Evaluasi performa dan analisis feature importance

5. **Time Series Forecasting**
   - Prediksi permintaan tiga bulan ke depan menggunakan Holt-Winters

6. **Visualisasi**
   - Tren pendapatan bulanan
   - Volume transaksi per bulan
   - Pola musiman (polar chart)
   - Heatmap korelasi

---

### Bagian 2 – Train-Test Split dan Analisis Akurasi

- Random split (80/20)
- Stratified split berdasarkan bulan
- Cross-validation 5-fold
- Metrik evaluasi: R², RMSE, MAE, MAPE
- Analisis akurasi prediksi per bulan
- Analisis residual dan distribusi error

---

### Bagian 3 – Penambahan Kolom Bulan

- Penambahan kolom `month` pada data
- Distribusi bulan non-sekuensial
- Validasi distribusi dan identifikasi peak season

---

## Metrik Performa

- R² Score hingga 0.85
- Akurasi prediksi 85–95% pada bulan tertentu
- Variasi musiman 25–35%
- Interval kepercayaan 95% dan 99%

---

## Business Insights

### Pola Musiman

- Peak season: Maret, Juli, Desember
- Low season: Februari, November
- Perbedaan pendapatan hingga 35%

### Rekomendasi Strategis

**Marketing**
- Fokus anggaran pada peak season
- Promosi khusus pada low season

**Resource Planning**
- Penyesuaian inventori hingga 30%
- Optimasi tenaga kerja berbasis pola bulanan

**Pricing Strategy**
- Dynamic pricing
- Paket roaming spesifik per bulan

---

## Cara Menjalankan Proyek

### Persyaratan

```bash
pip install pyspark pandas numpy matplotlib seaborn scikit-learn statsmodels joblib
## Eksekusi

Jalankan proyek melalui **Jupyter Notebook** dengan memilih opsi **Run All** atau **Run Cells** secara berurutan.

```

## Output

- File visualisasi (`.png`)
- Laporan analisis (`.json`)
- Model Machine Learning tersimpan (`.pkl`)

