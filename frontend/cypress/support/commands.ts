/// <reference types="cypress" />

declare global {
  namespace Cypress {
    interface Chainable {
      createOrder(order: { customer_name: string; total_amount: number; status: string }): Chainable<any>;
    }
  }
}

Cypress.Commands.add('createOrder', (order) => {
  return cy.request({
    method: 'POST',
    url: 'http://localhost:3000/api/v1/orders',
    body: order,
  });
});

export {};
