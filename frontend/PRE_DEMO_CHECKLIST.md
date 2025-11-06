# ✅ Pre-Demo Verification Checklist

Run through this checklist before recording your demo video to ensure everything works perfectly.

## 1. Backend Verification

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp

# Check Rails server is running
curl http://localhost:3000/api/v1/orders
```

**Expected:** Should return JSON array with orders

**If fails:**

```bash
# Restart backend
pkill -9 -f 'rails s'
rails db:migrate
rails db:seed
rails s
```

## 2. Frontend Verification

```bash
# Open in browser
open http://localhost:5173
```

**Expected:**

- ✅ Orders page loads
- ✅ Table shows existing orders
- ✅ Form is visible

**If fails:**

```bash
cd frontend
npm install
npm run dev
```

## 3. Cypress Setup Verification

### Step A: Verify intercept line is UNCOMMENTED

```bash
cd frontend
grep -n "cy.intercept" cypress/e2e/orders.steps.ts
```

**Expected output:**

```
62:  cy.intercept('GET', '**/api/v1/orders', { body: [] }).as('getOrders');
```

**Action needed:**

- ✅ Line should be **UNCOMMENTED** (no // at the start)
- ❌ If commented, remove the // before recording

### Step B: Test RED phase (should fail)

```bash
cd frontend
npx cypress run --spec "cypress/e2e/orders.feature"
```

**Expected:** Tests should FAIL ❌

**Look for:**

```
AssertionError: Timed out retrying after 4000ms: Expected to find element: `[data-testid="order-row"]`, but never found it.
```

### Step C: Verify you can fix it

1. Open `cypress/e2e/orders.steps.ts`
2. Comment out line 62:
   ```typescript
   // cy.intercept('GET', '**/api/v1/orders', { body: [] }).as('getOrders');
   ```
3. Run tests again:
   ```bash
   npx cypress run --spec "cypress/e2e/orders.feature"
   ```

**Expected:** Tests should PASS ✅

### Step D: Reset for recording

**IMPORTANT:** Uncomment the intercept line again before recording!

```typescript
cy.intercept("GET", "**/api/v1/orders", { body: [] }).as("getOrders");
```

## 4. Database Verification

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp
rails console
```

In console:

```ruby
Order.count
# Should be >= 5

Order.all.pluck(:customer_name)
# Should show names like "John Doe", "Jane Smith", etc.

exit
```

## 5. Test All Selectors

Open Cypress and manually verify each selector works:

```bash
cd frontend
npx cypress open
```

In Cypress Test Runner:

1. Select `orders.feature`
2. After it fails, use Selector Playground to verify:
   - ✅ `[data-testid="orders-heading"]` exists
   - ✅ `[data-testid="customer-name-input"]` exists
   - ✅ `[data-testid="total-amount-input"]` exists
   - ✅ `[data-testid="status-select"]` exists
   - ✅ `[data-testid="submit-button"]` exists
   - ✅ `[data-testid="orders-table"]` exists

## 6. Final Pre-Recording Checklist

- [ ] Backend running at http://localhost:3000
- [ ] Frontend running at http://localhost:5173
- [ ] Database has seed data (at least 5 orders)
- [ ] Intercept line in orders.steps.ts is **UNCOMMENTED**
- [ ] Cypress opens successfully
- [ ] Tests FAIL when you run them (RED phase confirmed)
- [ ] You know which line to delete (line 62 in orders.steps.ts)
- [ ] Browser cache is clear
- [ ] Screen recording software is ready
- [ ] Microphone is working
- [ ] You've practiced the narration

## 7. Quick Test Run (Do This Right Before Recording)

### Test the full workflow:

1. **Start recording software**
2. **Terminal 1:**

   ```bash
   cd /Users/aboubacarelhacen/Downloads/odev3/myapp
   rails s
   ```

3. **Terminal 2:**

   ```bash
   cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
   npm run dev
   ```

4. **Terminal 3:**

   ```bash
   cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
   npx cypress open
   ```

5. **Run test → Should FAIL ❌**

6. **Edit file:**

   - Open `cypress/e2e/orders.steps.ts`
   - Delete line 62 (the intercept)
   - Save

7. **Re-run test → Should PASS ✅**

## 8. Recording Equipment Check

- [ ] Screen resolution is set to 1920x1080 or 1280x720
- [ ] Audio levels are good (not too quiet, not clipping)
- [ ] Camera is focused (if showing yourself)
- [ ] Desktop is clean (close unnecessary apps)
- [ ] Notifications are disabled
- [ ] Battery is charged (if laptop)

## 9. Backup Plan

If something goes wrong during recording:

**Issue:** Tests pass on first run
**Solution:**

```bash
# Clear Cypress cache
npx cypress cache clear
# Restart Cypress
npx cypress open
```

**Issue:** Backend returns 500 error
**Solution:**

```bash
rails db:reset
rails db:seed
rails s
```

**Issue:** Frontend shows blank page
**Solution:**

```bash
cd frontend
rm -rf node_modules
npm install
npm run dev
```

## 10. Ready to Record!

If all items are checked, you're ready to record your demo video!

### Final command sequence for recording:

```bash
# Terminal 1
rails s

# Terminal 2
cd frontend && npm run dev

# Terminal 3
cd frontend && npx cypress open
```

Then follow the script in `DEMO_VIDEO_INSTRUCTIONS.md`

---

**Good luck! You've got this! 🎬✨**
