# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Orders", type: :request do
  it "creates an order with items" do
    # Setup data
    user = User.create!(email: "buyer@example.com", name: "Buyer", password: "password", password_confirmation: "password")
    owner = User.create!(email: "owner@example.com", name: "Owner", password: "password", password_confirmation: "password")
    restaurant = Restaurant.create!(name: "Testaurant", address: "123 Test Way", owner: owner)
    product1 = restaurant.products.create!(name: "Item A", description: "A", price: 5.25)
    product2 = restaurant.products.create!(name: "Item B", description: "B", price: 10.00)

    # Login to get token
    post "/login", params: { email: "buyer@example.com", password: "password" }
    token = json["token"]
    expect(token).to be_present

    # Create order
    payload = {
      order: {
        status: "pending",
        order_items_attributes: [
          { product_id: product1.id, quantity: 2 },
          { product_id: product2.id, quantity: 1, unit_price: 9.5 }
        ]
      }
    }

    post "/orders", params: payload, headers: auth_headers(token)
    expect(response).to have_http_status(:created)
    expect(json["total"].to_f).to be_within(0.01).of((2 * 5.25) + 9.5)
    expect(json["order_items"].size).to eq(2)
  end
end
