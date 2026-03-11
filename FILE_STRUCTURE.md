# 📁 Project File Structure Guide

Complete documentation of all files dan folders dalam HSE Core System.

---

## 🎯 Quick Navigation

- **For Setup**: [SETUP.md](./SETUP.md)
- **For Development**: [docs/API.md](./docs/API.md)
- **For Database**: [docs/FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md)
- **For Contributing**: [CONTRIBUTING.md](./CONTRIBUTING.md)

---

## 📂 Directory Structure

```
SISTEM-MANAGEMENT-HSE/
│
├── 📄 Core Application Files
│   ├── index.html              Main application (SPA) - 1000+ lines
│   ├── sw.js                   Service Worker untuk PWA offline support
│   └── package.json            NPM dependencies & scripts
│
├── 🔧 Configuration Files
│   ├── .env.example            Environment variables template
│   ├── .gitignore              Git ignored files
│   ├── firebase.json           Firebase Hosting config
│   ├── vercel.json             Vercel deployment config
│   ├── firestore.rules         Firestore security rules
│   ├── Dockerfile              Docker image definition
│   ├── docker-compose.yml      Docker Compose orchestration
│   ├── nginx.conf              Nginx production config
│   └── LICENSE                 MIT License
│
├── 📚 Documentation
│   ├── README.md               Main documentation
│   ├── SETUP.md                Complete setup & deployment guide
│   ├── CONTRIBUTING.md         Contribution guidelines
│   ├── CHANGELOG.md            Version history
│   ├── FILE_STRUCTURE.md       This file
│   │
│   └── docs/
│       ├── API.md              JavaScript/Firebase API reference
│       └── FIRESTORE_SCHEMA.md Database schema documentation
│
├── 🚀 Automation & Scripts
│   ├── setup.sh                Linux/macOS setup script
│   ├── setup.bat               Windows setup script
│   │
│   ├── .github/
│   │   └── workflows/
│   │       └── deploy.yml      GitHub Actions CI/CD workflow
│   │
│   └── scripts/
│       └── export-to-sheets.gs Google Apps Script untuk export
│
└── 📋 This Repository Info
    └── SISTEM-MANAGEMENT-HSE/  Root project folder
```

---

## 📄 File Descriptions

### 🎯 Core Application

#### `index.html` (1000+ lines)
**Purpose**: Main Single Page Application

**Contents**:
- HTML structure dengan sidebar navigation
- Embedded CSS styling (Tailwind + custom)
- Complete JavaScript logic
- Firebase integration
- Form, modal, dan toast implementations
- PWA manifest setup

**Technology**:
- Tailwind CSS 3.0 (CDN)
- Lucide Icons (CDN)
- Firebase SDK v11.6.1 (CDN)
- Vanilla JavaScript ES6+

**Key Functions**:
- `init()` - App initialization
- `setupListeners()` - Real-time Firebase listeners
- `switchTab()` - Navigation
- `openForm()` - Modal form handling
- `render()` - UI rendering
- `exportToSheet()` - Export functionality

**When to Edit**:
- Update FORMS configuration
- Add new menu items
- Change UI colors/styling
- Update Firebase config (line ~87)
- Modify form validation

---

#### `sw.js` (150 lines)
**Purpose**: Service Worker untuk PWA offline support

**Features**:
- Cache versioning
- Network-first strategy untuk API
- Offline fallback
- Asset caching

**When to Edit**:
- Update cache assets
- Change caching strategy
- Add new offline pages

---

#### `package.json`
**Purpose**: NPM configuration dan dependencies

**Scripts**:
```bash
npm start      # Start development server
npm run dev    # Dev with browser opening
npm run build  # No build (static app)
```

**When to Edit**:
- Add new npm dependencies
- Update scripts
- Change version

---

### 🔧 Configuration Files

#### `.env.example`
**Purpose**: Environment variables template

**Usage**:
1. Copy ke `.env.local`
2. Fill actual values
3. Don't commit actual `.env.local`

**Variables**:
- Firebase config (API key, project ID, etc)
- Google Apps Script URL
- Feature flags
- Company settings

---

#### `firebase.json`
**Purpose**: Firebase Hosting configuration

**Contains**:
- Public directory
- Redirect rules
- Cache headers
- Rewrite rules untuk SPA routing

**When to Edit**:
- Change public folder
- Update ignore patterns
- Modify cache strategies
- Add new headers

---

#### `vercel.json`
**Purpose**: Vercel deployment configuration

**Contains**:
- Build commands
- Output directory
- Rewrites untuk SPA
- Cache headers

---

#### `firestore.rules`
**Purpose**: Firestore security rules

**Current Rules**:
- Allow authenticated users to read/write
- Organize by appId
- Path: `artifacts/{appId}/public/data/{collection}`

**IMPORTANT**:
- Review sebelum production
- Adjust permissions sesuai requirements
- Test dengan Firebase emulator

---

#### `Dockerfile`
**Purpose**: Docker image definition

**Base Image**: nginx:alpine

**Contents**:
- Copy application files
- Nginx configuration
- Health check setup

**Build**:
```bash
docker build -t hse-core:latest .
docker run -p 8080:80 hse-core:latest
```

---

#### `docker-compose.yml`
**Purpose**: Docker orchestration

**Services**:
- `hse-core` - Main application
- `firebase-emulator` - Optional Firebase local server

**Usage**:
```bash
docker-compose up -d
docker-compose down
docker-compose logs -f
```

---

#### `nginx.conf`
**Purpose**: Nginx production configuration

**Features**:
- Gzip compression
- Security headers
- Cache control
- SPA routing
- Health check endpoint

---

### 📚 Documentation

#### `README.md`
**Purpose**: Main project documentation

**Sections**:
- Feature overview
- Quick start
- Tech stack
- Deployment options
- Links
- FAQ

**Target Audience**: New developers, users

---

#### `SETUP.md`
**Purpose**: Detailed setup & deployment guide

**Sections**:
- Requirements
- Quick start
- Firebase setup (step-by-step)
- Configuration
- Deployment (multiple options)
- Troubleshooting

**Target Audience**: Developers, DevOps

**Read This When**:
- Setting up locally
- Deploying to production
- Configuring Firebase
- Troubleshooting issues

---

#### `docs/API.md`
**Purpose**: JavaScript & Firebase API reference

**Contents**:
- Available functions
- Global objects
- Form configurations
- Firebase integration
- Event handling
- Customization examples

**Use When**:
- Developing custom features
- Understanding code
- Extending functionality

---

#### `docs/FIRESTORE_SCHEMA.md`
**Purpose**: Database structure documentation

**Contains**:
- Collection schemas
- Field descriptions
- Data types
- Example documents
- Performance tips
- Backup strategies

**Use When**:
- Querying database
- Understanding data model
- Optimizing queries
- Scaling considerations

---

#### `CONTRIBUTING.md`
**Purpose**: Contribution guidelines

**Sections**:
- How to report bugs
- Feature requests
- Code contribution process
- Code style guide
- Testing guidelines
- Security considerations

---

#### `CHANGELOG.md`
**Purpose**: Version history & release notes

**Sections**:
- What's new in each version
- Breaking changes
- Migration notes
- Future roadmap

---

#### `FILE_STRUCTURE.md` (This File)
**Purpose**: Project file documentation

---

### 🚀 Automation & Scripts

#### `setup.sh` (Linux/macOS)
**Purpose**: Automated setup script

**Does**:
- Check Node.js
- Install npm dependencies
- Create directories
- Create `.env.local` from template
- Show next steps

**Usage**:
```bash
chmod +x setup.sh
./setup.sh
```

---

#### `setup.bat` (Windows)
**Purpose**: Windows setup script

**Does**: Same as setup.sh tapi untuk Windows

**Usage**:
```cmd
setup.bat
```

---

#### `.github/workflows/deploy.yml`
**Purpose**: GitHub Actions CI/CD

**Jobs**:
1. **build** - Install, lint, test
2. **deploy-firebase** - Auto-deploy ke Firebase
3. **deploy-vercel** - Auto-deploy ke Vercel

**Triggers**:
- Push to main branch
- Pull requests

**Requirements**:
- Set GitHub secrets:
  - `FIREBASE_SERVICE_ACCOUNT`
  - `VERCEL_TOKEN`
  - `VERCEL_ORG_ID`
  - `VERCEL_PROJECT_ID`

---

#### `scripts/export-to-sheets.gs`
**Purpose**: Google Apps Script untuk export data

**Function**:
- Receives POST dari aplikasi
- Writes data ke Google Sheets
- Auto-formats cells
- Auto-resizes columns

**Setup**:
1. Copy code ke Google Apps Script
2. Deploy sebagai web app
3. Copy URL
4. Paste di index.html

---

## 🔍 File Dependencies

```
index.html (MAIN)
├── Firebase SDK (CDN)
├── Tailwind CSS (CDN)
├── Lucide Icons (CDN)
├── sw.js (optional, offline support)
└── Google Apps Script (optional, export)

GitHub Actions
├── deploy.yml
├── firebase.json (Firebase deployment)
├── vercel.json (Vercel deployment)
└── Dockerfile (Docker deployment)

Documentation
├── README.md → points to SETUP.md
├── SETUP.md → references API.md & FIRESTORE_SCHEMA.md
├── API.md → references code in index.html
└── FIRESTORE_SCHEMA.md → references firestore.rules
```

---

## 📊 File Sizes (Approximate)

| File | Size | Type |
|------|------|------|
| index.html | 80 KB | HTML/CSS/JS |
| sw.js | 5 KB | JavaScript |
| SETUP.md | 15 KB | Markdown |
| docs/API.md | 20 KB | Markdown |
| docs/FIRESTORE_SCHEMA.md | 18 KB | Markdown |

**Total**: ~200 KB (very lightweight for full-featured app)

---

## 🚀 Getting Started

### For Users
1. Read [README.md](./README.md)
2. Follow [SETUP.md](./SETUP.md) - Quick Start section

### For Developers
1. Read [README.md](./README.md)
2. Follow [SETUP.md](./SETUP.md) - Complete guide
3. Reference [docs/API.md](./docs/API.md) for coding
4. Check [docs/FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md) for database

### For DevOps/Deployment
1. Read Deployment section di [SETUP.md](./SETUP.md)
2. Configure appropriate files:
   - Firebase: `firebase.json` + `.env`
   - Vercel: `vercel.json` + `.env`
   - Docker: `Dockerfile` + `docker-compose.yml`

### For Contributing
1. Read [CONTRIBUTING.md](./CONTRIBUTING.md)
2. Understand [FILE_STRUCTURE.md](./FILE_STRUCTURE.md) (this file)
3. Follow code style from [docs/API.md](./docs/API.md)

---

## 📝 File Modification Frequency

| File | Change Frequency | Who |
|------|------------------|----|
| index.html | Weekly | Developer |
| SETUP.md | Monthly | Maintainer |
| docs/API.md | As needed | Developer |
| docs/FIRESTORE_SCHEMA.md | Monthly | Database admin |
| .env.local | One-time | DevOps |
| firebase.json | Quarterly | DevOps |
| firestore.rules | Monthly | Security admin |

---

## 🔒 Sensitive Files

**NEVER commit these**:
- `.env.local` (use `.env.example` template)
- `firebase-adminsdk-*.json`
- Any file dengan API keys
- Private credentials

**These are in .gitignore**:
```
.env
.env.local
.env.*.local
firebase-debug.log
node_modules
```

---

**Last Updated**: March 2026  
**For Questions**: Open GitHub Issues
