# MyApp — Rails 7 API (PostgreSQL, JWT)

API-only Rails 7 app with PostgreSQL, JWT auth, ActiveModelSerializers, and RSpec tests.

## Requirements

- Ruby 3.3.5
- Rails 7.2.x
- PostgreSQL 14+

## Setup (macOS)

```bash
brew update
brew install rbenv postgresql@16
brew services start postgresql@16
rbenv install 3.3.5 && rbenv global 3.3.5
gem install bundler
bundle install
rails db:create db:migrate db:seed
```

Set JWT secret:

```bash
export JWT_SECRET=your_long_random_secret
```

## Run

```bash
rails s
```

## Test

```bash
bundle exec rspec
```

## Auth

- Signup: POST /signup
- Login: POST /login
- Use `Authorization: Bearer <TOKEN>` header for protected endpoints.

## Endpoints

- Users: POST /signup
- Auth: POST /login
- Restaurants: GET /restaurants, GET /restaurants/:id, POST /restaurants, PATCH/PUT /restaurants/:id, DELETE /restaurants/:id
- Products: GET /products, GET /products/:id, nested GET/POST under /restaurants/:restaurant_id/products
- Orders: GET /orders, GET /orders/:id, POST /orders, PATCH/PUT /orders/:id, DELETE /orders/:id
- OrderItems: nested GET/POST/DELETE under /orders/:order_id/order_items

## Example curl

Signup:

```bash
curl -X POST http://localhost:3000/signup \
  -H 'Content-Type: application/json' \
  -d '{"user":{"email":"me@example.com","name":"Me","password":"password","password_confirmation":"password"}}'
```

Login:

```bash
curl -X POST http://localhost:3000/login \
  -H 'Content-Type: application/json' \
  -d '{"email":"me@example.com","password":"password"}'
```

Create Restaurant:

```bash
curl -X POST http://localhost:3000/restaurants \
  -H "Authorization: Bearer <TOKEN>" -H 'Content-Type: application/json' \
  -d '{"restaurant":{"name":"My Place","address":"10 Street"}}'
```

List Products for a Restaurant:

```bash
curl http://localhost:3000/restaurants/1/products
```

Create Order with items:

```bash
curl -X POST http://localhost:3000/orders \
  -H "Authorization: Bearer <TOKEN>" -H 'Content-Type: application/json' \
  -d '{
    "order":{
      "status":"pending",
      "order_items_attributes":[
        {"product_id":1,"quantity":2},
        {"product_id":2,"quantity":1,"unit_price":9.50}
      ]
    }
  }'
```

## Production

- Set `DATABASE_URL` and `JWT_SECRET`.
- Optional Procfile: `web: bundle exec rails server -p ${PORT:-3000}`

## ER Diagram (ASCII)

```
User (id, email, password_digest, name)
  |--< Restaurant (id, name, address, owner_id -> users.id)
  |
  |--< Order (id, user_id -> users.id, total, status)
            |--< OrderItem (id, order_id -> orders.id, product_id -> products.id, quantity, unit_price)

Restaurant (id) --< Product (id, restaurant_id -> restaurants.id)
```

To generate with rails-erd:

```bash
# Gemfile (development)
gem 'rails-erd'
bundle install
bundle exec erd
```
