# 🚀 AI-Powered Web Application

Aplikasi web berbasis Flask yang mengintegrasikan Machine Learning untuk prediksi harga rumah dan segmentasi pelanggan.

## 📋 Deskripsi

Aplikasi ini menyediakan dua fitur utama berbasis AI:
1. **Prediksi Harga Rumah** - Menggunakan model Random Forest Regression untuk memprediksi harga rumah berdasarkan data California Housing Dataset
2. **Segmentasi Pelanggan** - Menggunakan algoritma KMeans Clustering untuk mengelompokkan pelanggan berdasarkan usia, pendapatan tahunan, dan skor belanja

## ✨ Fitur

- 🏠 **Prediksi Harga Rumah**: Prediksi harga berdasarkan 8 fitur (median income, umur rumah, rata-rata kamar, dll)
- 👥 **Clustering Pelanggan**: Segmentasi pelanggan ke dalam 4 kluster berbeda
- 📊 **Visualisasi Data**: Menampilkan hasil clustering
- 🎨 **UI Modern**: Interface yang responsive dan user-friendly
- 🔌 **RESTful API**: API endpoints yang mudah digunakan

## 🛠️ Teknologi yang Digunakan

- **Python**: 3.12
- **Backend**: Flask 3.0.0
- **Machine Learning**: scikit-learn 1.5.2
- **Data Processing**: NumPy 2.3.4
- **Model Serialization**: Joblib 1.5.2
- **CORS**: Flask-CORS 4.0.0
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)

## 📦 Instalasi

### Prasyarat
- Python 3.8 atau lebih tinggi
- pip (Python package manager)

### Langkah-langkah Instalasi

1. **Clone repository**
   ```bash
   git clone <repository-url>
   cd endtoend-flask
   ```

2. **Buat virtual environment**
   ```bash
   python -m venv .flaskvenv
   ```

3. **Aktifkan virtual environment**
   
   **Windows:**
   ```bash
   .flaskvenv\Scripts\activate
   ```
   
   **Linux/Mac:**
   ```bash
   source .flaskvenv/bin/activate
   ```

4. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

## 🚀 Cara Menjalankan

1. **Jalankan aplikasi Flask**
   ```bash
   python app.py
   ```

2. **Akses aplikasi**
   Buka browser dan kunjungi:
   - **Home Page**: http://127.0.0.1:5000/
   - **Predict Page**: http://127.0.0.1:5000/predict-page
   - **Cluster Page**: http://127.0.0.1:5000/cluster-page

## 📁 Struktur Proyek

```
ai-powered-webapp/
│
├── app.py                      # Main Flask application
├── requirements.txt            # Python dependencies
│
├── models/                     # Pre-trained ML models
│   ├── regression_model.pkl    # Random Forest model untuk prediksi
│   ├── cluster_model.pkl       # KMeans model untuk clustering
│   └── scaler_cluster.pkl      # StandardScaler untuk clustering
│
├── routes/                     # API route handlers
│   ├── predict.py              # Endpoint untuk prediksi harga
│   └── clustering.py           # Endpoint untuk clustering
│
├── templates/                  # HTML templates
│   ├── index.html              # Landing page
│   ├── predict.html            # Halaman prediksi
│   └── cluster.html            # Halaman clustering
│
└── static/                     # Static files
    ├── css/
    │   └── style.css           # Stylesheet
    ├── js/
    │   ├── predict.js          # JavaScript untuk prediksi
    │   └── cluster.js          # JavaScript untuk clustering
    └── img/
        └── cluster_visualization.png  # Visualisasi cluster
```

## 🔌 API Endpoints

### 1. Prediksi Harga Rumah

**Endpoint**: `POST /api/predict/`

**Request Body**:
```json
{
  "MedInc": 6.8,
  "HouseAge": 27,
  "AveRooms": 9.3333,
  "AveBedrms": 0.97188,
  "Population": 2401.0,
  "AveOccup": 1.4,
  "Latitude": 34,
  "Longitude": -100
}
```

**Response**:
```json
{
  "success": true,
  "data": "2.450"
}
```

**Penjelasan Fitur**:
- `MedInc`: Median income dalam blok (dalam $10,000)
- `HouseAge`: Median umur rumah dalam blok
- `AveRooms`: Rata-rata jumlah kamar per rumah tangga
- `AveBedrms`: Rata-rata jumlah kamar tidur per rumah tangga
- `Population`: Populasi blok
- `AveOccup`: Rata-rata penghuni per rumah tangga
- `Latitude`: Koordinat latitude
- `Longitude`: Koordinat longitude

### 2. Segmentasi Pelanggan

**Endpoint**: `POST /api/cluster/`

**Request Body**:
```json
{
  "Age": 25,
  "AnnualIncome": 50000,
  "SpendingScore": 75
}
```

**Response**:
```json
{
  "success": true,
  "data": 2
}
```

**Penjelasan Fitur**:
- `Age`: Usia pelanggan
- `AnnualIncome`: Pendapatan tahunan (dalam USD)
- `SpendingScore`: Skor belanja (1-100)

**Interpretasi Cluster**:
- **Cluster 0**: Pelanggan dengan pendapatan rendah dan skor belanja rendah
- **Cluster 1**: Pelanggan dengan pendapatan tinggi dan skor belanja tinggi
- **Cluster 2**: Pelanggan dengan pendapatan rendah dan skor belanja tinggi
- **Cluster 3**: Pelanggan dengan pendapatan tinggi dan skor belanja rendah

## 💡 Contoh Penggunaan

### Menggunakan cURL

**Prediksi Harga**:
```bash
curl -X POST http://127.0.0.1:5000/api/predict/ \
  -H "Content-Type: application/json" \
  -d '{
    "MedInc": 6.8,
    "HouseAge": 27,
    "AveRooms": 9.3333,
    "AveBedrms": 0.97188,
    "Population": 2401.0,
    "AveOccup": 1.4,
    "Latitude": 34,
    "Longitude": -100
  }'
```

**Clustering**:
```bash
curl -X POST http://127.0.0.1:5000/api/cluster/ \
  -H "Content-Type: application/json" \
  -d '{
    "Age": 25,
    "AnnualIncome": 50000,
    "SpendingScore": 75
  }'
```

### Menggunakan JavaScript (Fetch API)

**Prediksi Harga**:
```javascript
fetch('http://127.0.0.1:5000/api/predict/', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    MedInc: 6.8,
    HouseAge: 27,
    AveRooms: 9.3333,
    AveBedrms: 0.97188,
    Population: 2401.0,
    AveOccup: 1.4,
    Latitude: 34,
    Longitude: -100
  })
})
.then(response => response.json())
.then(data => console.log(data));
```

## 🧪 Testing

Untuk testing manual, gunakan interface web yang tersedia atau tools seperti:
- **Postman**: Untuk testing API endpoints
- **cURL**: Untuk testing via command line
- **Browser DevTools**: Untuk debugging frontend

## 🔧 Troubleshooting

### Error: Model file tidak ditemukan
- Pastikan folder `models/` berisi file `.pkl` yang diperlukan
- Jalankan script training terlebih dahulu untuk generate model

### Error: Port 5000 sudah digunakan
- Ubah port di `app.py` pada baris terakhir
- Atau hentikan aplikasi lain yang menggunakan port 5000

### Error: ModuleNotFoundError
- Pastikan virtual environment sudah diaktifkan
- Install ulang dependencies: `pip install -r requirements.txt`

## 📱 Integrasi Aplikasi Mobile
Aplikasi web ini terintegrasi penuh dengan aplikasi mobile client berbasis Flutter (`endtoend_ml_mobile`). Anda dapat menghubungkan aplikasi mobile dengan server Flask ini:
- Untuk emulator Android: arahkan Base URL API ke `http://10.0.2.2:5000`.
- Untuk peramban (web) atau perangkat fisik di jaringan lokal yang sama: gunakan alamat IP host lokal komputer Anda (misal `http://192.168.1.10:5000`).

**Happy Coding! 🎉**


