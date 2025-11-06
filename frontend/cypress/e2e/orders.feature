# ========================================================================
# DEMO VIDEO RECORDING INSTRUCTIONS:
# ========================================================================
# 
# STEP 1 - FIRST RUN (RED/FAIL):
#   1. Run: npx cypress open
#   2. Select this feature file (orders.feature)
#   3. Watch the tests FAIL ❌
#   4. Show the failure in Cypress UI (red indicators)
#   5. The test will fail because of the intercept in orders.steps.ts
#
# STEP 2 - FIX THE CODE:
#   1. Open: cypress/e2e/orders.steps.ts
#   2. Find the line marked: // 🔴 REMOVE THIS LINE AFTER FIRST RUN
#   3. Delete (or comment out) that cy.intercept line
#   4. Save the file
#
# STEP 3 - SECOND RUN (GREEN/PASS):
#   1. Re-run the same test in Cypress
#   2. Watch the tests PASS ✅
#   3. Show the green checkmarks
#   4. Celebrate! 🎉
#
# This demonstrates the TDD/BDD workflow: Red → Green → Refactor
# ========================================================================

Feature: Orders
  As a user
  I want to manage orders
  So that I can view and create customer orders

  Background:
    Given the backend is reachable

  Scenario: User sees orders list
    Given I open the Orders page
    Then I should see the Orders heading
    And I should see at least one order row

  Scenario: User adds a new order and sees it in the list
    Given I open the Orders page
    When I fill the order form with:
      | customer_name | Test Customer |
      | total_amount  | 199.99        |
      | status        | pending       |
    And I submit the order form
    Then I should see "Test Customer" in the table
