# Clear existing data
OrderItem.delete_all
Order.delete_all
Product.delete_all
Restaurant.delete_all
User.delete_all

# Users
u1 = User.create!(email: "alice@example.com", name: "Alice", password: "password", password_confirmation: "password")
u2 = User.create!(email: "bob@example.com", name: "Bob", password: "password", password_confirmation: "password")

# Restaurants
r1 = Restaurant.create!(name: "Pasta Palace", address: "123 Main St", owner: u1)
r2 = Restaurant.create!(name: "Sushi Spot", address: "456 Ocean Ave", owner: u2)

# Products
p1 = r1.products.create!(name: "Spaghetti Bolognese", description: "Rich meat sauce", price: 12.50)
p2 = r1.products.create!(name: "Fettuccine Alfredo", description: "Creamy sauce", price: 11.00)
p3 = r2.products.create!(name: "California Roll", description: "Crab and avocado", price: 8.75)
p4 = r2.products.create!(name: "Salmon Nigiri", description: "Fresh salmon", price: 3.50)

# Orders with items
o1 = u1.orders.create!(status: "pending", total: 0, customer_name: "John Doe")
o1.order_items.create!(product: p3, quantity: 2, unit_price: p3.price)
o1.order_items.create!(product: p4, quantity: 4, unit_price: p4.price)
o1.recalculate_total!

o2 = u2.orders.create!(status: "paid", total: 0, customer_name: "Jane Smith")
o2.order_items.create!(product: p1, quantity: 1, unit_price: p1.price)
o2.order_items.create!(product: p2, quantity: 2, unit_price: p2.price)
o2.recalculate_total!

o3 = Order.create!(status: "shipped", total: 150.75, customer_name: "Alice Johnson")
o4 = Order.create!(status: "pending", total: 89.99, customer_name: "Bob Williams")
o5 = Order.create!(status: "paid", total: 250.00, customer_name: "Charlie Brown")

puts "Seeded: #{User.count} users, #{Restaurant.count} restaurants, #{Product.count} products, #{Order.count} orders."
