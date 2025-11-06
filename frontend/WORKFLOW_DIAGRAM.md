# 🎬 RED → GREEN Workflow Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                 │
│               DEMO VIDEO RECORDING WORKFLOW                     │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  PHASE 1: SETUP (Before Recording)                           ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   Terminal 1          Terminal 2           Terminal 3
   ┌─────────┐        ┌──────────┐         ┌─────────┐
   │ rails s │        │ npm run  │         │ Cypress │
   │         │        │   dev    │         │  Ready  │
   └─────────┘        └──────────┘         └─────────┘
       ↓                   ↓                     ↓
   Backend API         Frontend UI          Test Runner
   localhost:3000      localhost:5173       Ready to run


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  PHASE 2: RED (Tests Fail) ❌                                ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   ┌──────────────────────────────────────────────────────────┐
   │  orders.steps.ts (LINE 62)                              │
   │                                                          │
   │  cy.intercept('GET', '**/api/v1/orders',                │
   │               { body: [] })  ← INTERCEPT ACTIVE         │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Frontend makes request: GET /api/v1/orders             │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Intercept catches it and returns: []  (empty array)    │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Table has NO rows                                       │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Test expects: at least 1 row                           │
   └──────────────────────────────────────────────────────────┘
                           ↓
                    ❌ TEST FAILS ❌
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Error: Expected to find element                        │
   │  `[data-testid="order-row"]`, but never found it       │
   └──────────────────────────────────────────────────────────┘


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  PHASE 3: FIX (Remove Intercept) 🔧                          ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   ┌──────────────────────────────────────────────────────────┐
   │  BEFORE (Line 62):                                      │
   │  cy.intercept('GET', '**/api/v1/orders',                │
   │               { body: [] })                             │
   └──────────────────────────────────────────────────────────┘
                           ↓
                    DELETE THIS LINE
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  AFTER (Line 62):                                       │
   │  [line deleted or commented]                            │
   └──────────────────────────────────────────────────────────┘
                           ↓
                    SAVE THE FILE
                           ↓
                    READY FOR RERUN


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  PHASE 4: GREEN (Tests Pass) ✅                              ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   ┌──────────────────────────────────────────────────────────┐
   │  orders.steps.ts (LINE 62)                              │
   │                                                          │
   │  // [intercept removed] ← NO INTERCEPT                  │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Frontend makes request: GET /api/v1/orders             │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Request goes to REAL backend API                       │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Backend returns: [                                     │
   │    {id: 1, customer_name: "John", ...},                │
   │    {id: 2, customer_name: "Jane", ...},                │
   │    ... 5 orders total                                   │
   │  ]                                                       │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Table displays 5 rows                                  │
   └──────────────────────────────────────────────────────────┘
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  Test expects: at least 1 row                           │
   └──────────────────────────────────────────────────────────┘
                           ↓
                    ✅ TEST PASSES ✅
                           ↓
   ┌──────────────────────────────────────────────────────────┐
   │  All steps show green checkmarks:                       │
   │  ✓ Backend is reachable                                │
   │  ✓ Opens Orders page                                   │
   │  ✓ Sees Orders heading                                 │
   │  ✓ Sees at least one order row                         │
   │  ✓ Fills form                                          │
   │  ✓ Submits form                                        │
   │  ✓ Sees new order in table                             │
   └──────────────────────────────────────────────────────────┘


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  COMPARISON: RED vs GREEN                                    ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   RED PHASE (Intercept ON)         GREEN PHASE (Intercept OFF)
   ━━━━━━━━━━━━━━━━━━━━━━━          ━━━━━━━━━━━━━━━━━━━━━━━━━━

   API Request                       API Request
       ↓                                 ↓
   cy.intercept catches              Real backend receives
       ↓                                 ↓
   Returns []                        Returns [5 orders]
       ↓                                 ↓
   Table shows 0 rows                Table shows 5 rows
       ↓                                 ↓
   Expect ≥ 1 row                    Expect ≥ 1 row
       ↓                                 ↓
   ❌ FAILS                          ✅ PASSES


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  FILE STRUCTURE                                              ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   frontend/
   ├── cypress/
   │   ├── e2e/
   │   │   ├── orders.feature        ← Gherkin scenarios
   │   │   └── orders.steps.ts       ← Step definitions (LINE 62!)
   │   └── support/
   │       └── commands.ts
   ├── src/
   │   └── pages/
   │       └── OrdersPage.tsx        ← Has data-testid attributes
   │
   ├── DEMO_VIDEO_INSTRUCTIONS.md    ← Full recording guide
   ├── PRE_DEMO_CHECKLIST.md         ← Pre-flight checklist
   ├── RECORDING_SCRIPT.md           ← Quick reference
   └── DEMO_SETUP_SUMMARY.md         ← This summary


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  QUICK COMMANDS                                              ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   Start Backend:    rails s
   Start Frontend:   npm run dev
   Open Cypress:     npx cypress open

   Edit file:        frontend/cypress/e2e/orders.steps.ts
   Delete line:      Line 62 (the cy.intercept)


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  SUCCESS INDICATORS                                          ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   RED Phase ❌                      GREEN Phase ✅

   • Red X marks in Cypress         • Green checkmarks
   • Error message visible          • No errors
   • "Never found it" text          • All steps pass
   • Tests fail quickly             • Tests run smoothly
   • Shows 0 order rows             • Shows 5+ order rows


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  RECORDING TIMELINE                                          ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   0:00 - 0:30  │  Introduction
   0:30 - 1:30  │  Show feature & step files
   1:30 - 3:30  │  Run tests (RED phase)
   3:30 - 4:30  │  Fix the code (delete line)
   4:30 - 6:30  │  Re-run tests (GREEN phase)
   6:30 - 7:30  │  Show UI working
   7:30 - 8:00  │  Conclusion
   ─────────────┼─────────────────────────────
   TOTAL: ~8 minutes


┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  THE ONE LINE THAT MATTERS                                   ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

   File: frontend/cypress/e2e/orders.steps.ts
   Line: 62

   DELETE THIS:
   ┌────────────────────────────────────────────────────────┐
   │ cy.intercept('GET', '**/api/v1/orders',                │
   │              { body: [] }).as('getOrders');            │
   └────────────────────────────────────────────────────────┘

   Result: Tests go from ❌ to ✅


🎉 YOU'RE READY TO RECORD! 🎉
```
