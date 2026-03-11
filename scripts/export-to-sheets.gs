/**
 * Google Apps Script untuk Export Data ke Google Sheets
 * 
 * Instruksi:
 * 1. Buka Google Apps Script di https://script.google.com
 * 2. Buat project baru
 * 3. Copy-paste kode ini
 * 4. Deploy sebagai web app
 * 5. Copy URL dari deployment
 * 6. Paste di SCRIPT_URL pada index.html
 */

// Konfigurasi
const SPREADSHEET_MASTER_ID = "YOUR_GOOGLE_SHEET_ID"; // Ganti dengan Sheet ID Anda
const SHEET_NAMES = {
  "recruitment": "Rekrutmen Driver",
  "leave-request": "Ijin Libur Cuti",
  "uks": "Rekam Medis UKS",
  "fleet-docs": "Driver & Kendaraan",
  "safety-patrol": "Safety Patrol",
  "incident": "Laporan Insiden",
  "audit-apar": "Inspeksi APAR",
  "logistik": "Transaksi Barang",
  "stok-p3k": "Stok P3K",
  "stok-safety": "Stok APD",
  "stok-umum": "Stok Umum",
  "customer-items": "Retur Customer"
};

function doPost(e) {
  try {
    const payload = JSON.parse(e.postData.contents);
    const { category, data } = payload;

    if (!data || data.length === 0) {
      return ContentService.createTextOutput(
        JSON.stringify({ success: false, message: "No data provided" })
      ).setMimeType(ContentService.MimeType.JSON);
    }

    const spreadsheet = SpreadsheetApp.openById(SPREADSHEET_MASTER_ID);
    const sheetName = SHEET_NAMES[category] || category;
    
    let sheet = spreadsheet.getSheetByName(sheetName);
    if (!sheet) {
      sheet = spreadsheet.insertSheet(sheetName);
    }

    // Clear existing data (keep headers if exist)
    if (sheet.getLastRow() > 1) {
      sheet.deleteRows(2, sheet.getLastRow() - 1);
    }

    // Get column headers dari keys data pertama
    const headers = Object.keys(data[0]);
    
    // Set headers jika belum ada
    if (sheet.getLastRow() < 1) {
      sheet.appendRow(headers);
    }

    // Append data rows
    for (let i = 0; i < data.length; i++) {
      const row = headers.map(header => data[i][header] || "");
      sheet.appendRow(row);
    }

    // Format header row
    const headerRange = sheet.getRange(1, 1, 1, headers.length);
    headerRange.setBackground("#0f172a");
    headerRange.setFontColor("#ffffff");
    headerRange.setFontWeight("bold");

    // Auto-resize columns
    for (let i = 1; i <= headers.length; i++) {
      sheet.autoResizeColumn(i);
    }

    Logger.log(`Exported ${data.length} rows to "${sheetName}"`);

    return ContentService.createTextOutput(
      JSON.stringify({ 
        success: true, 
        message: `${data.length} data rows exported to ${sheetName}`,
        sheet: sheetName
      })
    ).setMimeType(ContentService.MimeType.JSON);

  } catch (error) {
    Logger.log("Error: " + error.toString());
    return ContentService.createTextOutput(
      JSON.stringify({ success: false, message: error.toString() })
    ).setMimeType(ContentService.MimeType.JSON);
  }
}

function doGet(e) {
  return ContentService.createTextOutput(
    "HSE System Export API - POST requests only"
  );
}
