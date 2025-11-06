/// <reference types="cypress" />

// ***********************************************
// This example commands.ts shows you how to
// create various custom commands and overwrite
// existing commands.
//
// For more comprehensive examples of custom
// commands please read more here:
// https://on.cypress.io/custom-commands
// ***********************************************

declare global {
  namespace Cypress {
    interface Chainable {
      /**
       * Custom command to create an order via the API
       * @example cy.createOrder({ customer_name: 'Test', total_amount: 100, status: 'pending' })
       */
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
