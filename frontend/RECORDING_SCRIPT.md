# 🎬 DEMO RECORDING - QUICK REFERENCE CARD

**Print this and keep it next to you while recording!**

---

## 📋 BEFORE YOU START

✅ Backend running: `rails s`  
✅ Frontend running: `npm run dev`  
✅ Intercept line is UNCOMMENTED in orders.steps.ts (line 62)  
✅ Database has seed data

---

## 🎙️ NARRATION SCRIPT

### INTRO (30 sec)

> "Hi! I'm demonstrating BDD with Cypress and Cucumber. I'll show the RED-GREEN-REFACTOR workflow where tests fail first, then pass after fixing."

### SHOW FILES (1 min)

> "Here's my feature file in Gherkin syntax describing two scenarios. And here are the step definitions. Notice this intercept on line 62 - it will force a failure."

### RUN - RED (2 min)

> "Let's run Cypress and watch it fail - the RED phase."

**DO:** Run `npx cypress open`, select `orders.feature`

> "It fails because the intercept returns an empty array. Perfect - that's what we want."

### FIX CODE (1 min)

> "Now I'll remove the mock so it hits the real API."

**DO:** Delete line 62 in orders.steps.ts, save

### RUN - GREEN (2 min)

> "Let's re-run and watch them pass - the GREEN phase."

**DO:** Click rerun in Cypress

> "All green! The tests now get real data from the backend."

### SHOW UI (1 min)

> "Here's the actual application working."

**DO:** Show http://localhost:5173, create an order

### OUTRO (30 sec)

> "This demonstrates RED-GREEN-REFACTOR. Tests fail first to prove they work, then pass with the fix. Thanks!"

---

## 🎯 KEY LINES TO DELETE

**File:** `cypress/e2e/orders.steps.ts`  
**Line:** 62  
**What to delete:**

```typescript
cy.intercept("GET", "**/api/v1/orders", { body: [] }).as("getOrders");
```

---

## ⚡ COMMANDS

```bash
# Run Cypress
npx cypress open

# If something breaks, restart backend:
rails s

# If something breaks, restart frontend:
npm run dev
```

---

## ✅ SUCCESS = YOU SEE:

### First Run (RED):

- ❌ Red X on "I should see at least one order row"
- Error: "Expected to find element but never found it"

### Second Run (GREEN):

- ✅ All steps have green checkmarks
- Both scenarios pass completely

---

## 💡 TIPS

- **Speak slowly and clearly**
- **Point with mouse** when explaining code
- **Pause for 2 seconds** after each major action
- **Smile!** You're demonstrating expertise
- **If you mess up** - just start that section again

---

## 🚨 IF TESTS PASS ON FIRST RUN:

The intercept line is commented or deleted!

**Fix:** Uncomment line 62 in orders.steps.ts

---

## 🚨 IF TESTS FAIL ON SECOND RUN:

The intercept line is still there!

**Fix:** Make sure you deleted line 62

---

## 📱 EMERGENCY CONTACTS

If totally stuck:

- Check `DEMO_VIDEO_INSTRUCTIONS.md` for full guide
- Check `PRE_DEMO_CHECKLIST.md` for troubleshooting

---

**YOU'VE GOT THIS! 🎉**

Recording time: ~8 minutes total
