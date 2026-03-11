# Quick Reference Card

**HSE Core System** - Panduan Cepat untuk Developers & Users

---

## 🚀 Startup Commands

```bash
# Long version
git clone <repo-url>
cd SISTEM-MANAGEMENT-HSE
npm install
npm start
# http://localhost:8000

# Quick version (one-liner)
npm start
```

---

## 📚 Documentation Map

| Need | File |
|------|------|
| Get started | [README.md](./README.md) |
| Full setup | [SETUP.md](./SETUP.md) |
| Setup checklist | [INSTALLATION_CHECKLIST.md](./INSTALLATION_CHECKLIST.md) |
| API reference | [docs/API.md](./docs/API.md) |
| Database schema | [docs/FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md) |
| How to contribute | [CONTRIBUTING.md](./CONTRIBUTING.md) |
| What's new | [CHANGELOG.md](./CHANGELOG.md) |
| File guide | [FILE_STRUCTURE.md](./FILE_STRUCTURE.md) |
| This reference | [QUICK_REFERENCE.md](./QUICK_REFERENCE.md) |

---

## 🔥 Firebase Quick Setup

1. Create project: https://console.firebase.google.com
2. Create Firestore database (asia-southeast1, production mode)
3. Enable Anonymous authentication
4. Copy config
5. Paste to index.html line ~87
6. Done! ✓

---

## 🎯 Available Tabs/Pages

| Tab | Feature | Key Action |
|-----|---------|-----------|
| Dashboard | Statistics | View real-time stats |
| Ijin Libur / Cuti | Leave management | Tambah → Approve/Reject |
| Rekrutmen Driver | Hiring pipeline | Track status Applied→Accepted |
| Driver & Kendaraan | Fleet database | Manage SIM/STNK validity |
| Safety Patrol | HSE inspection | Create findings |
| Laporan Insiden | Incident tracking | Report & investigate |
| Inspeksi APAR | Fire safety | Check equipment status |
| Rekam Medis UKS | Medical records | Record vital signs |
| Transaksi Barang | Inventory in/out | Track stock movement |
| Stok P3K | Medical supply | Monitor stock levels |
| Stok APD | Safety equipment | Monitor stock levels |
| Stok Umum | General supplies | Monitor stock levels |
| Retur & Klaim | Customer returns | Track damage/loss |

---

## 🔧 Configuration Files

| File | Purpose | Edit When |
|------|---------|-----------|
| `.env.local` | Secrets | Setup time |
| `index.html` | App code | Development |
| `firebase.json` | Firebase config | Deployment |
| `firestore.rules` | Security | Security review |
| `nginx.conf` | Server config | Production setup |

---

## 📞 Global Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| F12 | Open DevTools (debug) |
| Ctrl+Shift+J | Console (errors) |
| Ctrl+Shift+M | Mobile view |
| Ctrl+A | Select all |
| Ctrl+C | Copy |
| Ctrl+V | Paste |

---

## 🌐 Deployment One-Liners

```bash
# Firebase (recommended)
firebase deploy --only hosting

# Vercel
vercel --prod

# Docker
docker-compose up -d

# Local server
npm start
```

---

## 🐛 Debug Tips

```javascript
// In browser console (F12)
window.database          // View all data
window.activeTab         // Current page
window.switchTab('uks')  // Change page
localStorage             // Check cache
// Network tab: Check Firebase calls
```

---

## 📊 System Architecture

```
Browser → Firebase Auth → Firestore Database
         ↓
       Real-time listener
         ↓
      window.database (in-memory)
         ↓
      window.render() (UI update)
```

---

## 🚀 Deployment Checklist

- [ ] Update `index.html` Firebase config
- [ ] Test locally: `npm start`
- [ ] Check console: No errors
- [ ] Test forms: Create/read/update
- [ ] Test export: Data to Sheets
- [ ] Choose deployment method
- [ ] Deploy single command
- [ ] Test live URL
- [ ] Share with team

---

## 🔐 Security Essentials

- ✅ Use `.env.local` untuk secrets (NOT committed)
- ✅ Setup proper Firestore rules
- ✅ Use HTTPS untuk production
- ✅ Test authentication & authorization
- ✅ Never expose API keys
- ✅ Monitor Firestore usage

---

## 📱 Mobile Testing

```bash
# Use Chrome DevTools
F12 → Ctrl+Shift+M → Test responsive

# Or physical device
# Localhost: http://your-ip:8000
# Production: Any HTTPS URL
```

---

## 🎓 Learning Path

1. **Understand Overall**: Read [README.md](./README.md) (5 min)
2. **Setup**: Follow [SETUP.md](./SETUP.md) (30 min)
3. **Learn API**: Read [docs/API.md](./docs/API.md) (30 min)
4. **Understand Data**: Read [docs/FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md) (20 min)
5. **Start Coding**: Edit [index.html](./index.html) FORMS section

---

## 💡 Common Customizations

### Change Color Theme
```html
<!-- index.html -->
<!-- Search for colors like #0f172a, #2563eb -->
<!-- Update CSS variables -->
```

### Add New Form/Tab
```javascript
// In FORMS object
'new-tab': {
  title: 'Display Name',
  col: 'collection_name',
  fields: [...]
}

// Add button to sidebar nav
// Update titles in switchTab
```

### Modify Firestore Structure
```javascript
// In setupListeners()
// Update collection names
// Update data structure
// Update FORMS fields
```

---

## 🆘 Common Issues & Fixes

| Issue | Fix |
|-------|-----|
| "Gagal menghubungkan" | Check Firebase config, internet |
| Data tidak muncul | Check Firestore rules, auth |
| Form not responding | Check console errors |
| Export not working | Check SCRIPT_URL set |
| PWA not installing | Use HTTPS, clear cache |
| Slow performance | Check Firestore indexes, cache |

---

## 📞 Quick Links

- Firebase Console: https://console.firebase.google.com
- GitHub Issues: [Issues](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/issues)
- Fire base Docs: https://firebase.google.com/docs
- PWA Docs: https://web.dev/progressive-web-apps/
- Tailwind: https://tailwindcss.com/docs

---

## 📈 Next Steps

1. **Local Setup**: `npm start` → Test at localhost
2. **Firebase Setup**: Create project → Configure rules
3. **Feature Dev**: Add custom forms → Update DB
4. **Deploy**: Choose method → Deploy live
5. **Monitor**: Check logs → Optimize → Scale

---

## 📝 Important File Locations

```
Main app:        index.html (1000+ lines)
Service Worker:  sw.js (150 lines)
Security:        firestore.rules
API Reference:   docs/API.md
Database Schema: docs/FIRESTORE_SCHEMA.md
Google Export:   scripts/export-to-sheets.gs
```

---

## ✨ Pro Tips

1. Use Chrome DevTools → Application → Service Workers to debug PWA
2. Use Firebase console to verify data sync
3. Use network tab to debug API calls
4. Use console to test functions live
5. Keep `.env` secrets safe - never commit
6. Test on mobile early and often
7. Monitor Firestore usage & costs
8. Backup Firestore regularly

---

## 🎯 Success Metrics

- ✓ App loads in < 3s
- ✓ Forms work on all devices
- ✓ Data syncs in real-time
- ✓ Export to Sheets works
- ✓ Can install on mobile
- ✓ Team productive
- ✓ No security vulnerabilities

---

**v1.0.0** | March 2026 | Created for HSE Excellence

*For detailed info, check full documentation*
