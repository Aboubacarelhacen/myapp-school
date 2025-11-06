# Cypress Connection Issues - Quick Fix

## Problem

Cypress shows: `Error: connect ECONNREFUSED 127.0.0.1:5173`

## Solution

### Step 1: Stop All Processes

```bash
# Kill any processes on port 5173
lsof -ti:5173 | xargs kill -9

# Kill any processes on port 3000
lsof -ti:3000 | xargs kill -9
```

### Step 2: Ensure .env File Exists

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
cp .env.example .env
```

### Step 3: Start Backend (Terminal 1)

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp
rails s
```

Wait until you see: `Listening on http://127.0.0.1:3000`

### Step 4: Start Frontend (Terminal 2)

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
npm run dev
```

Wait until you see: `➜  Local:   http://localhost:5173/`

### Step 5: Verify Both Are Running

```bash
# Test backend
curl http://localhost:3000/api/v1/orders

# Test frontend
curl http://localhost:5173
```

Both should return successful responses.

### Step 6: Run Cypress (Terminal 3)

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp/frontend
npx cypress open
```

## Common Issues

### Issue 1: "Port already in use"

**Solution:** Kill the process using that port

```bash
lsof -ti:5173 | xargs kill -9
```

### Issue 2: Cypress can't connect but browser can

**Reason:** Cypress started before the dev server was ready

**Solution:**

1. Close Cypress completely
2. Make sure frontend is running (`npm run dev`)
3. Open Cypress again

### Issue 3: Backend returns 500 error

**Solution:** Check that Rails server is running and database is seeded

```bash
rails db:migrate
rails db:seed
rails s
```

## Quick Test Script

Run this to verify everything before opening Cypress:

```bash
#!/bin/bash

echo "Testing Backend..."
if curl -s http://localhost:3000/api/v1/orders > /dev/null; then
  echo "✅ Backend OK"
else
  echo "❌ Backend NOT running on port 3000"
  exit 1
fi

echo "Testing Frontend..."
if curl -s http://localhost:5173 > /dev/null; then
  echo "✅ Frontend OK"
else
  echo "❌ Frontend NOT running on port 5173"
  exit 1
fi

echo ""
echo "✅ All systems ready! You can now run: npx cypress open"
```

Save this as `check-servers.sh`, make it executable, and run it before Cypress:

```bash
chmod +x check-servers.sh
./check-servers.sh
```

## The Right Order

1. ✅ Start Rails server
2. ✅ Wait for it to be ready
3. ✅ Start Vite dev server
4. ✅ Wait for it to be ready
5. ✅ Open Cypress

**Never** start Cypress before both servers are fully running!

## macOS localhost: IPv6 vs IPv4 mismatch (the sneaky one)

If you can open the frontend in Chrome at `http://localhost:5173` but Cypress fails with `ECONNREFUSED 127.0.0.1:5173`, it's likely an IPv6/IPv4 mismatch:

- Chrome may resolve `localhost` to IPv6 `::1`
- Cypress/Node may resolve `localhost` to IPv4 `127.0.0.1`
- If the dev server only listens on `::1`, Cypress' connection to `127.0.0.1` will be refused

Fixes included in this repo:

1. Vite is pinned to IPv4 in `frontend/vite.config.ts`:

- `server.host = '127.0.0.1'`
- `server.strictPort = true`
- `server.hmr.host = '127.0.0.1'`

Restart `npm run dev` after this change.

2. Cypress `baseUrl` can be overridden via env var if you need IPv6 explicitly:

```bash
# Example: force IPv6 localhost
CYPRESS_BASE_URL="http://[::1]:5173" npx cypress open
```

This eliminates the mismatch and stops the `ECONNREFUSED` error.
