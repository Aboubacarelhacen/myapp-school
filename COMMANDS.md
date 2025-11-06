# 🎯 Quick Commands Reference

## Backend (Rails)

```bash
# Start server
rails s

# Run migrations
rails db:migrate

# Seed database
rails db:seed

# Reset database
rails db:drop db:create db:migrate db:seed

# Run tests
bundle exec rspec

# Console
rails console
```

## Frontend (React)

```bash
# Install dependencies
cd frontend && npm install

# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Lint code
npm run lint
```

## Testing (Cypress)

```bash
# Open Cypress GUI
cd frontend && npx cypress open

# Run tests headless
npx cypress run

# Run specific feature
npx cypress run --spec "cypress/e2e/orders.feature"
```

## Setup Scripts

```bash
# Quick start everything
./quickstart.sh

# Setup frontend only
cd frontend && ./setup.sh

# Verify setup
./verify.sh
```

## Git Workflow

```bash
# Check status
git status

# Stage all changes
git add .

# Commit with message
git commit -m "feat: your message here"

# Push to GitHub
git push origin main

# View log
git log --oneline
```

## Useful One-Liners

```bash
# Check if backend is running
curl http://localhost:3000/api/v1/orders

# Check if frontend is running
curl http://localhost:5173

# Install frontend deps and start
cd frontend && npm install && npm run dev

# Clean everything and restart
rails db:reset && rails db:seed && rails s

# Count lines of code
find . -name "*.rb" -o -name "*.tsx" -o -name "*.ts" | grep -v node_modules | xargs wc -l
```

## Environment Variables

### Backend

```bash
export JWT_SECRET=your_secret_key
export RAILS_ENV=development
```

### Frontend (.env)

```env
VITE_BACKEND_BASE_URL=http://localhost:3000
```

## Ports

- **Backend (Rails):** http://localhost:3000
- **Frontend (Vite):** http://localhost:5173
- **PostgreSQL:** localhost:5432

## Common Issues & Fixes

### Issue: "Address already in use"

```bash
# Find and kill process on port 3000
lsof -ti:3000 | xargs kill -9

# Find and kill process on port 5173
lsof -ti:5173 | xargs kill -9
```

### Issue: "Database does not exist"

```bash
rails db:create db:migrate db:seed
```

### Issue: "Module not found" (Frontend)

```bash
cd frontend
rm -rf node_modules package-lock.json
npm install
```

### Issue: "Cypress binary not found"

```bash
cd frontend
npx cypress install
```

### Issue: "CORS error"

Check `config/initializers/cors.rb` has:

```ruby
origins 'http://localhost:5173'
```

## Keyboard Shortcuts

### VS Code

- `Cmd+Shift+P` - Command palette
- `Cmd+P` - Quick file open
- `Cmd+Shift+F` - Search in files
- `Ctrl+`` - Toggle terminal

### Cypress Test Runner

- `r` - Rerun tests
- `s` - Stop tests

## Pro Tips

1. **Always run backend before frontend**
2. **Check .env file exists and is configured**
3. **Seed data before testing**: `rails db:seed`
4. **Clear browser cache** if styles don't update
5. **Use data-testid** attributes for stable tests
6. **Commit often** with clear messages

---

Keep this file handy! 📌
