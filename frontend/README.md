# Orders Management - Frontend

A React + TypeScript frontend application for managing customer orders, built with Vite and tested with Cypress + Cucumber BDD.

## 🚀 Features

- **View Orders**: Display a list of all customer orders in a clean, responsive table
- **Create Orders**: Add new orders with customer name, amount, and status
- **Form Validation**: Client-side validation ensuring data integrity
- **Loading States**: Visual feedback during API operations
- **Error Handling**: User-friendly error messages
- **Responsive Design**: Beautiful UI built with Tailwind CSS

## 📋 Prerequisites

- Node.js (v18 or higher)
- npm or yarn
- Running Rails backend on `http://localhost:3000`

## 🛠️ Setup Instructions

### 1. Install Dependencies

```bash
cd frontend
npm install
```

### 2. Configure Environment Variables

Create a `.env` file by copying the example:

```bash
cp .env.example .env
```

The `.env` file should contain:

```env
VITE_BACKEND_BASE_URL=http://localhost:3000
```

### 3. Start the Backend (Rails API)

In a separate terminal, from the project root:

```bash
# Make sure you're in the Rails app directory
cd myapp

# Start the Rails server
rails s
```

The backend should be running at `http://localhost:3000`

### 4. Start the Frontend Development Server

```bash
cd frontend
npm run dev
```

The frontend will be available at `http://localhost:5173`

## 🧪 Running Tests

### Run Cypress in Interactive Mode

```bash
npx cypress open
```

This will open the Cypress Test Runner where you can:

1. Select "E2E Testing"
2. Choose your browser
3. Click on `orders.feature` to run the tests

### Run Cypress in Headless Mode

```bash
npm run cypress:run
```

## 🎯 BDD Test Scenarios

The application includes comprehensive BDD tests using Cucumber:

### Feature: Orders

**Scenario 1: User sees orders list**

- Given the backend is reachable
- When I open the Orders page
- Then I should see the Orders heading
- And I should see at least one order row

**Scenario 2: User adds a new order and sees it in the list**

- Given the backend is reachable
- When I open the Orders page
- And I fill the order form with customer details
- And I submit the order form
- Then I should see the new customer in the table

## 🔴 Red → 🟢 Green Workflow

The tests follow TDD/BDD best practices:

### 1. Red Phase (Test Fails First)

To demonstrate the red phase, you can modify `cypress/e2e/orders.steps.ts` to add an intercept that mocks an empty response:

```typescript
// Add this in the "Given I open the Orders page" step
Given("I open the Orders page", () => {
  // Uncomment to make test fail (RED phase)
  // cy.intercept('GET', '**/api/v1/orders', { body: [] });

  cy.visit("/orders");
  cy.wait(500);
});
```

Uncomment the intercept line to see the test fail (no orders shown).

### 2. Green Phase (Test Passes)

Remove or comment out the intercept to allow real API calls:

```typescript
Given("I open the Orders page", () => {
  // Intercept commented out - hits real backend
  cy.visit("/orders");
  cy.wait(500);
});
```

Now the test passes as it fetches real data from the backend.

## 📁 Project Structure

```
frontend/
├── src/
│   ├── api/
│   │   └── orders.ts          # API client with typed functions
│   ├── pages/
│   │   └── OrdersPage.tsx     # Main orders page component
│   ├── types/
│   │   └── order.ts           # TypeScript interfaces
│   ├── App.tsx                # Root component with routing
│   ├── main.tsx               # Application entry point
│   └── index.css              # Global styles with Tailwind
├── cypress/
│   ├── e2e/
│   │   ├── orders.feature     # BDD feature file
│   │   └── orders.steps.ts    # Step definitions
│   ├── support/
│   │   ├── commands.ts        # Custom Cypress commands
│   │   └── e2e.ts             # Support file
│   └── tsconfig.json          # Cypress TypeScript config
├── cypress.config.ts          # Cypress configuration
├── vite.config.ts             # Vite configuration
├── tailwind.config.js         # Tailwind CSS configuration
├── package.json               # Dependencies and scripts
├── .env.example               # Environment variables template
└── .gitignore                 # Git ignore rules
```

## 🎨 Tech Stack

- **React 18** - UI framework
- **TypeScript** - Type safety
- **Vite** - Build tool and dev server
- **Tailwind CSS** - Styling
- **React Router** - Routing
- **Cypress** - E2E testing
- **Cucumber** - BDD testing framework

## 📝 API Integration

The frontend integrates with the following Rails API endpoints:

### GET /api/v1/orders

Returns an array of orders:

```json
[
  {
    "id": 1,
    "customer_name": "John Doe",
    "total_amount": 150.0,
    "status": "pending",
    "created_at": "2025-11-06T10:30:00Z"
  }
]
```

### POST /api/v1/orders

Creates a new order:

**Request:**

```json
{
  "customer_name": "Jane Smith",
  "total_amount": 299.99,
  "status": "paid"
}
```

**Response:**

```json
{
  "id": 2,
  "customer_name": "Jane Smith",
  "total_amount": 299.99,
  "status": "paid",
  "created_at": "2025-11-06T11:00:00Z"
}
```

## ✨ Features Implemented

### Order Form

- ✅ Customer name input (required)
- ✅ Total amount input (required, must be > 0)
- ✅ Status dropdown (pending/paid/shipped)
- ✅ Client-side validation
- ✅ Form reset after successful submission
- ✅ Success message display

### Order List

- ✅ Responsive table layout
- ✅ Formatted currency display
- ✅ Color-coded status badges
- ✅ Formatted timestamps
- ✅ Loading states
- ✅ Error handling

## 🐛 Troubleshooting

### Backend Connection Issues

If you see "Failed to fetch orders" error:

1. Ensure Rails server is running on `http://localhost:3000`
2. Check that CORS is properly configured in Rails
3. Verify `.env` file has correct `VITE_BACKEND_BASE_URL`

### Cypress Tests Failing

If Cypress tests fail:

1. Make sure both frontend and backend are running
2. Ensure there's at least one order in the database (run `rails db:seed` if needed)
3. Check Cypress baseUrl in `cypress.config.ts` is `http://localhost:5173`

## 📦 Building for Production

```bash
npm run build
```

The built files will be in the `dist/` directory.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests to ensure everything works
5. Submit a pull request

## 📄 License

This project is part of a school assignment.

---

Built with ❤️ using React, TypeScript, and Cypress
