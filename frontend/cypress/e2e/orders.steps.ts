import { Given, When, Then } from '@badeball/cypress-cucumber-preprocessor';

const FRONTEND_BASE = Cypress.env('FRONTEND_BASE') || 'http://127.0.0.1:5173';

Given('the backend is reachable', () => {
  cy.request('http://localhost:3000/api/v1/orders').its('status').should('eq', 200);
});

Given('I open the Orders page', () => {
  // Proactively ensure the dev server is responding, then visit full URL to bypass baseUrl precheck
  cy.request({ url: FRONTEND_BASE, timeout: 20000 }).its('status').should('be.oneOf', [200, 304]);
  cy.visit(`${FRONTEND_BASE}/orders`);
});

When('I fill the order form with:', (dataTable: any) => {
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

When('I submit the order form', () => {
  cy.get('[data-testid="submit-button"]').click();
  cy.wait(2000);
});

Then('I should see the Orders heading', () => {
  cy.get('[data-testid="orders-heading"]').should('be.visible').and('contain', 'Orders');
});

Then('I should see at least one order row', () => {
  cy.get('[data-testid="order-row"]').should('have.length.at.least', 1);
});

Then('I should see {string} in the table', (customerName: string) => {
  cy.get('[data-testid="orders-table"]').should('be.visible').and('contain', customerName);
});
