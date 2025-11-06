# 🎬 DEMO VIDEO RECORDING INSTRUCTIONS

## Overview

This guide will help you record a perfect demo video showing the **RED → GREEN** workflow of Test-Driven Development (TDD) using Cypress + Cucumber BDD tests.

## 📋 Pre-Recording Checklist

Before you start recording:

- [ ] Rails backend is running: `rails s` (should show orders at http://localhost:3000/api/v1/orders)
- [ ] Frontend is running: `cd frontend && npm run dev` (should be at http://localhost:5173)
- [ ] Database has seed data: `rails db:seed` (should have at least 5 orders)
- [ ] The intercept line in `cypress/e2e/orders.steps.ts` is **UNCOMMENTED** (line ~62)

## 🎥 Recording Script

### Part 1: Introduction (30 seconds)

**What to say:**

> "Hello! Today I'm demonstrating Behavior-Driven Development with Cypress and Cucumber. I'll show you how we use the RED-GREEN-REFACTOR cycle to ensure our tests fail first, then pass after fixing the code."

**What to show:**

- Show your project structure in VS Code
- Show `frontend/cypress/e2e/orders.feature` file
- Highlight the two scenarios

### Part 2: Show the Test Files (1 minute)

**What to say:**

> "Here's my feature file written in Gherkin syntax. It describes two scenarios: viewing orders and creating a new order. Let me show you the step definitions."

**What to show:**

1. Open `cypress/e2e/orders.feature`
2. Read through the scenarios
3. Open `cypress/e2e/orders.steps.ts`
4. **Point to line 62** where the intercept is:
   ```typescript
   cy.intercept("GET", "**/api/v1/orders", { body: [] }).as("getOrders");
   ```
5. Say: "This intercept will force the test to fail by returning an empty array"

### Part 3: Run Tests - RED Phase (2 minutes)

**What to say:**

> "Now let's run Cypress and watch the tests fail. This is the RED phase."

**What to do:**

1. Open terminal
2. Run: `npx cypress open`
3. Click on "E2E Testing"
4. Select Chrome browser
5. Click on `orders.feature`

**What to show:**

- The test starts running
- **First scenario FAILS** ❌ with error like:
  ```
  expected to find element `[data-testid="order-row"]`, but never found it
  ```
- Show the Cypress UI with the red X marks
- Click on the failed assertion to show the error details

**What to say:**

> "As you can see, the test fails because our intercept returns an empty array, so there are no order rows to display. This is exactly what we wanted - a failing test first."

### Part 4: Fix the Code (1 minute)

**What to say:**

> "Now I'll fix the issue by removing the mock intercept so the test can hit the real API."

**What to do:**

1. Keep Cypress open and visible
2. Switch to VS Code
3. Open `cypress/e2e/orders.steps.ts`
4. **Find line 62** with the intercept
5. **Delete the entire line** (or comment it out with //)
6. Save the file (Cmd+S / Ctrl+S)

**What to show:**

- Clearly show the line being deleted/commented
- Show the save indicator

**What to say:**

> "I've removed the intercept. Now Cypress will make real API calls to our Rails backend."

### Part 5: Run Tests Again - GREEN Phase (2 minutes)

**What to say:**

> "Let's re-run the tests and watch them pass. This is the GREEN phase."

**What to do:**

1. Switch back to Cypress
2. Click the "Rerun all specs" button (circular arrow icon)
3. Watch the tests run

**What to show:**

- **All tests PASS** ✅ with green checkmarks
- Show each step completing successfully:
  - Backend is reachable ✓
  - Opens orders page ✓
  - Sees orders heading ✓
  - Sees at least one order row ✓
  - Fills form ✓
  - Submits form ✓
  - New order appears in table ✓

**What to say:**

> "Perfect! All tests are passing now. The first scenario shows our existing orders from the database, and the second scenario successfully creates a new order and verifies it appears in the table."

### Part 6: Show the UI (1 minute)

**What to say:**

> "Let me quickly show you the actual application running."

**What to do:**

1. Open browser to http://localhost:5173
2. Show the orders table with data
3. Fill out the create order form
4. Submit and show the new order appearing

**What to say:**

> "Here's our Orders Management application. You can see the list of orders and the form to create new ones. Everything is working as expected."

### Part 7: Conclusion (30 seconds)

**What to say:**

> "This demonstrates the power of BDD and the RED-GREEN-REFACTOR workflow. By writing tests that fail first, we ensure they're actually testing something. Then we make the minimum changes needed to make them pass. Thank you for watching!"

**What to show:**

- Show the test results one more time
- Maybe show the project structure

## 📝 Key Points to Emphasize

1. **RED Phase**: "Tests should fail first to prove they work"
2. **Intercept**: "We use cy.intercept to mock API responses for testing"
3. **GREEN Phase**: "After fixing, tests pass with real data"
4. **BDD**: "Gherkin syntax makes tests readable by non-technical stakeholders"
5. **Data-driven**: "We use data tables to make tests flexible"

## ⚡ Quick Reference

### Commands to Run

```bash
# Terminal 1 - Backend
cd /Users/aboubacarelhacen/Downloads/odev3/myapp
rails s

# Terminal 2 - Frontend
cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
npm run dev

# Terminal 3 - Cypress
cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
npx cypress open
```

### Files to Show

1. `cypress/e2e/orders.feature` - Feature file
2. `cypress/e2e/orders.steps.ts` - Step definitions
3. `src/pages/OrdersPage.tsx` - React component (optional)

### Line to Delete

**File:** `cypress/e2e/orders.steps.ts`  
**Line:** ~62  
**Code to remove:**

```typescript
cy.intercept("GET", "**/api/v1/orders", { body: [] }).as("getOrders");
```

## 🎯 Expected Timeline

- Introduction: 0:00 - 0:30
- Show test files: 0:30 - 1:30
- RED phase (fail): 1:30 - 3:30
- Fix the code: 3:30 - 4:30
- GREEN phase (pass): 4:30 - 6:30
- Show UI: 6:30 - 7:30
- Conclusion: 7:30 - 8:00

**Total: ~8 minutes**

## 🔧 Troubleshooting

### If backend isn't responding:

```bash
rails db:migrate
rails db:seed
rails s
```

### If frontend shows errors:

```bash
cd frontend
npm install
npm run dev
```

### If tests pass on first run:

- Make sure the intercept line is **uncommented**
- Restart Cypress
- Clear browser cache in Cypress (Settings → Clear All Data)

### If tests fail on second run:

- Make sure you **deleted the intercept line**
- Make sure backend is running and has data
- Check `rails db:seed` was run

## ✅ Success Criteria

Your demo is successful when:

1. ✅ First run shows failing tests (RED)
2. ✅ You clearly show the intercept line
3. ✅ You delete/comment the intercept line
4. ✅ Second run shows passing tests (GREEN)
5. ✅ Both scenarios pass completely
6. ✅ Video shows the UI working
7. ✅ Explanation is clear and confident

## 🎉 You're Ready!

Follow this guide and you'll have a perfect demo video showing:

- Professional BDD testing practices
- RED-GREEN-REFACTOR workflow
- Cypress + Cucumber integration
- Full-stack development skills

**Good luck with your recording!** 🚀
