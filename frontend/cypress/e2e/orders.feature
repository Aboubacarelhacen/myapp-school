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
