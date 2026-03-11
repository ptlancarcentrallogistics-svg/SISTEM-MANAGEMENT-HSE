# API Documentation - HSE Core System

## Overview

HSE Core System menggunakan **Firebase Firestore** sebagai backend dan **Real-time Listeners** untuk synchronization data.

## Architecture

```
┌─────────────────────────────────────┐
│   Browser Application (SPA)         │
│  - HTML/CSS/JavaScript              │
│  - Tailwind CSS + Lucide Icons      │
└────────────┬────────────────────────┘
             │
             ▼
┌─────────────────────────────────────┐
│   Firebase Authentication           │
│  - Anonymous Auth                   │
│  - Custom Token Support             │
└────────────┬────────────────────────┘
             │
             ▼
┌─────────────────────────────────────┐
│   Firestore Database                │
│  - Real-time Listeners              │
│  - Cloud Firestore Rules            │
│  - Automatic Timestamps             │
└─────────────────────────────────────┘
```

---

## Global Functions & Objects

### window.database
Main data state object
```javascript
window.database = {
  driverRecruitment: [],  // Array of recruitment records
  leaveRequests: [],      // Leave/ijin records
  fleetDrivers: [],       // Driver master data
  fleetVehicles: [],      // Vehicle master data
  safetyPatrol: [],       // Safety patrol records
  incidents: [],          // Incident reports
  auditApar: [],          // APAR inspection records
  uks: [],                // Medical records
  logistik: [],           // Inventory transactions
  masterBarang: [],       // Item master data
  customerItems: []       // Customer returns/claims
}
```

### window.switchTab(tabName)
Navigate to specific tab/page

```javascript
// Usage
window.switchTab('dashboard');
window.switchTab('safety-patrol');
window.switchTab('uks');
```

**Available Tabs:**
- `dashboard` - Main dashboard
- `leave-request` - Leave request management
- `recruitment` - Driver recruitment
- `fleet-docs` - Driver & vehicle database
- `safety-patrol` - Safety patrols
- `incident` - Incident reports
- `audit-apar` - APAR inspection
- `uks` - Medical records
- `logistik` - Inventory transactions
- `stok-p3k` - P3K stock
- `stok-safety` - APD stock
- `stok-umum` - General stock
- `customer-items` - Customer returns

### window.openForm(formType, [editId])
Open form modal untuk input/edit data

```javascript
// Create new record
window.openForm('recruitment');

// Edit existing record
window.openForm('recruitment', 'doc-id-123');
```

### window.closeModal()
Close the universal modal

```javascript
window.closeModal();
```

### window.render()
Re-render current view (auto-called on data changes)

```javascript
window.render();
```

### window.exportToSheet(category, data)
Export data to Google Sheets (requires SCRIPT_URL)

```javascript
window.exportToSheet('recruitment', window.database.driverRecruitment);
```

---

## Form Configuration

Forms are defined in FORMS object:

```javascript
const FORMS = {
  'form-key': {
    title: 'Display Title',
    col: 'firestore_collection_name',
    fields: [
      { id: 'fieldName', label: 'Display Label', type: 'text' },
      { id: 'selectField', label: 'Select Field', type: 'select', 
        options: ['Option 1', 'Option 2'] },
      { id: 'triggerField', label: 'Trigger Field', type: 'select',
        options: [...], trigger: 'handleFunctionName' }
    ]
  }
}
```

### Field Types
- `text` - Text input
- `number` - Numeric input
- `date` - Date picker (YYYY-MM-DD)
- `datetime-local` - DateTime picker
- `textarea` - Multi-line text
- `select` - Dropdown selection
- `select` with `trigger` - Dropdown that triggers function

---

## Firebase Integration

### Authentication
```javascript
// Automatic anonymous sign-in
await signInAnonymously(auth);

// Or custom token (server-generated)
await signInWithCustomToken(auth, customToken);
```

### Real-time Listeners
```javascript
// Subscribe to collection updates
const unsubscribe = onSnapshot(
  collection(db, 'artifacts', appId, 'public', 'data', 'incidents'),
  (snapshot) => {
    window.database.incidents = snapshot.docs.map(doc => 
      ({ id: doc.id, ...doc.data() })
    );
    window.render();
  }
);

// Unsubscribe when cleanup needed
unsubscribe();
```

### Create Document
```javascript
const newDoc = await addDoc(
  collection(db, 'artifacts', appId, 'public', 'data', 'recruitment'),
  {
    name: 'John Doe',
    date: '2024-03-11',
    timestamp: serverTimestamp()
  }
);
```

### Update Document
```javascript
await updateDoc(
  doc(db, 'artifacts', appId, 'public', 'data', 'recruitment', docId),
  {
    status: 'Interview',
    timestamp: serverTimestamp()
  }
);
```

### Delete Document
```javascript
await deleteDoc(
  doc(db, 'artifacts', appId, 'public', 'data', 'recruitment', docId)
);
```

---

## Event Handling

### Toast Notifications
```javascript
function showToast(message) {
  const toast = document.getElementById('toast');
  toast.innerText = message;
  toast.classList.replace('opacity-0', 'opacity-100');
  setTimeout(() => {
    toast.classList.replace('opacity-100', 'opacity-0');
  }, 3000);
}

// Usage
showToast('Data disimpan berhasil!');
showToast('Terjadi error saat menyimpan');
```

### Modal Overlay
```javascript
// Open modal
document.getElementById('modal-overlay').classList.replace('hidden', 'flex');

// Close modal
window.closeModal();
```

---

## UI Components

### Dashboard Stats Card
```javascript
function renderStat(label, value, icon, color) {
  // Returns HTML card
  // Colors: blue, rose, amber, emerald, purple
  return `<div class="glass-card p-6 rounded-2xl...">...</div>`;
}
```

### Badge Styles
```html
<!-- Success -->
<span class="badge badge-success">Active</span>

<!-- Pending -->
<span class="badge badge-pending">Pending</span>

<!-- Danger -->
<span class="badge badge-danger">Rejected</span>
```

### Form Controls
```html
<!-- Input -->
<input type="text" class="form-control" placeholder="Enter text">

<!-- Select -->
<select class="form-control">
  <option>Option 1</option>
</select>

<!-- Textarea -->
<textarea class="form-control" rows="3"></textarea>
```

### Buttons
```html
<!-- Primary -->
<button class="btn-primary px-5 py-2 rounded-xl">Action</button>

<!-- Success -->
<button class="btn-success px-5 py-2 rounded-xl">Export</button>

<!-- Outline -->
<button class="btn-outline px-5 py-2 rounded-xl">Secondary</button>
```

---

## Custom Triggers / Event Handlers

Define custom handlers for form field triggers:

```javascript
// In FORMS config
{ id: 'type', label: 'Type', type: 'select', 
  options: ['Option 1', 'Option 2'],
  trigger: 'handleCustomType' }

// Define handler function
window.handleCustomType = (selectedValue) => {
  console.log('Selected:', selectedValue);
  // Update other form fields based on selection
}
```

**Built-in Triggers:**
- `handleLogistikType(type)` - For logistik form type selection
- `loadItems(category, selectedValue)` - Load items by category

---

## PWA Features

### Installation
```javascript
let deferredPrompt;

window.addEventListener('beforeinstallprompt', (e) => {
  e.preventDefault();
  deferredPrompt = e;
  // Show install banner
});

document.getElementById('btn-pwa-install').addEventListener('click', async () => {
  if (deferredPrompt) {
    deferredPrompt.prompt();
    const { outcome } = await deferredPrompt.userChoice;
    // Handle outcome
  }
});
```

### Service Worker
Register in index.html (optional):
```javascript
if ('serviceWorker' in navigator) {
  navigator.serviceWorker.register('/sw.js')
    .then(reg => console.log('SW registered'))
    .catch(err => console.log('SW error:', err));
}
```

---

## Error Handling

### Try-Catch Pattern
```javascript
try {
  await updateDoc(docRef, data);
  showToast('Data saved successfully!');
} catch (error) {
  console.error('Save error:', error);
  showToast('Failed to save data');
}
```

### Network Status
```javascript
window.addEventListener('online', () => {
  updateStatus('Live Cloud', 'bg-emerald-500');
});

window.addEventListener('offline', () => {
  updateStatus('Offline', 'bg-rose-500');
});
```

---

## Performance Optimization

### Lazy Loading
```javascript
// Load data on-demand instead of at init
const loadSafetyPatrolData = async () => {
  const q = query(collection(db, 'artifacts', appId, 'public', 'data', 'safetyPatrol'));
  onSnapshot(q, (snap) => {
    window.database.safetyPatrol = snap.docs.map(doc => ({ id: doc.id, ...doc.data() }));
    window.render();
  });
};
```

### Debouncing
```javascript
function debounce(func, delay) {
  let timeout;
  return function (...args) {
    clearTimeout(timeout);
    timeout = setTimeout(() => func(...args), delay);
  };
}
```

---

## Testing & Debugging

### Console Access
```javascript
// Access data in console
console.log(window.database);

// Manually switch tabs
window.switchTab('dashboard');

// Trigger render
window.render();
```

### Local Storage
```javascript
// Check what's cached
localStorage.keySet;

// Clear cache
localStorage.clear();
```

---

## Integration Examples

### Custom Report Generation
```javascript
const generateIncidentReport = () => {
  const incidents = window.database.incidents;
  const stats = {
    total: incidents.length,
    resolved: incidents.filter(i => i.status === 'Resolved').length,
    pending: incidents.filter(i => i.status === 'Pending').length
  };
  return stats;
};
```

### Export to CSV
```javascript
const exportToCSV = (data, filename) => {
  const csv = [
    Object.keys(data[0]).join(','),
    ...data.map(obj => Object.values(obj).join(','))
  ].join('\n');
  
  const blob = new Blob([csv], { type: 'text/csv' });
  const url = window.URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = filename;
  a.click();
};
```

---

## Security Considerations

1. **Firestore Rules**: Configure proper rules to restrict access
2. **CORS**: Ensure CORS headers when accessing external APIs
3. **Authentication**: Use custom tokens for production
4. **Data Validation**: Validate on both client and server
5. **HTTPS**: Always use HTTPS in production

---

**Last Updated**: March 2026  
**API Version**: 1.0.0
