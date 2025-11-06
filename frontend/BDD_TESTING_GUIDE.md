# BDD Testing Guide - Red → Green Workflow

This document explains the BDD (Behavior-Driven Development) testing workflow using Cypress and Cucumber.

## 🎯 Red → Green → Refactor Cycle

### Phase 1: RED - Make the Test Fail

The first step in TDD/BDD is to write a failing test. This ensures:

1. The test is actually running
2. The test fails for the right reason
3. You understand what needs to be built

#### How to Force a Failing Test

In `cypress/e2e/orders.steps.ts`, uncomment the intercept line:

```typescript
Given("I open the Orders page", () => {
  // UNCOMMENT THIS LINE TO SEE THE TEST FAIL (RED PHASE)
  cy.intercept("GET", "**/api/v1/orders", { body: [] }).as("getOrders");

  cy.visit("/orders");
  cy.wait(500);
});
```

**What happens:**

- Cypress intercepts the API call
- Returns an empty array instead of real data
- The test expecting "at least one order row" fails
- ❌ Test turns RED

**Run the test:**

```bash
npx cypress open
```

Select the `orders.feature` file and watch it fail!

### Phase 2: GREEN - Make the Test Pass

Remove the intercept to let the test hit the real backend:

```typescript
Given("I open the Orders page", () => {
  // Intercept removed - hits real backend
  cy.visit("/orders");
  cy.wait(500);
});
```

**What happens:**

- Frontend calls the real Rails API at `http://localhost:3000/api/v1/orders`
- Backend returns actual order data from the database
- Table displays orders
- ✅ Test turns GREEN

### Phase 3: REFACTOR - Improve the Code

Once tests pass, refactor:

- Clean up code
- Improve performance
- Enhance UX
- Add error handling

Tests ensure nothing breaks during refactoring.

## 🧪 Test Scenarios

### Scenario 1: View Orders List

```gherkin
Scenario: User sees orders list
  Given the backend is reachable
  When I open the Orders page
  Then I should see the Orders heading
  And I should see at least one order row
```

**Step Definitions:**

```typescript
Given("the backend is reachable", () => {
  cy.request("http://localhost:3000/api/v1/orders").its("status").should("eq", 200);
});

Given("I open the Orders page", () => {
  cy.visit("/orders");
  cy.wait(500);
});

Then("I should see the Orders heading", () => {
  cy.get('[data-testid="orders-heading"]').should("be.visible").and("contain", "Orders");
});

Then("I should see at least one order row", () => {
  cy.get('[data-testid="order-row"]').should("have.length.at.least", 1);
});
```

### Scenario 2: Create New Order

```gherkin
Scenario: User adds a new order and sees it in the list
  Given I open the Orders page
  When I fill the order form with:
    | customer_name | Test Customer |
    | total_amount  | 199.99        |
    | status        | pending       |
  And I submit the order form
  Then I should see "Test Customer" in the table
```

**Step Definitions:**

```typescript
When("I fill the order form with:", (dataTable) => {
  const data = dataTable.rowsHash();

  if (data.customer_name) {
    cy.get('[data-testid="customer-name-input"]').clear().type(data.customer_name);
  }

  if (data.total_amount) {
    cy.get('[data-testid="total-amount-input"]').clear().type(data.total_amount);
  }

  if (data.status) {
    cy.get('[data-testid="status-select"]').select(data.status);
  }
});

When("I submit the order form", () => {
  cy.get('[data-testid="submit-button"]').click();
  cy.wait(1000); // Wait for order creation and list refresh
});

Then("I should see {string} in the table", (customerName: string) => {
  cy.get('[data-testid="orders-table"]').should("be.visible").and("contain", customerName);
});
```

## 🛠️ Advanced Testing Techniques

### 1. Using Intercepts for Isolated Tests

Test different scenarios by mocking API responses:

```typescript
// Test empty state
cy.intercept("GET", "**/api/v1/orders", { body: [] });

// Test error handling
cy.intercept("GET", "**/api/v1/orders", {
  statusCode: 500,
  body: { error: "Internal Server Error" },
});

// Test loading state
cy.intercept("GET", "**/api/v1/orders", (req) => {
  req.reply({ delay: 3000, body: mockOrders });
});
```

### 2. Custom Commands

Create reusable commands in `cypress/support/commands.ts`:

```typescript
Cypress.Commands.add("createOrder", (order) => {
  return cy.request({
    method: "POST",
    url: "http://localhost:3000/api/v1/orders",
    body: order,
  });
});

// Usage in tests:
cy.createOrder({
  customer_name: "Test User",
  total_amount: 99.99,
  status: "pending",
});
```

### 3. Testing Validation

```typescript
Scenario("User sees validation errors", () => {
  cy.visit("/orders");

  // Try to submit without filling form
  cy.get('[data-testid="submit-button"]').click();

  // Should see validation messages
  cy.contains("Customer name is required").should("be.visible");
  cy.contains("Total amount must be greater than 0").should("be.visible");
});
```

## 📊 Running Tests

### Interactive Mode (Recommended for Development)

```bash
npx cypress open
```

Benefits:

- Watch tests run in real browser
- See visual feedback
- Debug easily
- Time travel through test steps

### Headless Mode (CI/CD)

```bash
npx cypress run
```

Benefits:

- Faster execution
- Runs in background
- Generates videos/screenshots
- Perfect for CI/CD pipelines

### Run Specific Test

```bash
npx cypress run --spec "cypress/e2e/orders.feature"
```

## 🐛 Debugging Tests

### 1. Use cy.debug()

```typescript
cy.get('[data-testid="orders-table"]')
  .debug() // Pauses here
  .should("contain", "Test Customer");
```

### 2. Check Network Requests

```typescript
cy.intercept("GET", "**/api/v1/orders").as("getOrders");
cy.visit("/orders");
cy.wait("@getOrders").then((interception) => {
  console.log("Response:", interception.response.body);
});
```

### 3. Take Screenshots

```typescript
cy.screenshot("before-submission");
cy.get('[data-testid="submit-button"]').click();
cy.screenshot("after-submission");
```

## ✅ Best Practices

1. **Test User Behavior, Not Implementation**

   - ✅ Good: "User sees order in list"
   - ❌ Bad: "useState sets orders array"

2. **Use data-testid Attributes**

   - Makes tests resilient to UI changes
   - Clear intent in code

3. **Keep Tests Independent**

   - Each test should run in isolation
   - Don't rely on test execution order

4. **Write Descriptive Scenarios**

   - Use Gherkin language
   - Make tests readable by non-technical stakeholders

5. **Test Happy Path First**
   - Ensure core functionality works
   - Then add edge cases and error handling

## 🎬 Demo Workflow

### Step 1: Start Fresh

```bash
cd frontend
npm install
```

### Step 2: Run Failing Test (RED)

1. Uncomment intercept in `orders.steps.ts`
2. Run: `npx cypress open`
3. Watch test fail ❌

### Step 3: Fix the Test (GREEN)

1. Comment out intercept
2. Ensure backend is running
3. Run test again
4. Watch test pass ✅

### Step 4: Refactor & Improve

- Add more test cases
- Improve error handling
- Enhance UX

## 📚 Resources

- [Cypress Documentation](https://docs.cypress.io)
- [Cucumber.js](https://cucumber.io/docs/cucumber/)
- [BDD Best Practices](https://cucumber.io/docs/bdd/)
- [Testing Library Principles](https://testing-library.com/docs/guiding-principles/)

---

Happy Testing! 🚀
