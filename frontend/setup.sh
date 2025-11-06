#!/bin/bash

# Frontend Setup Script
# This script sets up the React frontend for the Orders Management System

set -e  # Exit on error

echo "🚀 Setting up Orders Management Frontend..."
echo ""

# Check if we're in the frontend directory
if [ ! -f "package.json" ]; then
  echo "❌ Error: package.json not found. Please run this script from the frontend directory."
  exit 1
fi

# Check for Node.js
if ! command -v node &> /dev/null; then
  echo "❌ Error: Node.js is not installed. Please install Node.js v18 or higher."
  exit 1
fi

echo "✓ Node.js version: $(node --version)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install
echo "✓ Dependencies installed"
echo ""

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
  echo "📝 Creating .env file..."
  cp .env.example .env
  echo "✓ .env file created"
  echo ""
else
  echo "✓ .env file already exists"
  echo ""
fi

# Display environment configuration
echo "🔧 Environment Configuration:"
cat .env
echo ""

# Check if backend is running
echo "🔍 Checking backend connection..."
if curl -s http://localhost:3000/api/v1/orders > /dev/null 2>&1; then
  echo "✓ Backend is reachable at http://localhost:3000"
else
  echo "⚠️  Warning: Backend is not reachable at http://localhost:3000"
  echo "   Make sure to start the Rails server before running the frontend:"
  echo "   cd .. && rails s"
fi
echo ""

echo "✅ Frontend setup complete!"
echo ""
echo "📚 Next steps:"
echo "   1. Start the backend (if not already running):"
echo "      cd .. && rails s"
echo ""
echo "   2. Start the frontend development server:"
echo "      npm run dev"
echo ""
echo "   3. Open your browser to:"
echo "      http://localhost:5173"
echo ""
echo "   4. Run Cypress tests:"
echo "      npx cypress open"
echo ""
