# Git Workflow & Deployment Guide

This guide provides the recommended Git workflow for committing and deploying your Orders Management System.

## 📝 Commit Strategy

Following conventional commits and clear commit messages:

### Initial Setup Commits

```bash
# 1. Backend API endpoint for orders
git add app/controllers/api/v1/orders_controller.rb
git add config/routes.rb
git add db/migrate/*_add_customer_name_to_orders.rb
git add db/migrate/*_change_user_id_to_nullable_in_orders.rb
git add app/models/order.rb
git commit -m "feat(backend): add public API v1 orders endpoint

- Create Api::V1::OrdersController with index and create actions
- Add customer_name field to orders table
- Make user_id nullable for demo orders
- Update Order model with customer_name validation
- Add /api/v1/orders routes for frontend consumption"

# 2. Seed data
git add db/seeds.rb
git commit -m "feat(db): add sample orders with customer names

- Add 5 sample orders for testing
- Include customer names for all orders
- Mix of different statuses (pending, paid, shipped)"

# 3. Frontend foundation
git add frontend/package.json
git add frontend/vite.config.ts
git add frontend/tsconfig.json
git add frontend/tsconfig.node.json
git add frontend/tailwind.config.js
git add frontend/postcss.config.js
git add frontend/index.html
git add frontend/.eslintrc.cjs
git add frontend/.editorconfig
git commit -m "feat(frontend): initialize React + TypeScript + Vite project

- Setup Vite with React 18 and TypeScript
- Configure Tailwind CSS for styling
- Add ESLint and PostCSS configurations
- Setup development environment"

# 4. Frontend types and API client
git add frontend/src/types/order.ts
git add frontend/src/api/orders.ts
git add frontend/src/vite-env.d.ts
git commit -m "feat(frontend): create TypeScript types and API client

- Define Order and CreateOrderInput interfaces
- Implement getOrders() and createOrder() functions
- Configure backend URL via environment variable
- Add proper error handling for API calls"

# 5. React components and pages
git add frontend/src/App.tsx
git add frontend/src/main.tsx
git add frontend/src/index.css
git add frontend/src/pages/OrdersPage.tsx
git commit -m "feat(frontend): implement Orders page with CRUD functionality

- Create OrdersPage component with table and form
- Add order list with formatted display (currency, dates, status badges)
- Implement create order form with validation
- Add loading states and error handling
- Add success messages and form reset
- Style with Tailwind CSS for responsive design"

# 6. Cypress setup
git add frontend/cypress.config.ts
git add frontend/cypress/tsconfig.json
git add frontend/cypress/support/e2e.ts
git add frontend/cypress/support/commands.ts
git commit -m "feat(testing): configure Cypress with Cucumber BDD

- Setup Cypress with @badeball/cypress-cucumber-preprocessor
- Configure esbuild preprocessor for TypeScript
- Add custom commands for order creation
- Set baseUrl to http://localhost:5173"

# 7. BDD tests
git add frontend/cypress/e2e/orders.feature
git add frontend/cypress/e2e/orders.steps.ts
git commit -m "feat(testing): add BDD scenarios for Orders feature

- Scenario 1: User sees orders list
- Scenario 2: User adds new order and sees it in table
- Implement all step definitions with proper selectors
- Add backend reachability check in Background"

# 8. Documentation
git add frontend/README.md
git add frontend/BDD_TESTING_GUIDE.md
git add frontend/.env.example
git add frontend/.gitignore
git commit -m "docs(frontend): add comprehensive documentation

- Create detailed README with setup instructions
- Add BDD Testing Guide explaining Red->Green workflow
- Include .env.example for configuration
- Add .gitignore for Node.js and Cypress artifacts"

# 9. Root documentation update
git add README.md
git add quickstart.sh
git add frontend/setup.sh
git commit -m "docs: update root README and add setup scripts

- Update README with full-stack architecture overview
- Add quickstart.sh for automated setup
- Add frontend/setup.sh for frontend-specific setup
- Document both frontend and backend workflows"

# 10. Final touches
git add .
git commit -m "chore: finalize Orders Management System

- Ensure all dependencies are listed
- Verify all files are properly tracked
- Final review of documentation
- Ready for demo and deployment"
```

## 🚀 Push to GitHub

```bash
# Add remote if not already added
git remote add origin git@github.com:Aboubacarelhacen/myapp-school.git

# Push to main branch
git push -u origin main
```

## 📦 Deployment Checklist

### Backend (Rails API)

- [ ] Ensure all migrations are run: `rails db:migrate`
- [ ] Seed database if needed: `rails db:seed`
- [ ] Set environment variable: `JWT_SECRET`
- [ ] Configure CORS for frontend domain
- [ ] Set Rails environment: `RAILS_ENV=production`

### Frontend (React)

- [ ] Set `VITE_BACKEND_BASE_URL` in production
- [ ] Run build: `npm run build`
- [ ] Test build locally: `npm run preview`
- [ ] Deploy `dist/` folder to hosting service

### Platform-Specific Deployments

#### Heroku (Backend)

```bash
# Create Heroku app
heroku create myapp-orders-api

# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev

# Set environment variables
heroku config:set JWT_SECRET=your_production_secret

# Deploy
git push heroku main

# Run migrations
heroku run rails db:migrate
heroku run rails db:seed
```

#### Vercel/Netlify (Frontend)

**Vercel:**

```bash
cd frontend
npm install -g vercel
vercel --prod
```

**Environment variables:**

- `VITE_BACKEND_BASE_URL`: Your Heroku backend URL

**Netlify:**

```bash
cd frontend
npm install -g netlify-cli
netlify deploy --prod --dir=dist
```

#### Docker (Both)

**Backend Dockerfile:**

```dockerfile
FROM ruby:3.3.5
WORKDIR /app
COPY Gemfile* ./
RUN bundle install
COPY . .
EXPOSE 3000
CMD ["rails", "server", "-b", "0.0.0.0"]
```

**Frontend Dockerfile:**

```dockerfile
FROM node:18 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
```

## 🧪 Pre-Deployment Testing

```bash
# Backend tests
bundle exec rspec

# Frontend tests
cd frontend
npm run build
npm run cypress:run

# Integration test
# 1. Start backend: rails s
# 2. Start frontend: npm run dev
# 3. Manual test: http://localhost:5173
```

## 📊 Monitoring

After deployment, monitor:

1. **Backend Logs**: Check Rails logs for errors
2. **Frontend Errors**: Use browser console
3. **API Health**: Test `/api/v1/orders` endpoint
4. **Database**: Ensure connections are working

## 🔄 Continuous Integration

**GitHub Actions example:**

```yaml
# .github/workflows/ci.yml
name: CI

on: [push, pull_request]

jobs:
  backend:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:14
        env:
          POSTGRES_PASSWORD: postgres
    steps:
      - uses: actions/checkout@v2
      - uses: ruby/setup-ruby@v1
        with:
          ruby-version: 3.3.5
      - run: bundle install
      - run: rails db:create db:migrate
      - run: bundle exec rspec

  frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: actions/setup-node@v2
        with:
          node-version: 18
      - run: cd frontend && npm install
      - run: cd frontend && npm run build
      - run: cd frontend && npm run cypress:run
```

## 🎯 Post-Deployment Verification

1. ✅ Backend health: `curl https://your-api.com/api/v1/orders`
2. ✅ Frontend loads: Visit your frontend URL
3. ✅ Create order: Test form submission
4. ✅ View orders: Check table displays
5. ✅ CORS working: No console errors
6. ✅ Cypress tests: Run against production

## 📝 Version Tagging

```bash
# Tag releases
git tag -a v1.0.0 -m "Initial release - Orders Management System"
git push origin v1.0.0
```

## 🔐 Security Considerations

- [ ] Use environment variables for secrets
- [ ] Enable HTTPS in production
- [ ] Configure CORS properly
- [ ] Sanitize user inputs
- [ ] Use rate limiting for API
- [ ] Keep dependencies updated

---

**Ready for deployment!** 🚀
