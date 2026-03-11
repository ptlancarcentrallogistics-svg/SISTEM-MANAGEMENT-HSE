# Contributing to HSE Core System

Terima kasih telah tertarik untuk berkontribusi! Panduan ini membantu Anda memulai.

## 🤝 Cara Berkontribusi

### Reporting Bugs
1. Buka [Issues](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/issues)
2. Click "New Issue"
3. Pilih template "Bug Report"
4. Isi detail:
   - **Title**: Deskripsi singkat bug
   - **Description**: Penjelasan detail
   - **Steps to Reproduce**: Langkah untuk reproduce
   - **Expected**: Behavior yang diharapkan
   - **Actual**: Behavior yang terjadi
   - **Screenshots**: Foto bug (jika ada)
   - **Environment**: Browser, OS, version

### Feature Requests
1. Buka [Issues](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/issues)
2. Click "New Issue"
3. Pilih template "Feature Request"
4. Jelaskan:
   - **Problem Statement**: Masalah yang diselesaikan
   - **Solution**: Solusi yang diusulkan
   - **Alternative**: Alternatif lain (jika ada)

### Code Contributions

#### 1. Fork Repository
```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/SISTEM-MANAGEMENT-HSE.git
cd SISTEM-MANAGEMENT-HSE
```

#### 2. Create Feature Branch
```bash
# Buat branch dari main
git checkout -b feature/your-feature-name

# Branch naming convention:
# feature/new-feature      -> Fitur baru
# fix/bug-fix             -> Perbaikan bug
# chore/update           -> Update dependensi
# docs/documentation     -> Dokumentasi
```

#### 3. Make Changes
- Edit file sesuai kebutuhan
- Ikuti code style yang ada
- Test perubahan Anda

#### 4. Commit Changes
```bash
git add .
git commit -m "feat: deskripsi perubahan singkat"

# Commit message format:
# feat:   Fitur baru
# fix:    Perbaikan bug
# docs:   Dokumentasi
# style:  Format/styling code
# refactor: Refactor tanpa perubahan fungsional
# test:   Test cases
# chore:  Build process, dependencies
```

#### 5. Push & Create Pull Request
```bash
git push origin feature/your-feature-name
```

Lalu buat Pull Request di GitHub dengan:
- **Title**: Deskripsi singkat (sama dengan commit message)
- **Description**: Detail tentang perubahan
- **Related Issues**: Link ke issue yang relevan
- **Checklist**: ✅ Test sebelum push

---

## 📝 Code Style Guide

### JavaScript
- Use `const` untuk variable yang tidak berubah
- Use `let` untuk variable yang berubah
- Avoid `var`
- Use arrow functions `() => {}`
- Comment complex logic

```javascript
// Good
const calculateTotal = (items) => {
  return items.reduce((sum, item) => sum + item.price, 0);
};

// Bad
var total = 0;
for (var i = 0; i < items.length; i++) {
  total = total + items[i].price;
}
```

### HTML/CSS
- Use semantic HTML tags
- Class names: kebab-case (`.glass-card`)
- Use Tailwind utility classes
- Keep CSS organized

```html
<!-- Good -->
<div class="glass-card p-6 rounded-xl">
  <h3 class="text-lg font-bold">Title</h3>
</div>

<!-- Bad -->
<div class="container" style="padding: 24px;">
  <h3>Title</h3>
</div>
```

### Naming Conventions
- Functions: `camelCase` → `handleClickEvent()`
- Classes: `PascalCase` → `UserComponent`
- Constants: `UPPER_CASE` → `MAX_LENGTH = 100`
- Database fields: `snake_case` → `user_id, created_at`

---

## 🧪 Testing

Sebelum submit PR:

1. **Test di Browser**
   ```bash
   npm start
   # Buka http://localhost:8000
   # Test di Chrome, Firefox, Safari
   ```

2. **Check Console**
   - F12 → Console
   - Tidak boleh ada error atau warning

3. **Test Data Flow**
   - Add/Edit/Delete data
   - Check Firebase reflects changes
   - Export to sheets (jika applicable)

4. **Mobile Test**
   - Use Chrome DevTools (Ctrl+Shift+M)
   - Test responsive design
   - Test touch interactions

---

## 📚 Documentation

Ketika menambah fitur baru:

1. Update [SETUP.md](./SETUP.md) jika setup berubah
2. Update [API.md](./docs/API.md) untuk fungsi baru
3. Update schema di [FIRESTORE_SCHEMA.md](./docs/FIRESTORE_SCHEMA.md)
4. Add comments di code

---

## 🔒 Security Guidelines

1. **Never commit secrets**
   - API keys dilindungi di `.env`
   - Use `.gitignore` untuk sensitive files

2. **Validate user input**
   ```javascript
   const validateEmail = (email) => {
     return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
   };
   ```

3. **Use HTTPS**
   - Testing: localhost OK
   - Production: HTTPS required

4. **Firestore Rules**
   - Verify rules di [firestore.rules](./firestore.rules)
   - Test akses sebelum deploy

---

## 📋 PR Checklist

Sebelum submit PR, ensure:

- [ ] Tested di Chrome, Firefox, Safari
- [ ] No console errors/warnings
- [ ] Code follows style guide
- [ ] Comments added untuk complex logic
- [ ] Documentation updated
- [ ] No sensitive data committed
- [ ] Commit messages clear
- [ ] PR description detailed
- [ ] Link related issues

---

## 🚀 Deployment Process

Untuk maintainers saja:

```bash
# 1. Merge PR
# 2. Tag release
git tag v1.0.1
git push origin v1.0.1

# 3. Build
npm run build

# 4. Deploy ke Firebase
firebase deploy --only hosting

# 5. Verify live
# Check https://hse-sistem.web.app/
```

---

## 🐛 Known Issues

Lihat [Issues page](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/issues?q=is%3Aopen+label%3Abug) untuk known bugs

---

## 💬 Questions?

- Open [Discussion](https://github.com/ptlancarcentrallogistics-svg/SISTEM-MANAGEMENT-HSE/discussions)
- Email: dev@ptlancar.com
- Message Instagram: @ptlancar

---

## ⭐ Give us a Star!

Jika project ini membantu, kasih stars ⭐ di GitHub!

---

**Thank you for contributing! 🙏**
