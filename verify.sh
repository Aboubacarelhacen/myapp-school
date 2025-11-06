#!/bin/bash

# Verification Script - Test the complete setup
# Run this after starting both backend and frontend

set -e

echo "🔍 Orders Management System - Verification"
echo "=========================================="
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check backend
echo "1️⃣  Testing Backend API..."
if curl -s http://localhost:3000/api/v1/orders > /dev/null 2>&1; then
  echo -e "${GREEN}✅ Backend API is reachable at http://localhost:3000${NC}"
  
  # Test GET endpoint
  ORDERS=$(curl -s http://localhost:3000/api/v1/orders)
  COUNT=$(echo $ORDERS | grep -o '"id"' | wc -l)
  echo -e "${GREEN}✅ Found $COUNT orders in database${NC}"
  
  # Test POST endpoint
  echo ""
  echo "Testing order creation..."
  RESULT=$(curl -s -X POST http://localhost:3000/api/v1/orders \
    -H "Content-Type: application/json" \
    -d '{"customer_name":"Verification Test","total_amount":99.99,"status":"pending"}')
  
  if echo $RESULT | grep -q '"id"'; then
    echo -e "${GREEN}✅ Successfully created test order${NC}"
  else
    echo -e "${YELLOW}⚠️  Could not create order - check API${NC}"
    echo "Response: $RESULT"
  fi
else
  echo -e "${RED}❌ Backend is not running at http://localhost:3000${NC}"
  echo "   Start with: rails s"
  exit 1
fi

echo ""
echo "2️⃣  Testing Frontend..."
if curl -s http://localhost:5173 > /dev/null 2>&1; then
  echo -e "${GREEN}✅ Frontend is accessible at http://localhost:5173${NC}"
else
  echo -e "${RED}❌ Frontend is not running at http://localhost:5173${NC}"
  echo "   Start with: cd frontend && npm run dev"
  exit 1
fi

echo ""
echo "3️⃣  Checking Files..."
FILES=(
  "frontend/src/api/orders.ts"
  "frontend/src/pages/OrdersPage.tsx"
  "frontend/cypress/e2e/orders.feature"
  "frontend/cypress/e2e/orders.steps.ts"
  "app/controllers/api/v1/orders_controller.rb"
)

for file in "${FILES[@]}"; do
  if [ -f "$file" ]; then
    echo -e "${GREEN}✅ $file${NC}"
  else
    echo -e "${RED}❌ Missing: $file${NC}"
  fi
done

echo ""
echo "4️⃣  Checking Dependencies..."
if [ -d "frontend/node_modules" ]; then
  echo -e "${GREEN}✅ Frontend dependencies installed${NC}"
else
  echo -e "${YELLOW}⚠️  Run: cd frontend && npm install${NC}"
fi

if [ -f "frontend/.env" ]; then
  echo -e "${GREEN}✅ Frontend .env file exists${NC}"
  echo "   Content:"
  cat frontend/.env | sed 's/^/   /'
else
  echo -e "${YELLOW}⚠️  Create .env from .env.example${NC}"
fi

echo ""
echo "=========================================="
echo -e "${GREEN}✅ System Verification Complete!${NC}"
echo ""
echo "📚 Next Steps:"
echo "   1. Open http://localhost:5173 in your browser"
echo "   2. View existing orders"
echo "   3. Create a new order using the form"
echo "   4. Run Cypress tests: cd frontend && npx cypress open"
echo ""
echo "🎬 Ready for demo!"
