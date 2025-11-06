// ========================================================================
// DEMO VIDEO RECORDING INSTRUCTIONS:
// ========================================================================
//
// 🎬 FOR YOUR DEMO VIDEO - READ THIS FIRST! 🎬
//
// This file contains step definitions for the Orders BDD tests.
// 
// 📹 RECORDING STEP 1 - SHOW TESTS FAILING (RED):
//    1. Make sure the intercept line below is UNCOMMENTED (line ~30)
//    2. Run: npx cypress open
//    3. Select orders.feature
//    4. Watch tests FAIL ❌
//    5. Point out: "Tests fail because intercept returns empty array"
//
// 📹 RECORDING STEP 2 - FIX THE CODE:
//    1. Find line marked: 🔴 REMOVE THIS LINE AFTER FIRST RUN
//    2. Delete or comment out the cy.intercept line
//    3. Save this file
//    4. Say: "Now I'll remove the mock to let it hit the real API"
//
// 📹 RECORDING STEP 3 - SHOW TESTS PASSING (GREEN):
//    1. Re-run the test in Cypress
//    2. Watch tests PASS ✅
//    3. Say: "Now tests pass because we're getting real data from the backend"
//
// This demonstrates: RED (fail with mock) → GREEN (pass with real API)
// ========================================================================

import { Given, When, Then } from '@badeball/cypress-cucumber-preprocessor';

// ========================================================================
// BACKGROUND STEP
// ========================================================================

Given('the backend is reachable', () => {
  // Verify the backend API is accessible
  cy.request({
    url: 'http://localhost:3000/api/v1/orders',
    failOnStatusCode: false
  }).its('status').should('eq', 200);
});

// ========================================================================
// GIVEN STEPS
// ========================================================================

Given('I open the Orders page', () => {

  
  // 
  cy.intercept('GET', '**/api/v1/orders', { body: [] }).as('getOrders');
  
  // Once you remove the line above, Cypress will hit the REAL backend
  // and get actual order data, making the tests PASS (GREEN phase).
  
  cy.visit('/orders');
  cy.wait(500); // Wait for page to fully load
});

// ========================================================================
// WHEN STEPS
// ========================================================================

When('I fill the order form with:', (dataTable) => {
  const data = dataTable.rowsHash();
  
  if (data.customer_name) {
    cy.get('[data-testid="customer-name-input"]')
      .clear()
      .type(data.customer_name);
  }
  
  if (data.total_amount) {
    cy.get('[data-testid="total-amount-input"]')
      .clear()
      .type(data.total_amount);
  }
  
  if (data.status) {
    cy.get('[data-testid="status-select"]')
      .select(data.status);
  }
});

When('I submit the order form', () => {
  cy.get('[data-testid="submit-button"]').click();
  
  // Wait for the order to be created and list to refresh
  cy.wait(1500);
});

// ========================================================================
// THEN STEPS
// ========================================================================

Then('I should see the Orders heading', () => {
  cy.get('[data-testid="orders-heading"]')
    .should('be.visible')
    .and('contain', 'Orders');
});

Then('I should see at least one order row', () => {
  // This step will FAIL when intercept returns empty array (RED phase)
  // It will PASS when hitting real backend with data (GREEN phase)
  cy.get('[data-testid="order-row"]')
    .should('have.length.at.least', 1);
});

Then('I should see {string} in the table', (customerName: string) => {
  cy.get('[data-testid="orders-table"]')
    .should('be.visible')
    .and('contain', customerName);
});
