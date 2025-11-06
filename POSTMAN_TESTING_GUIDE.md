# 📮 Postman Testing Guide - Orders API

## Overview

This guide shows you how to test your Orders API endpoints using Postman step-by-step.

---

## 🚀 Prerequisites

### 1. Start Your Rails Server

First, check if a server is already running:

```bash
# Check if server is running
curl http://localhost:3000/api/v1/orders
```

If it returns JSON data, the server is already running! ✅

If you get "Connection refused", start the server:

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp
rails s
```

**Note:** If you see "A server is already running", it means Rails is already started. You're good to go!

### 2. Install Postman

If you don't have Postman:
- Download from: https://www.postman.com/downloads/
- Or use the web version: https://web.postman.com/

---

## 📋 API Endpoints to Test

Your Rails API has two endpoints:

1. **GET /api/v1/orders** - Get all orders
2. **POST /api/v1/orders** - Create a new order

---

## 🧪 TEST 1: Get All Orders (GET Request)

### Step 1: Open Postman

1. Launch Postman application
2. Click **"New"** → **"HTTP Request"**

### Step 2: Configure GET Request

**Request Type:** `GET`

**URL:** 
```
http://localhost:3000/api/v1/orders
```

### Step 3: Set Headers (Optional but recommended)

Click on **"Headers"** tab and add:

| Key | Value |
|-----|-------|
| Content-Type | application/json |
| Accept | application/json |

### Step 4: Send Request

1. Click the blue **"Send"** button
2. Look at the response section below

### Step 5: Verify Response

✅ **Expected Status Code:** `200 OK`

✅ **Expected Response Body:**
```json
[
  {
    "id": 6,
    "customer_name": "John Doe",
    "total_amount": 31.5,
    "status": "pending",
    "created_at": "2025-11-06T07:25:15.859Z"
  },
  {
    "id": 7,
    "customer_name": "Jane Smith",
    "total_amount": 34.5,
    "status": "paid",
    "created_at": "2025-11-06T07:25:15.877Z"
  },
  {
    "id": 8,
    "customer_name": "Alice Johnson",
    "total_amount": 150.75,
    "status": "shipped",
    "created_at": "2025-11-06T07:25:15.885Z"
  }
  // ... more orders
]
```

### Step 6: Save Request (Optional)

1. Click **"Save"** button
2. Name it: `Get All Orders`
3. Create a collection: `Orders API`

---

## 🆕 TEST 2: Create New Order (POST Request)

### Step 1: Create New Request

1. In Postman, click **"New"** → **"HTTP Request"**
2. Or duplicate the GET request and modify it

### Step 2: Configure POST Request

**Request Type:** Change from `GET` to `POST`

**URL:**
```
http://localhost:3000/api/v1/orders
```

### Step 3: Set Headers

Click on **"Headers"** tab:

| Key | Value |
|-----|-------|
| Content-Type | application/json |
| Accept | application/json |

### Step 4: Set Request Body

1. Click on **"Body"** tab
2. Select **"raw"** radio button
3. From the dropdown (right side), select **"JSON"**
4. Enter this JSON:

```json
{
  "customer_name": "Postman Test User",
  "total_amount": 299.99,
  "status": "pending"
}
```

### Step 5: Send Request

Click the blue **"Send"** button

### Step 6: Verify Response

✅ **Expected Status Code:** `201 Created`

✅ **Expected Response Body:**
```json
{
  "id": 14,
  "customer_name": "Postman Test User",
  "total_amount": 299.99,
  "status": "pending",
  "created_at": "2025-11-06T08:30:00.000Z"
}
```

### Step 7: Verify in GET Request

1. Go back to your GET request
2. Click **"Send"** again
3. You should see your new order in the list!

---

## 🎯 Visual Step-by-Step Screenshots

### GET Request Setup

```
┌────────────────────────────────────────────────────────────┐
│  Postman Window                                            │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  GET ▼  http://localhost:3000/api/v1/orders     [Send]   │
│                                                            │
│  Params  Authorization  Headers  Body  Pre-request  Tests │
│  ─────────────────────────────────────────────────────────│
│                                                            │
│  Headers (2)                                              │
│  ┌──────────────────┬─────────────────────┬──────────────┐│
│  │ Key              │ Value               │ Description  ││
│  ├──────────────────┼─────────────────────┼──────────────┤│
│  │ Content-Type     │ application/json    │              ││
│  │ Accept           │ application/json    │              ││
│  └──────────────────┴─────────────────────┴──────────────┘│
│                                                            │
└────────────────────────────────────────────────────────────┘
```

### POST Request Setup

```
┌────────────────────────────────────────────────────────────┐
│  Postman Window                                            │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  POST ▼  http://localhost:3000/api/v1/orders    [Send]   │
│                                                            │
│  Params  Authorization  Headers  Body  Pre-request  Tests │
│  ─────────────────────────────────────────────────────────│
│                                                            │
│  Body:  ⚪ none  ⚪ form-data  ⚪ x-www-form  ⚫ raw       │
│         ⚪ binary  ⚪ GraphQL                              │
│                                         JSON ▼             │
│  ┌────────────────────────────────────────────────────────┐│
│  │ {                                                      ││
│  │   "customer_name": "Postman Test User",              ││
│  │   "total_amount": 299.99,                            ││
│  │   "status": "pending"                                ││
│  │ }                                                      ││
│  └────────────────────────────────────────────────────────┘│
│                                                            │
└────────────────────────────────────────────────────────────┘
```

---

## 🧪 Test Different Scenarios

### Test 1: Create Order with Different Status

**Body:**
```json
{
  "customer_name": "John Smith",
  "total_amount": 150.50,
  "status": "paid"
}
```

### Test 2: Create Order with Shipped Status

**Body:**
```json
{
  "customer_name": "Sarah Johnson",
  "total_amount": 499.99,
  "status": "shipped"
}
```

### Test 3: Create Order with Large Amount

**Body:**
```json
{
  "customer_name": "Corporate Order",
  "total_amount": 9999.99,
  "status": "pending"
}
```

### Test 4: Create Order with Minimum Amount

**Body:**
```json
{
  "customer_name": "Small Purchase",
  "total_amount": 0.01,
  "status": "paid"
}
```

---

## ❌ Test Error Cases

### Test 5: Missing Customer Name (Should Fail)

**Body:**
```json
{
  "total_amount": 100.00,
  "status": "pending"
}
```

**Expected:** `422 Unprocessable Entity`
**Response:**
```json
{
  "errors": ["Customer name can't be blank"]
}
```

### Test 6: Invalid Status (Should Fail)

**Body:**
```json
{
  "customer_name": "Test User",
  "total_amount": 100.00,
  "status": "invalid_status"
}
```

**Expected:** `422 Unprocessable Entity`

### Test 7: Negative Amount (Should Fail)

**Body:**
```json
{
  "customer_name": "Test User",
  "total_amount": -50.00,
  "status": "pending"
}
```

**Expected:** `422 Unprocessable Entity`

---

## 📊 Response Status Codes

| Code | Meaning | When It Happens |
|------|---------|-----------------|
| 200 | OK | GET request successful |
| 201 | Created | POST request successful |
| 422 | Unprocessable Entity | Validation failed |
| 500 | Internal Server Error | Server error |

---

## 🔍 Verify Your Tests

### Method 1: Check in Postman

After creating orders, run the GET request to see all orders.

### Method 2: Check in Browser

Open: http://localhost:5173

You should see all orders in the table!

### Method 3: Check in Rails Console

```bash
cd /Users/aboubacarelhacen/Downloads/odev3/myapp
rails console
```

Then:
```ruby
Order.last
# Should show your most recent order

Order.where(customer_name: "Postman Test User")
# Should show orders created in Postman

Order.count
# Should show total number of orders
```

### Method 4: Check in Database

```bash
rails console
```

```ruby
Order.all.pluck(:id, :customer_name, :total_amount, :status)
```

---

## 💾 Save Your Postman Collection

### Step 1: Create Collection

1. Click **"Collections"** in left sidebar
2. Click **"+"** to create new collection
3. Name it: `Orders Management API`

### Step 2: Add Requests

1. Drag your GET request into the collection
2. Drag your POST request into the collection

### Step 3: Export Collection (Optional)

1. Click **"..."** next to collection name
2. Select **"Export"**
3. Save as: `orders-api-collection.json`
4. Now you can share it or backup!

---

## 🎯 Quick Reference Card

### GET All Orders
```
Method: GET
URL: http://localhost:3000/api/v1/orders
Headers: 
  Content-Type: application/json
Body: (none)
```

### POST Create Order
```
Method: POST
URL: http://localhost:3000/api/v1/orders
Headers: 
  Content-Type: application/json
Body (raw JSON):
  {
    "customer_name": "Your Name",
    "total_amount": 99.99,
    "status": "pending"
  }
```

---

## 🐛 Troubleshooting

### Issue: "Could not get any response"

**Solution:**
```bash
# Check if Rails server is running
curl http://localhost:3000/api/v1/orders

# If not, start it:
rails s
```

### Issue: "500 Internal Server Error"

**Solution:**
Check Rails logs:
```bash
tail -f log/development.log
```

### Issue: "422 Unprocessable Entity"

**Cause:** Validation failed

**Solution:** 
- Check that `customer_name` is provided
- Check that `total_amount` is a positive number
- Check that `status` is one of: pending, paid, shipped

### Issue: Server Already Running

**Solution:**
```bash
# Kill existing server
pkill -9 -f 'rails s'

# Start fresh
rails s
```

Or just use the existing server - it's already running!

---

## ✅ Success Checklist

- [ ] Postman installed
- [ ] Rails server running (localhost:3000)
- [ ] GET request returns 200 with orders list
- [ ] POST request returns 201 with created order
- [ ] New order appears in GET request
- [ ] New order visible in browser (localhost:5173)
- [ ] Error cases return 422 as expected
- [ ] Collection saved in Postman

---

## 🎉 You're Done!

You now know how to:
- ✅ Test GET endpoint to retrieve orders
- ✅ Test POST endpoint to create orders
- ✅ Verify responses in Postman
- ✅ Check data in browser and Rails console
- ✅ Handle error cases
- ✅ Save and organize API tests

**Happy Testing!** 🚀

---

## 📱 Next Steps

1. Try creating 5 different orders with Postman
2. Verify they all appear in your React app
3. Try the error cases to see validation working
4. Export your Postman collection for backup

## 🎓 Bonus: cURL Alternative

If you prefer command line, you can also test with cURL:

**GET:**
```bash
curl http://localhost:3000/api/v1/orders
```

**POST:**
```bash
curl -X POST http://localhost:3000/api/v1/orders \
  -H "Content-Type: application/json" \
  -d '{
    "customer_name": "cURL Test User",
    "total_amount": 199.99,
    "status": "pending"
  }'
```
