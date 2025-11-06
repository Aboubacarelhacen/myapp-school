# MyApp — Full Stack Orders Management System

A complete full-stack application with a Rails 8 API backend and React + TypeScript frontend for managing customer orders, featuring comprehensive BDD tests with Cypress + Cucumber.

## 🚀 Quick Start

```bash
# Run the automated setup
./quickstart.sh

# OR manually:

# Terminal 1 - Backend
rails s

# Terminal 2 - Frontend
cd frontend && npm install && npm run dev

# Terminal 3 - Tests (optional)
cd frontend && npx cypress open
```

**Access the app:** http://localhost:5173

## 🏗️ Architecture

- **Backend**: Rails 8 API-only (PostgreSQL, JWT auth, ActiveModelSerializers)
- **Frontend**: React 18 + TypeScript + Vite (Tailwind CSS)
- **Testing**: RSpec (backend) + Cypress + Cucumber BDD (frontend)

## Requirements

- Ruby 3.3.5
- Rails 7.2.x
- PostgreSQL 14+

## Setup (macOS)

```bash
brew update
brew install rbenv postgresql@16
brew services start postgresql@16
rbenv install 3.3.5 && rbenv global 3.3.5
gem install bundler
bundle install
rails db:create db:migrate db:seed
```

Set JWT secret:

```bash
export JWT_SECRET=your_long_random_secret
```

## Run

```bash
rails s
```

## Test

```bash
bundle exec rspec
```

## Auth

- Signup: POST /signup
- Login: POST /login
- Use `Authorization: Bearer <TOKEN>` header for protected endpoints.

## Endpoints

### Authentication

- Users: POST /signup
- Auth: POST /login

### Orders API

- GET /api/v1/orders - List all orders
- POST /api/v1/orders - Create a new order
  - Body: `{ customer_name: string, total_amount: number, status: "pending"|"paid"|"shipped" }`

## 🎨 Frontend Setup

The frontend is a complete React + TypeScript application with BDD tests.

### Quick Start

```bash
# Navigate to frontend directory
cd frontend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Start development server (backend must be running on localhost:3000)
npm run dev
```

Frontend will be available at: http://localhost:5173

### Running Frontend Tests

```bash
# Open Cypress Test Runner
npx cypress open

# Run tests in headless mode
npm run cypress:run
```

### Frontend Features

- ✅ View orders in a responsive table
- ✅ Create new orders with validation
- ✅ Real-time updates after order creation
- ✅ Loading states and error handling
- ✅ Beautiful UI with Tailwind CSS
- ✅ BDD tests with Cypress + Cucumber

For detailed frontend documentation, see [`frontend/README.md`](frontend/README.md)

## 🚀 Complete Development Workflow

### 1. Start the Backend

```bash
# In the project root (myapp directory)
rails s
```

Backend runs on: http://localhost:3000

### 2. Start the Frontend

```bash
# In a new terminal
cd frontend
npm run dev
```

Frontend runs on: http://localhost:5173

### 3. Run Tests

**Backend Tests:**

```bash
bundle exec rspec
```

**Frontend Tests:**

```bash
cd frontend
npx cypress open
```

## 📁 Project Structure

```
myapp/
├── app/                    # Rails backend
│   ├── controllers/
│   ├── models/
│   └── serializers/
├── frontend/              # React frontend
│   ├── src/
│   │   ├── api/          # API client
│   │   ├── pages/        # React components
│   │   └── types/        # TypeScript types
│   ├── cypress/          # BDD tests
│   └── package.json
├── spec/                  # RSpec tests
└── README.md
```

- Restaurants: GET /restaurants, GET /restaurants/:id, POST /restaurants, PATCH/PUT /restaurants/:id, DELETE /restaurants/:id
- Products: GET /products, GET /products/:id, nested GET/POST under /restaurants/:restaurant_id/products
- Orders: GET /orders, GET /orders/:id, POST /orders, PATCH/PUT /orders/:id, DELETE /orders/:id
- OrderItems: nested GET/POST/DELETE under /orders/:order_id/order_items

## Example curl

Signup:

```bash
curl -X POST http://localhost:3000/signup \
  -H 'Content-Type: application/json' \
  -d '{"user":{"email":"me@example.com","name":"Me","password":"password","password_confirmation":"password"}}'
```

Login:

```bash
curl -X POST http://localhost:3000/login \
  -H 'Content-Type: application/json' \
  -d '{"email":"me@example.com","password":"password"}'
```

Create Restaurant:

```bash
curl -X POST http://localhost:3000/restaurants \
  -H "Authorization: Bearer <TOKEN>" -H 'Content-Type: application/json' \
  -d '{"restaurant":{"name":"My Place","address":"10 Street"}}'
```

List Products for a Restaurant:

```bash
curl http://localhost:3000/restaurants/1/products
```

Create Order with items:

```bash
curl -X POST http://localhost:3000/orders \
  -H "Authorization: Bearer <TOKEN>" -H 'Content-Type: application/json' \
  -d '{
    "order":{
      "status":"pending",
      "order_items_attributes":[
        {"product_id":1,"quantity":2},
        {"product_id":2,"quantity":1,"unit_price":9.50}
      ]
    }
  }'
```

## Production

- Set `DATABASE_URL` and `JWT_SECRET`.
- Optional Procfile: `web: bundle exec rails server -p ${PORT:-3000}`

## ER Diagram (ASCII)

```
User (id, email, password_digest, name)
  |--< Restaurant (id, name, address, owner_id -> users.id)
  |
  |--< Order (id, user_id -> users.id, total, status)
            |--< OrderItem (id, order_id -> orders.id, product_id -> products.id, quantity, unit_price)

Restaurant (id) --< Product (id, restaurant_id -> restaurants.id)
```

To generate with rails-erd:

```bash
# Gemfile (development)
gem 'rails-erd'
bundle install
bundle exec erd
```
