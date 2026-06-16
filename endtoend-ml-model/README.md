# 🧪 ML Model Training & Research Workspace

Repositori ini berisi kode eksperimen, Jupyter Notebooks, dataset, dan model machine learning terserialisasi untuk prediksi harga rumah dan segmentasi pelanggan.

---

## 📋 Deskripsi Project

Project ini berfungsi sebagai laboratorium riset di mana model machine learning dilatih, dievaluasi, dan disimpan sebelum di-deploy ke server Flask backend.

Ada dua model utama yang dikembangkan di sini:
1. **Model Regresi (California Housing Price Prediction)**:
   - **Algoritma**: Random Forest Regressor.
   - **Dataset**: California Housing Dataset (bawaan dari `scikit-learn`).
   - **Tujuan**: Memprediksi harga rumah median berdasarkan 8 fitur demografis/geografis (seperti Median Income, House Age, Latitude, Longitude, dsb).
   - **Output**: `regression_model.pkl`.

2. **Model Kluster (Customer Segmentation)**:
   - **Algoritma**: K-Means Clustering (dengan $k = 4$ kluster optimal).
   - **Dataset**: `Mall_Customers.csv`.
   - **Fitur Terpilih**: `Age` (Usia), `Annual Income (k$)` (Pendapatan dalam ribuan USD), dan `Spending Score (1-100)` (Skor Belanja).
   - **Output**: `cluster_model.pkl` (Model KMeans) & `scaler_cluster.pkl` (StandardScaler).

---

## 📁 Struktur File Project

```text
endtoend-ml-model/
│
├── Mall_Customers.csv    # Dataset pelanggan mall untuk model clustering
├── Regression.ipynb      # Jupyter Notebook untuk training Random Forest Regressor
├── Clustering.ipynb      # Jupyter Notebook untuk scaling dan training KMeans clustering
│
├── requirements.txt      # Daftar dependensi Python (pandas, numpy, scikit-learn, dll.)
│
# Model Terserialisasi (Hasil Ekspor)
├── regression_model.pkl  # Model prediksi harga rumah tersimpan
├── cluster_model.pkl     # Model KMeans clustering tersimpan
└── scaler_cluster.pkl    # StandardScaler untuk menormalkan data input cluster
```

---

## 🛠️ Cara Instalasi

### Prasyarat
- **Python** versi 3.8 hingga 3.12 (disarankan Python 3.12).
- **pip** (Python package manager).

### Langkah-Langkah Instalasi

1. Masuk ke direktori model:
   ```bash
   cd endtoend-ml-model
   ```

2. Buat virtual environment baru:
   ```bash
   python -m venv .modelvenv
   ```

3. Aktifkan virtual environment:
   - **Windows:**
     ```bash
     .modelvenv\Scripts\activate
     ```
   - **Mac/Linux:**
     ```bash
     source .modelvenv/bin/activate
     ```

4. Install semua pustaka dependensi yang dibutuhkan:
   ```bash
   pip install -r requirements.txt
   ```

5. Install Jupyter Notebook / JupyterLab agar bisa membuka file `.ipynb`:
   ```bash
   pip install jupyter
   ```
   *(Catatan: Jika Anda menggunakan VS Code, Anda juga bisa langsung membuka notebook dengan menginstal ekstensi Jupyter di VS Code).*

---

## 🚀 Cara Pemakaian

### 1. Eksperimen dan Training Model
Untuk melatih ulang model atau memodifikasi algoritma:
1. Jalankan Jupyter notebook:
   ```bash
   jupyter notebook
   ```
2. Buka notebook sesuai model yang ingin Anda kembangkan:
   - **`Regression.ipynb`**: Berisi proses memuat dataset California Housing, pembagian training/test set, tuning hyperparameter Random Forest, evaluasi MSE/R2, dan ekspor ke `regression_model.pkl`.
   - **`Clustering.ipynb`**: Berisi proses pemuatan `Mall_Customers.csv`, standarisasi skala fitur menggunakan `StandardScaler`, penentuan jumlah kluster optimal (Metode Elbow & Silhouette), visualisasi 2D/3D kluster, dan ekspor model ke `cluster_model.pkl` serta scaler ke `scaler_cluster.pkl`.
3. Jalankan seluruh cell (Run All) untuk melatih kembali model dan menghasilkan file `.pkl` yang baru.

### 2. Deploy Model ke Server Backend
Setelah file `.pkl` yang baru berhasil dibuat di direktori ini, Anda harus memindahkannya ke direktori backend Flask agar server menggunakan versi model terbaru Anda:

Salin file model berikut:
- `regression_model.pkl`
- `cluster_model.pkl`
- `scaler_cluster.pkl`

Lalu paste/tempel ke dalam folder model backend Flask:
`../endtoend-ml-flask/models/`
