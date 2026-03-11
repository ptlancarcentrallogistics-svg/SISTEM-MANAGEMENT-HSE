# ✅ HSE Core System - Installation Checklist

Gunakan checklist ini untuk memastikan setup yang benar.

---

## 🚀 Pre-Installation Checklist

- [ ] Git installed (`git --version`)
- [ ] Node.js v14+ installed (`node -v`)
- [ ] npm installed (`npm -v`)
- [ ] Text editor ready (VSCode, Sublime, etc)
- [ ] Firebase account created (https://firebase.google.com)
- [ ] Internet connection stable

---

## 📥 Step 1: Clone & Install

- [ ] Repository cloned
  ```bash
  git clone https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE.git
  cd SISTEM-MANAGEMENT-HSE
  ```

- [ ] Dependencies installed
  ```bash
  npm install
  # atau
  ./setup.sh    # Linux/macOS
  # setup.bat   # Windows
  ```

- [ ] .env.local created
  ```bash
  cp .env.example .env.local
  ```

---

## 🔥 Step 2: Firebase Setup

### Create Firebase Project
- [ ] Login ke [Firebase Console](https://console.firebase.google.com/)
- [ ] Click "Add Project"
- [ ] Enter project name (e.g., "hse-sistem")
- [ ] Enable Google Analytics (optional)
- [ ] Click "Create project"

### Setup Firestore Database
- [ ] Go to "Firestore Database"
- [ ] Click "Create Database"
- [ ] Production mode selected
- [ ] Region: asia-southeast1 (Indonesia)
- [ ] Click "Create"

### Enable Authentication
- [ ] Go to "Authentication"
- [ ] Click "Get Started"
- [ ] Enable "Anonymous" sign-in method
- [ ] Save

### Get Firebase Config
- [ ] Click ⚙️ (Settings) → Project Settings
- [ ] Copy firebaseConfig code
- [ ] Open `index.html`
- [ ] Find line ~87 (firebaseConfig = {...})
- [ ] Replace dengan config Anda
- [ ] Save file

---

## 🧪 Step 3: Local Testing

- [ ] Development server started
  ```bash
  npm start
  ```

- [ ] Browser dapat diakses
  ```
  http://localhost:8000
  ```

- [ ] Loading screen appears
  ```
  ✓ Sistem Sedang Memuat (loading spinner)
  ```

- [ ] App loads successfully
  ```
  ✓ Database status shows "Live Cloud" ✅
  ```

- [ ] Dashboard visible dengan:
  - [ ] Sidebar navigation
  - [ ] Header dengan live time
  - [ ] 4 stat cards
  - [ ] Real-time connection status

- [ ] Console tanpa errors (F12 → Console)

---

## 📝 Step 4: Test Functionality

### Test Create Data
- [ ] Go to "Recruitment" tab
- [ ] Click "Tambah Data"
- [ ] Fill form:
  - Tanggal Daftar: [date today]
  - Nama Calon Driver: "Test Driver"
  - No. WhatsApp: "081234567890"
  - Other fields: fill dengan data test
- [ ] Click "Simpan Perubahan"
- [ ] Verify toast notification appears
- [ ] Data should appear di table

### Test Read/Real-time Sync
- [ ] Data tampil di table langsung
- [ ] Refresh page
- [ ] Data masih ada (verify Firebase sync works)

### Test Update Data
- [ ] Click edit icon (pencil) pada data
- [ ] Change satu field
- [ ] Save
- [ ] Verify update successful

### Test Real-time Features
- [ ] Open browser windows (sama page)
- [ ] Add data di window 1
- [ ] Verify muncul otomatis di window 2
- [ ] Close console (optional)

---

## 🔐 Step 5: Security Verification

### Firestore Rules Check
- [ ] Go ke [Firebase Console](https://console.firebase.google.com/)
- [ ] Firestore Database → Rules
- [ ] Verify rules allows read/write
- [ ] Check rules contain:
  ```
  match /artifacts/{appId}/public/data/{collection}/{document=**}
  ```

### Authentication Check
- [ ] Open DevTools (F12)
- [ ] Go to Firebase Console
- [ ] Authentication → Users
- [ ] Verify anonymous user appears
- [ ] User should have auth token

### Connection Status
- [ ] Check header right side
- [ ] Database status indicator should show:
  - [ ]🟢 Green dot = Connected
  - [ ] Text "Live Cloud"

---

## 📦 Step 6: Export Feature (Optional)

### Setup Google Apps Script
- [ ] Create Google Apps Script
  ```
  https://script.google.com → New project
  ```

- [ ] Copy code dari `scripts/export-to-sheets.gs`
- [ ] Update SPREADSHEET_MASTER_ID
- [ ] Deploy sebagai web app
- [ ] Copy deployment URL

### Test Export
- [ ] Update SCRIPT_URL di index.html
- [ ] Add test data
- [ ] Go to any list page
- [ ] Click "Ekspor" button
- [ ] Verify Google Sheet updated

---

## 🌐 Step 7: PWA Setup (Optional)

### Service Worker
- [ ] In browser, go to DevTools
- [ ] Application tab → Service Workers
- [ ] Check if registered
- [ ] Status should be "activated and running"

### Install Prompt
- [ ] Reload page
- [ ] Check bottom-right corner
- [ ] "Pasang Aplikasi?" banner should appear

### Test Installation
**Android (Chrome)**:
- [ ] Tap menu (⋮) → Install app
- [ ] Verify app installed
- [ ] Can open dari home screen

**iOS (Safari)**:
- [ ] Share icon → Add to Home Screen
- [ ] Verify app installed
- [ ] Can open dari home screen

---

## 🚀 Step 8: Deployment Options

### Option A: Firebase Hosting
- [ ] Login dengan Firebase CLI
  ```bash
  firebase login
  ```

- [ ] Deploy
  ```bash
  firebase deploy --only hosting
  ```

- [ ] Verify live
  ```
  https://YOUR-PROJECT.web.app
  ```

### Option B: Docker
- [ ] Docker installed (`docker --version`)
- [ ] Build image
  ```bash
  docker build -t hse-core:latest .
  ```

- [ ] Run container
  ```bash
  docker-compose up -d
  ```

- [ ] Access
  ```
  http://localhost:8080
  ```

### Option C: Vercel
- [ ] Login ke [Vercel](https://vercel.com)
- [ ] Import repository
- [ ] Deploy
- [ ] Verify live

---

## 📊 Step 9: Data & Backup

### Backup Firestore
- [ ] Firebase Console → Firestore Database
- [ ] Menu (⋮) → Export collection
- [ ] Download backup file
- [ ] Store safely

### Test Data Restore
- [ ] Delete test data (optional)
- [ ] Import backup
- [ ] Verify data restored

---

## ✨ Step 10: Final Verification

### Complete Feature Tour
- [ ] Dashboard statistics
- [ ] Leave Request flow
- [ ] Driver Recruitment pipeline
- [ ] Fleet management
- [ ] Safety Patrol
- [ ] Incident report
- [ ] APAR inspection
- [ ] UKS records
- [ ] Inventory transactions
- [ ] Stock levels
- [ ] Customer returns
- [ ] Export functionality

### Performance Check
- [ ] App loads dalam < 3 detik
- [ ] No console errors (F12)
- [ ] Network tab shows:
  - [ ] index.html loaded ✓
  - [ ] Firebase SDK loaded ✓
  - [ ] CSS/JS loaded ✓

### Mobile Responsiveness
- [ ] DevTools mobile view (F12 → Ctrl+Shift+M)
- [ ] Sidebar responsive
- [ ] Forms work on mobile
- [ ] Touch interactions work

---

## 📋 Post-Installation

### Documentation
- [ ] Read [README.md](./README.md)
- [ ] Read [SETUP.md](./SETUP.md)
- [ ] Bookmark [API.md](./docs/API.md)
- [ ] Bookmark [FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md)

### Team Onboarding
- [ ] Share repo link dengan team
- [ ] Share setup guide
- [ ] Demo aplikasi
- [ ] Answer questions

### Configuration
- [ ] Update company name/branding
- [ ] Configure user roles (jika needed)
- [ ] Setup permissions
- [ ] Configure Google Sheets export

### Monitoring
- [ ] Setup Firebase error reporting
- [ ] Monitor Firestore usage
- [ ] Check backup schedules
- [ ] Monitor auth logs

---

## 🆘 Troubleshooting

### App tidak load
```
✓ Check internet connection
✓ Check Firebase config di index.html
✓ Check browser console (F12)
✓ Check Firebase project created
✓ Check Firestore database created
```

### Data tidak tersimpan
```
✓ Check Firestore rules allow write
✓ Check authentication working
✓ Check database connection status
✓ Check browser console errors
```

### Export not working
```
✓ Check SCRIPT_URL configured
✓ Check Google Apps Script deployed
✓ Check CORS settings
✓ Check data exists before export
```

### PWA not installing
```
✓ Must use HTTPS (not localhost HTTP)
✓ Service worker must be registered
✓ manifest.json must be valid
✓ Clear browser cache
```

---

## ✅ Completion Checklist

Mark as complete when all tests passed:

- [ ] Local development working
- [ ] Firebase connected & syncing
- [ ] All CRUD operations working
- [ ] Real-time updates working
- [ ] Forms validating
- [ ] Export functioning
- [ ] PWA installable (production)
- [ ] Mobile responsive
- [ ] No console errors
- [ ] Documentation reviewed
- [ ] Team can access
- [ ] Backups configured
- [ ] Monitoring setup

---

## 📞 Support

If encountering issues:

1. **Check Documentation**
   - SETUP.md → Troubleshooting section
   - API.md → For coding issues
   - FIRESTORE_SCHEMA.md → For database issues

2. **Check Firebase Console**
   - Verify project created
   - Check Firestore rules
   - Monitor authentication
   - Check usage quotas

3. **Open Issue**
   - GitHub Issues tab
   - Describe problem clearly
   - Include console errors
   - Include steps to reproduce

4. **Contact Support**
   - Email: dev@ptlancar.com
   - Instagram: @ptlancar
   - Discussions: GitHub

---

## 🎉 Congratulations!

Jika semua checkpoint di-mark completed, sistem Anda fully setup dan ready untuk production!

**Next Steps:**
- Train team on usage
- Setup monitoring
- Plan regular backups
- Plan updates & maintenance

**Happy HSE Management! 🛡️**

---

**Last Updated**: March 2026
