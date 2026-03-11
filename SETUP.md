# 🛡️ HSE Excellence System - Panduan Setup & Deployment

> **Sistem Manajemen Terintegrasi untuk Health, Safety & Environment (HSE), SDM, dan Logistik**  
> PT Lancar Central Logistics

---

## 📋 Daftar Isi
1. [Persyaratan Sistem](#persyaratan-sistem)
2. [Quick Start](#quick-start)
3. [Setup Firebase](#setup-firebase)
4. [Fitur Utama](#fitur-utama)
5. [Deployment](#deployment)
6. [Troubleshooting](#troubleshooting)

---

## 💻 Persyaratan Sistem

### Minimum Requirements
- **Browser Modern**: Chrome 90+, Firefox 88+, Safari 14+, Edge 90+
- **Internet Connection**: Koneksi stabil ke Firebase
- **Node.js** (opsional, hanya untuk development server): v14.0.0+

### Untuk Production
- Static Web Server (Apache, Nginx, IIS)
- SSL/TLS Certificate (strongly recommended)
- Cloud Storage (Firebase, AWS S3, atau Google Cloud Storage)

---

## 🚀 Quick Start

### 1️⃣ Persiapan Lokal

```bash
# Clone repository
git clone https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE.git
cd SISTEM-MANAGEMENT-HSE

# (Opsional) Install dependencies untuk development server
npm install

# Jalankan aplikasi
npm start
# Atau akses: http://localhost:8000
```

### 2️⃣ Setup Firebase (PENTING ⚠️)

**Aplikasi ini membutuhkan Firebase untuk berfungsi!**

#### Langkah Setup:

1. **Buat Firebase Project**
   - Kunjungi [Firebase Console](https://console.firebase.google.com/)
   - Click "Add Project"
   - Isi nama project (contoh: `hse-sistem`)
   - Aktifkan Google Analytics (opsional)

2. **Setup Firestore Database**
   - Di Firebase Console → Firestore Database
   - Click "Create Database"
   - Mode: **Production**
   - Lokasi: **asia-southeast1** (Indonesia)
   - Buka file [config.js](./config/firebase-config.js) dan update:

```javascript
const firebaseConfig = {
    apiKey: "YOUR_API_KEY",
    authDomain: "your-project.firebaseapp.com",
    databaseURL: "https://your-project-default-rtdb.firebaseio.com",
    projectId: "your-project-id",
    storageBucket: "your-project.appspot.com",
    messagingSenderId: "YOUR_SENDER_ID",
    appId: "YOUR_APP_ID",
    measurementId: "G-XXXXXXXXXX"
};
```

3. **Setup Firestore Rules** (Security)
   - Di Firestore Database → Rules
   - Replace dengan rules yang aman:

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow read/write untuk authenticated users dalam app ID mereka
    match /artifacts/{appId}/public/data/{collection}/{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

4. **Enable Authentication**
   - Di Firebase Console → Authentication
   - Enable "Anonymous" sign-in method
   - (Opsional) Enable "Custom Token" untuk production

5. **Dapatkan Firebase Config**
   - Klik ⚙️ (Settings) → Project Settings
   - Copy firebase config
   - Update di file [index.html](./index.html) baris ~87

### 3️⃣ Konfigurasi Google Apps Script (Opsional - untuk Export Excel)

Jika ingin fitur export ke Google Sheets:

1. Buat file Google Apps Script baru
2. Copy script dari [scripts/export-to-sheets.gs](./scripts/export-to-sheets.gs)
3. Deploy sebagai web app
4. Copy URL deployment
5. Update `SCRIPT_URL` di [index.html](./index.html) baris ~88

---

## ✨ Fitur Utama

### 🎯 Dashboard
- Widget statistik real-time
- Monitor Safety Patrol, Insiden, Driver Aktif, Pasien UKS
- Koneksi status Firebase

### 👥 SDM & Personalia
- **Ijin Libur / Cuti**: Tracking absensi dengan status (Pending/Approved/Rejected)
  - Dukungan multiple tipe ijin (Cuti Tahunan, Sakit, Ijin Khusus, Pulang Cepat)
  
- **Rekrutmen Driver**: Pipeline lengkap
  - Status: Applied → Interview → Test Drive → Medical → Accepted/Rejected
  - Track nomor SIM, pengalaman, referensi

### 🚗 Operasional
- **Database Driver**: Master data driver dengan validitas SIM
- **Database Kendaraan**: Tracking STNK, Pajak, KIR
- **Safety Patrol**: Inspeksi HSE periodik (Open/In Progress/Closed)
- **Laporan Insiden**: Near-miss & accident tracking (Pending/Investigating/Resolved)
- **Inspeksi APAR**: Fire safety equipment audit (Good/Expired/Pressure Low)
- **Rekam Medis UKS**: Health records karyawan dengan vital signs

### 📦 Inventory Logistik
- **Keluar Masuk Barang**: Real-time transaction tracking
- **Stok P3K**: Medical supplies inventory dengan alert low stock
- **Stok APD**: Safety equipment inventory
- **Stok Umum**: General supplies management
- **Retur & Klaim Customer**: Track damage/loss dengan status

### 🔄 Export Data
- Export ke Google Sheets (one-click)
- Format data siap untuk analysis
- Timestamp otomatis

---

## 📱 PWA (Progressive Web App)

Aplikasi ini adalah PWA-ready:
- **Installable**: Bisa di-install di home screen
- **Offline**: Caching tersedia (with service worker setup)
- **Fast**: Optimized untuk mobile

### Install di Mobile:
1. iOS: Safari → Share → Add to Home Screen
2. Android: Chrome → Menu (⋮) → Install App

---

## 🌐 Deployment Options

### A. Firebase Hosting (RECOMMENDED ⭐)
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Init project
firebase init --name hsesistem

# Deploy
firebase deploy --only hosting
```

### B. Vercel / Netlify
```bash
# Vercel
vercel --prod

# Netlify
netlify deploy --prod --dir .
```

### C. Traditional Web Server (Apache/Nginx)
```bash
# Copy file ke document root
cp -r . /var/www/html/hsesistem/

# Apache: tambahkan .htaccess untuk PWA routing
# Nginx: setup rewrite rule untuk SPA
```

### D. Docker Deployment
```dockerfile
FROM nginx:alpine
COPY . /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

---

## 🔧 Konfigurasi Lanjutan

### Environment Variables
Buat file `.env.local` (tidak di-commit):
```
VITE_FIREBASE_API_KEY=xxx
VITE_FIREBASE_PROJECT_ID=xxx
VITE_GOOGLE_APPS_SCRIPT_URL=xxx
```

### Customization
- **Warna tema**: Edit `:root` CSS di [index.html](./index.html)
- **Logo**: Update di sidebar dan manifest
- **Menu items**: Modify `FORMS` object di script section

---

## 🆘 Troubleshooting

### Q: "Gagal menghubungkan ke server"
**A:** 
- Cek Firebase config di index.html
- Verifikasi Firestore rules memper​bolehkan akses
- Pastikan browser tidak block third-party requests

### Q: Data tidak tersimpan
**A:**
- Cek koneksi internet
- Verify Firestore database created
- Check browser console untuk error messages (F12 → Console)

### Q: PWA tidak bisa di-install
**A:**
- Gunakan HTTPS (tidak berfungsi di HTTP)
- Deploy ke hosting yang support PWA manifest
- Clear browser cache

### Q: Export to Sheets tidak bekerja
**A:**
- SCRIPT_URL belum dikonfigurasi
- Google Apps Script URL tidak valid
- Check CORS settings di Google Script

---

## 📚 Resource Links

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firestore Guide](https://firebase.google.com/docs/firestore)
- [PWA Manifest](https://web.dev/add-manifest/)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Lucide Icons](https://lucide.dev/)

---

## 📝 License

MIT License - See [LICENSE](./LICENSE) file

---

## 👥 Support & Contribution

- **Issues**: Report bugs di GitHub Issues
- **Feature Request**: Diskusi di GitHub Discussions
- **Contribution**: Fork → Develop → Pull Request

---

**Last Updated**: March 2026  
**Version**: 1.0.0  
**Maintainer**: PT Lancar Central Logistics
