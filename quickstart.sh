#!/bin/bash

# Quick Start Script for Orders Management System
# This script helps you get the entire application running

set -e

echo "🚀 Orders Management System - Quick Start"
echo "=========================================="
echo ""

# Check if we're in the right directory
if [ ! -f "Gemfile" ]; then
  echo "❌ Error: Please run this script from the myapp directory (Rails root)"
  exit 1
fi

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check for Ruby
echo "🔍 Checking prerequisites..."
if ! command -v ruby &> /dev/null; then
  echo -e "${RED}❌ Ruby is not installed${NC}"
  exit 1
fi
echo -e "${GREEN}✓ Ruby $(ruby -v)${NC}"

# Check for Node
if ! command -v node &> /dev/null; then
  echo -e "${RED}❌ Node.js is not installed${NC}"
  exit 1
fi
echo -e "${GREEN}✓ Node.js $(node -v)${NC}"

# Check for PostgreSQL
if ! command -v psql &> /dev/null; then
  echo -e "${YELLOW}⚠️  PostgreSQL command not found - make sure PostgreSQL is installed and running${NC}"
else
  echo -e "${GREEN}✓ PostgreSQL installed${NC}"
fi

echo ""
echo "📦 Setting up backend..."
bundle install

echo ""
echo "🗄️  Setting up database..."
rails db:create db:migrate db:seed

echo ""
echo "📦 Setting up frontend..."
cd frontend

if [ ! -d "node_modules" ]; then
  npm install
else
  echo "✓ Node modules already installed"
fi

if [ ! -f ".env" ]; then
  cp .env.example .env
  echo "✓ Created .env file"
else
  echo "✓ .env file exists"
fi

cd ..

echo ""
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo "================================================"
echo "🎯 To start the application:"
echo "================================================"
echo ""
echo "1️⃣  Start the backend (in terminal 1):"
echo "   rails s"
echo ""
echo "2️⃣  Start the frontend (in terminal 2):"
echo "   cd frontend && npm run dev"
echo ""
echo "3️⃣  Open your browser:"
echo "   http://localhost:5173"
echo ""
echo "4️⃣  Run Cypress tests (optional, in terminal 3):"
echo "   cd frontend && npx cypress open"
echo ""
echo "================================================"
echo ""
echo "📚 Documentation:"
echo "   - Main README: README.md"
echo "   - Frontend README: frontend/README.md"
echo "   - BDD Testing Guide: frontend/BDD_TESTING_GUIDE.md"
echo ""
echo -e "${GREEN}Happy coding! 🎉${NC}"
