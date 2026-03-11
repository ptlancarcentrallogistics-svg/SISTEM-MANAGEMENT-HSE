#!/bin/bash

# HSE Core System - Setup Script
# Untuk Linux/macOS

set -e

echo "================================"
echo "🛡️ HSE Core System - Setup"
echo "================================"
echo ""

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "⚠️ Node.js not found. Installing..."
    # Auto-install logic here jika diperlukan
    echo "📥 Please install Node.js dari https://nodejs.org"
    exit 1
fi

# Check npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm not found. Please install Node.js"
    exit 1
fi

echo "✅ Node.js $(node -v)"
echo "✅ npm $(npm -v)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install
echo "✅ Dependencies installed"
echo ""

# Create .env file if not exists
if [ ! -f .env.local ]; then
    echo "📝 Creating .env.local..."
    cp .env.example .env.local
    echo "⚠️ IMPORTANT: Update .env.local dengan Firebase credentials Anda!"
    echo ""
fi

# Create necessary directories
echo "📁 Creating directories..."
mkdir -p docs scripts
echo "✅ Directories created"
echo ""

# Show next steps
echo "================================"
echo "✨ Setup Complete!"
echo "================================"
echo ""
echo "📝 Next Steps:"
echo ""
echo "1️⃣ Configure Firebase:"
echo "   - Edit .env.local dengan Firebase credentials"
echo "   - Atau edit index.html line ~87"
echo ""
echo "2️⃣ Start Development Server:"
echo "   npm start"
echo ""
echo "3️⃣ Open Browser:"
echo "   http://localhost:8000"
echo ""
echo "📖 Documentation:"
echo "   - Setup Guide: cat SETUP.md"
echo "   - API Docs: cat docs/API.md"
echo "   - Database Schema: cat docs/FIRESTORE_SCHEMA.md"
echo ""
echo "🚀 Production Deployment:"
echo "   - Firebase: firebase deploy --only hosting"
echo "   - Docker: docker-compose up -d"
echo "   - Vercel: vercel --prod"
echo ""
echo "Happy coding! 🎉"
