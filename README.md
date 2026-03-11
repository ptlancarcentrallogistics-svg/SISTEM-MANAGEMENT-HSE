# 🛡️ HSE Excellence System - Manajemen HSE & Logistik

Aplikasi manajemen terintegrasi untuk **Health, Safety & Environment (HSE)**, **SDM**, dan **Logistik** pada PT Lancar Central Logistics.

**Modern Single Page Application** dengan Firebase Realtime Database, PWA Support, dan Mobile-Responsive Design.

![JavaScript](https://img.shields.io/badge/JavaScript-Modern%20ES6+-F7DF1E?logo=javascript)
![Firebase](https://img.shields.io/badge/Firebase-Realtime%20DB-FFCA28?logo=firebase)
![Tailwind](https://img.shields.io/badge/Tailwind%20CSS-3.0+-06B6D4?logo=tailwindcss)
![PWA](https://img.shields.io/badge/PWA-Ready-5A67D8?logo=pwa)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen)

---

## ✨ Fitur Utama

### 🎯 Dashboard
- Real-time statistics widgets
- Monitor Safety Patrol, Insiden, Driver Aktif, UKS Patients
- Live clock dan database connection status
- Responsive design untuk semua devices

### 👥 SDM & Personalia
- ✅ **Manajemen Cuti/Ijin** - Tracking absensi dinamis
  - Support: Cuti Tahunan, Sakit, Ijin Khusus, Pulang Cepat
  - Status: Pending, Approved, Rejected
  
- ✅ **Rekrutmen Driver** - Complete recruitment pipeline
  - Status: Applied → Interview → Test Drive → Medical → Accepted/Rejected
  - Track SIM type, pengalaman, referensi

### 🚗 Operasional  
- ✅ **Database Driver** - Master data SIM dengan masa berlaku tracking
- ✅ **Database Kendaraan** - Tracking STNK, Pajak, KIR
- ✅ **Safety Patrol** - Inspeksi HSE periodik (Open/In Progress/Closed)
- ✅ **Laporan Insiden** - Near-miss & accident tracking (Pending/Investigating/Resolved)
- ✅ **Inspeksi APAR** - Fire safety equipment audit (Good/Expired/Pressure Low)
- ✅ **Rekam Medis UKS** - Health records dengan vital signs (Suhu, BP, SPO2)

### 📦 Inventory Logistik
- ✅ **Keluar Masuk Barang** - Real-time transaction tracking
- ✅ **Stok P3K** - Medical supplies inventory dengan alert low stock
- ✅ **Stok APD** - Safety equipment inventory
- ✅ **Stok Umum** - General supplies management
- ✅ Auto-calculated stock levels

### 🔄 Logistik Customer
- ✅ **Retur & Klaim** - Damage/loss tracking
- ✅ Status: Damage, Loss, Return, Klaim

### 🔧 Advanced Features
- ✅ Export to Google Sheets (one-click)
- ✅ Real-time Firebase synchronization
- ✅ PWA installable (iOS/Android)
- ✅ Offline partial support
- ✅ Toast notifications & modals
- ✅ Responsive mobile design
- ✅ Security Firestore rules

---

## 🚀 Quick Start (5 menit)

### ⚙️ Requirements
- **Browser Modern**: Chrome 90+, Firefox 88+, Safari 14+
- **Internet Connection**: Untuk Firebase sync
- **Node.js** (optional, hanya untuk dev server): v14+

### 1️⃣ Clone & Setup
```bash
# Clone repository
git clone https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE.git
cd SISTEM-MANAGEMENT-HSE

# Install dependencies (optional)
npm install

# Run development server
npm start
# Buka: http://localhost:8000
```

### 2️⃣ Setup Firebase (CRITICAL ⚠️)
Aplikasi ini **MEMBUTUHKAN Firebase** untuk berfungsi!

**Langkah-langkah:**
1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Buat project baru
3. Setup Firestore Database
4. Enable Anonymous Authentication
5. Copy Firebase config
6. Update di `index.html` (line ~87)

📖 **Detailed Setup**: Lihat [SETUP.md](./SETUP.md)

### 3️⃣ Access Application
```
http://localhost:8000
```

---

## 📁 Struktur Project

```
SISTEM-MANAGEMENT-HSE/
├── index.html              # Main application (SPA)
├── sw.js                   # Service Worker (PWA)
├── package.json            # Dependencies
├── firebase.json           # Firebase config
├── vercel.json             # Vercel config
├── docker-compose.yml      # Docker setup
├── Dockerfile              # Docker image
├── nginx.conf              # Nginx config
├── .env.example            # Environment template
├── .gitignore              # Git ignore rules
│
├── docs/
│   ├── API.md              # API documentation
│   ├── FIRESTORE_SCHEMA.md # Database schema
│
├── scripts/
│   └── export-to-sheets.gs # Google Apps Script
│
└── [Documentation]
    ├── SETUP.md            # Setup guide (DETAIL)
    ├── CONTRIBUTING.md     # Contribution guide
    ├── CHANGELOG.md        # Version history
    ├── LICENSE             # MIT License
    └── README.md           # This file
```

---

## 🛠️ Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Frontend** | HTML5, CSS3, JavaScript ES6+ | Core application |
| **Styling** | Tailwind CSS 3.x | Utility-first CSS |
| **Icons** | Lucide Icons | Modern icon library |
| **Backend** | Firebase Firestore | Real-time database |
| **Auth** | Firebase Authentication | User authentication |
| **Hosting** | Firebase/Vercel/Netlify | Cloud hosting |
| **PWA** | Service Worker | Offline support |
| **Server** | Nginx | Production web server |
| **Container** | Docker | Containerization |

---

## 📱 PWA Features

Aplikasi ini adalah **Progressive Web App** dengan:
- ✅ Installable di home screen
- ✅ Offline support (read-only mode)
- ✅ Push notifications ready
- ✅ Optimized untuk mobile
- ✅ Fast loading & caching

**Install:**
- iOS: Safari → Share → Add to Home Screen
- Android: Chrome → Menu → Install App

---

## 🌐 Deployment Options

### Option 1️⃣: Firebase Hosting ⭐ (RECOMMENDED)
```bash
# Fastest & easiest setup
npm install -g firebase-tools
firebase login
firebase deploy --only hosting
# Live at: https://your-project.web.app
```

### Option 2️⃣: Docker + Nginx
```bash
# Build & run
docker-compose up -d

# Access: http://localhost:8080
```

### Option 3️⃣: Vercel / Netlify
```bash
# Vercel
vercel --prod

# Netlify
netlify deploy --prod --dir .
```

### Option 4️⃣: Traditional Server (Apache/Nginx)
```bash
# Copy files to web root
cp -r . /var/www/html/hsesistem/

# Configure SPA routing
# .htaccess for Apache or nginx rewrite rules
```

📖 **Detailed Deployment**: Lihat [SETUP.md](./SETUP.md#-deployment-options)

---

## 💡 Screenshots

### Dashboard
![Dashboard](https://via.placeholder.com/600x400?text=Dashboard)
- Real-time statistics
- Quick access buttons
- Connection status

### Forms & Data Entry
![Forms](https://via.placeholder.com/600x400?text=Forms)
- Clean modal forms
- Validation built-in
- Quick save

### Inventory Management
![Inventory](https://via.placeholder.com/600x400?text=Inventory)
- Real-time stock levels
- Low stock alerts
- Export to Sheets

---

## 📚 Documentation

| Document | Purpose |
|----------|---------|
| [SETUP.md](./SETUP.md) | Complete setup & deployment guide |
| [docs/API.md](./docs/API.md) | JavaScript API reference |
| [docs/FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md) | Database schema reference |
| [CONTRIBUTING.md](./CONTRIBUTING.md) | How to contribute |
| [CHANGELOG.md](./CHANGELOG.md) | Version history |
| [LICENSE](./LICENSE) | MIT License |

---

## 🔐 Security

### ✅ Built-in Security
- Firestore Rules - Row-level security
- Authentication - Anonymous + Custom token support
- HTTPS Ready - For production deployment
- CORS - Properly configured
- Input Validation - Client & server-side

### ⚠️ Setup Checklist
- [ ] Configure Firebase security rules
- [ ] Set up custom authentication (production)
- [ ] Enable HTTPS on production
- [ ] Update Google Sheets script URL (for export)
- [ ] Test Firestore access permissions
- [ ] Configure environment variables

📖 Lihat: [SETUP.md - Security Section](./SETUP.md#-security-considerations)

---

## 🚨 Troubleshooting

### "Gagal menghubungkan ke server"
```
✓ Check Firebase config di index.html
✓ Verify Firestore database created
✓ Check Firestore rules allow access
✓ Check browser console (F12 → Console)
```

### Data tidak tersimpan
```
✓ Verify internet connection
✓ Check Firestore database exists
✓ Verify authentication working
✓ Check cloud functions logs
```

### PWA tidak bisa di-install
```
✓ Must use HTTPS (not HTTP)
✓ Need valid manifest.json
✓ Service worker must be registered
✓ Clear browser cache
```

📖 Full Troubleshooting: [SETUP.md - Troubleshooting](./SETUP.md#-troubleshooting)

---

## 🔗 Useful Links

- 🔥 [Firebase Documentation](https://firebase.google.com/docs)
- 📱 [PWA Basics](https://web.dev/progressive-web-apps/)
- 🎨 [Tailwind CSS](https://tailwindcss.com/docs)
- 🖼️ [Lucide Icons](https://lucide.dev/)
- 📊 [Firestore Guide](https://firebase.google.com/docs/firestore)
- 🚀 [Vercel Docs](https://vercel.com/docs)
- 🐳 [Docker Guides](https://docs.docker.com/)

---

## 📞 Support & Contact

- 📧 **Email**: dev@ptlancar.com
- 💬 **Issues**: [GitHub Issues](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/issues)
- 💭 **Discussions**: [GitHub Discussions](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/discussions)
- 📱 **Instagram**: [@ptlancar](https://instagram.com/ptlancar)

---

## 👥 Contributing

Contributions welcome! Lihat [CONTRIBUTING.md](./CONTRIBUTING.md) untuk guidelines.

**Quick Contribute:**
1. Fork repository
2. Create feature branch (`feature/your-feature`)
3. Commit changes
4. Push to branch
5. Open Pull Request

---

## 📈 Roadmap

### ✅ V1.0.0 (Current)
- Complete HSE management system
- Real-time Firebase sync
- PWA support
- Basic export functionality

### 🔜 V1.1.0 (Planned)
- Role-based access control
- User profile management
- Audit logging
- Advanced filtering

### 🔜 V2.0.0 (Future)
- Mobile app (React Native)
- Advanced analytics & reporting
- Workflow automation
- API backend

---

## 📄 License

This project is licensed under the [MIT License](./LICENSE).

---

## 🎯 Key Features at a Glance

| Feature | Status | Details |
|---------|--------|---------|
| Dashboard | ✅ | Real-time statistics |
| Leave Management | ✅ | Full lifecycle tracking |
| Driver Recruitment | ✅ | Pipeline management |
| Safety Patrol | ✅ | HSE monitoring |
| Incident Reports | ✅ | Investigation tracking |
| Inventory Management | ✅ | Real-time stock levels |
| Export to Sheets | ✅ | One-click export |
| PWA Install | ✅ | iOS & Android |
| Offline Support | ⚠️ | Partial (read-only) |
| Multi-user Auth | 🔜 | V1.1.0 |
| Mobile App | 🔜 | V2.0.0 |

---

**Last Updated**: March 2026  
**Version**: 1.0.0  
**Maintainer**: PT Lancar Central Logistics  
**Made with ❤️ for HSE Excellence**
│   └── migrate.php        # Schema creation
├── models/                # Data models (ORM)
│   ├── BaseModel.php      # Base class
│   └── Models.php         # All entity models
├── middleware/            # Middleware
│   └── Auth.php           # Authentication handler
├── public/                # Frontend (Web root)
│   ├── index.php          # Entry point
│   └── index.html         # Single-page app
├── utils/                 # Utilities
│   ├── Response.php       # API response formatter
│   └── JWT.php            # JWT token handler
├── SETUP.md               # Detailed setup guide
├── composer.json          # PHP dependencies
└── .htaccess              # URL rewriting rules
```

---

## 🔌 API Reference

### Base URL
```
GET/POST/PUT/DELETE /api/{resource}
```

### Available Endpoints

#### Safety Management
- `GET    /api/safety-patrol`          - Get all patrols
- `POST   /api/safety-patrol`          - Create patrol
- `PUT    /api/safety-patrol/{id}`     - Update patrol
- `DELETE /api/safety-patrol/{id}`     - Delete patrol

#### Incidents
- `GET/POST/PUT/DELETE /api/incident`  - Incident management
- `GET/POST/PUT/DELETE /api/audit-apar` - APAR inspection

#### HR Management
- `GET/POST/PUT/DELETE /api/leave-requests` - Leave management
- `GET/POST/PUT/DELETE /api/driver-recruitment` - Recruitment

#### Fleet Management
- `GET/POST/PUT/DELETE /api/fleet-drivers`     - Driver database
- `GET/POST/PUT/DELETE /api/fleet-vehicles`    - Vehicle database

#### Logistics
- `GET/POST/PUT/DELETE /api/logistik`        - Stock transactions
- `GET/POST/PUT/DELETE /api/master-barang`   - Item master data
- `GET/POST/PUT/DELETE /api/customer-items`  - Customer returns

#### Health
- `GET/POST/PUT/DELETE /api/uks`             - UKS records
- `GET /api/stats`                           - System statistics

### Response Format
```json
{
  "status": 200,
  "message": "Success",
  "data": [...],
  "timestamp": "2024-03-11 10:30:45"
}
```

---

## 💾 Database Schema

### Key Tables
- `safety_patrols` - HSE patrol data
- `incidents` - Near-miss & accidents
- `audit_apars` - Fire equipment audit
- `logistik` - In/out transactions
- `master_barang` - Item master
- `customer_items` - Returns & claims
- `uks` - Medical records
- `fleet_drivers` - Driver database
- `fleet_vehicles` - Vehicle database
- `leave_requests` - Leave applications
- `driver_recruitment` - Recruitment pipeline

All tables include `created_at` & `updated_at` timestamps.

---

## ⚙️ Configuration

### Database (`config/Database.php`)
```php
private $host = 'localhost';
private $db_name = 'hse_sistem';
private $db_user = 'root';
private $db_pass = '';
```

### JWT Secret (`config/Config.php`)
```php
define('JWT_SECRET', 'your-secret-key');  // Change in production!
```

### CORS (`api/index.php`)
```php
header('Access-Control-Allow-Origin: *');  // Adjust domain
```

---

## 📱 Frontend Features

### Modern UI
- Tailwind CSS responsive design
- Dark mode sidebar
- Real-time status indicator
- Toast notifications
- Modal forms

### PWA Support
- Install as native app
- Offline-ready architecture
- Real-time clock sync

### Data Management
- Create, Read, Update, Delete (CRUD)
- JSON export functionality
- Real-time table updates
- Master data management

---

## 🔒 Security

### Best Practices Implemented
- ✅ Prepared statements (SQL injection prevention)
- ✅ CORS headers configuration
- ✅ Input validation
- ✅ Error handling

### Recommended for Production
1. Change JWT_SECRET to strong random value
2. Enable HTTPS only
3. Set proper database user permissions
4. Implement authentication layer
5. Use environment variables for secrets
6. Regular database backups

---

## 🐛 Troubleshooting

### "Connection Refused"
```bash
# Start MySQL
sudo service mysql start          # Linux
brew services start mysql         # macOS
# or check XAMPP control panel    # Windows
```

### "404 Not Found on API"
```bash
# Enable mod_rewrite
sudo a2enmod rewrite
sudo systemctl restart apache2

# Or use PHP server
php -S localhost:8000 -t public
```

### "CORS Error"
Edit `api/index.php`:
```php
header('Access-Control-Allow-Origin: http://your-domain.com');
```

### Database Migration Failed
```bash
# Check MySQL permissions
mysql -u root -p hse_sistem < db/schema.sql

# Or run manually
php db/migrate.php
```

---

## 📊 Example API Usage

### Create Safety Patrol
```bash
curl -X POST http://localhost:8000/api/safety-patrol \
  -H "Content-Type: application/json" \
  -d '{
    "date": "2024-03-11",
    "area": "Warehouse A",
    "findings": "Found unsecured boxes",
    "status": "Open"
  }'
```

### Get All Drivers
```bash
curl http://localhost:8000/api/fleet-drivers
```

### Update Incident
```bash
curl -X PUT http://localhost:8000/api/incident/5 \
  -H "Content-Type: application/json" \
  -d '{"status": "Resolved"}'
```

---

## 📈 Performance Tips

1. **Database Indexing** - Add indexes on frequently queried fields
2. **Caching** - Implement Redis for session management
3. **API Rate Limiting** - Prevent abuse
4. **Data Pagination** - Load large datasets in chunks
5. **Minify Assets** - Compress CSS/JS in production

---

## 🤝 Contributing

For issues, suggestions, or contributions:
1. Report via GitHub issues
2. Create feature branches
3. Submit pull requests
4. Follow PSR-12 coding standards

---

## 📚 Additional Resources

- [SETUP.md](SETUP.md) - Detailed installation guide
- [PHP Documentation](https://www.php.net/docs.php)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [REST API Best Practices](https://restfulapi.net/)

---

## 📝 License

MIT License - Feel free to use and modify

---

## 👨‍💼 Author

**PT Lancar Central Logistics**  
System Development Division

---

## 🔄 Latest Updates

**v1.0.0** (2024-03-11)
- ✅ Complete HSE module
- ✅ Full logistics management
- ✅ HR & recruitment system
- ✅ Fleet management
- ✅ PWA support
- ✅ RESTful API
- ✅ MySQL backend

---

**Questions?** Check [SETUP.md](SETUP.md) for detailed documentation.

**Ready to use!** 🚀
