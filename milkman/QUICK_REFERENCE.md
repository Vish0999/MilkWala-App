# 📌 Milkman API - Quick Reference Card

## 🚀 Essential Commands

```bash
# Navigate to project
cd d:\ECOM-TRAE\MilkWala\milkman

# Create admin user
python manage.py createsuperuser

# Load sample data
python manage.py shell < sample_data.py

# Start server
python manage.py runserver

# Run database migrations
python manage.py migrate

# Create migrations
python manage.py makemigrations
```

---

## 🌐 API URLs

| Endpoint | List | Create | Detail | Update | Delete | Actions |
|----------|------|--------|--------|--------|--------|---------|
| `/api/admin/` | ✅ | ✅ | ✅ | ✅ | ✅ | — |
| `/api/customer/` | ✅ | ✅ | ✅ | ✅ | ✅ | subscriptions |
| `/api/category/` | ✅ | ✅ | ✅ | ✅ | ✅ | products |
| `/api/product/` | ✅ | ✅ | ✅ | ✅ | ✅ | active, subscriptions |
| `/api/subscription/` | ✅ | ✅ | ✅ | ✅ | ✅ | pause, resume, cancel, active |

---

## 📬 HTTP Methods

```
GET     /api/admin/              → List all
GET     /api/admin/1/            → Get one
POST    /api/admin/              → Create
PUT     /api/admin/1/            → Update
DELETE  /api/admin/1/            → Delete
POST    /api/subscription/1/pause/ → Custom action
```

---

## 💾 Model Fields

### Admin
```
- user (OneToOne) → Django User
- phone
- created_at, updated_at
```

### Customer
```
- name
- email (UNIQUE)
- phone
- address
- city
- postal_code
- created_at, updated_at
```

### Category
```
- name (cow, buffalo, sheep)
- description
- created_at, updated_at
```

### Product
```
- name
- category (FK)
- quantity (1L, 2L, 500ml, 250ml)
- price
- description
- stock
- is_active
- created_at, updated_at
```

### Subscription
```
- customer (FK)
- product (FK)
- frequency (weekly, monthly, yearly)
- quantity_per_delivery
- price
- status (active, paused, cancelled)
- start_date, end_date
- created_at, updated_at
```

---

## 📊 Sample JSON Requests

### Create Customer
```json
POST /api/customer/
{
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "address": "123 Main St",
    "city": "Mumbai",
    "postal_code": "400001"
}
```

### Create Category
```json
POST /api/category/
{
    "name": "cow",
    "description": "Fresh cow milk"
}
```

### Create Product
```json
POST /api/product/
{
    "name": "Premium Cow Milk",
    "category": 1,
    "quantity": "1L",
    "price": "50.00",
    "description": "Pure fresh cow milk",
    "stock": 100,
    "is_active": true
}
```

### Create Subscription
```json
POST /api/subscription/
{
    "customer": 1,
    "product": 1,
    "frequency": "weekly",
    "quantity_per_delivery": 2,
    "price": "100.00",
    "status": "active"
}
```

### Create Admin
```json
POST /api/admin/
{
    "username": "admin_user",
    "email": "admin@milkman.com",
    "phone": "9876543210"
}
```

---

## 🎯 Common cURL Examples

```bash
# Get all customers
curl http://localhost:8000/api/customer/

# Get specific customer
curl http://localhost:8000/api/customer/1/

# Create customer
curl -X POST http://localhost:8000/api/customer/ \
  -H "Content-Type: application/json" \
  -d '{"name":"John","email":"john@example.com",...}'

# Update customer
curl -X PUT http://localhost:8000/api/customer/1/ \
  -H "Content-Type: application/json" \
  -d '{"name":"Jane",...}'

# Delete customer
curl -X DELETE http://localhost:8000/api/customer/1/

# Pause subscription
curl -X POST http://localhost:8000/api/subscription/1/pause/

# Get active products only
curl http://localhost:8000/api/product/active/

# Get customer subscriptions
curl http://localhost:8000/api/customer/1/subscriptions/
```

---

## 🐍 Python Examples

```python
import requests

BASE_URL = "http://localhost:8000/api"

# GET request
response = requests.get(f"{BASE_URL}/customer/")
customers = response.json()

# POST request
data = {
    "name": "Jane",
    "email": "jane@example.com",
    "phone": "9876543211",
    "address": "456 Oak Ave",
    "city": "Delhi",
    "postal_code": "110001"
}
response = requests.post(f"{BASE_URL}/customer/", json=data)
new_customer = response.json()

# PUT request
update_data = {"name": "Jane Doe"}
response = requests.put(f"{BASE_URL}/customer/1/", json=update_data)

# DELETE request
response = requests.delete(f"{BASE_URL}/customer/1/")

# Custom action
response = requests.post(f"{BASE_URL}/subscription/1/pause/")
```

---

## 🔗 Related Endpoints

```
Get customer and their subscriptions:
  GET /api/customer/1/
  GET /api/customer/1/subscriptions/

Get product and its subscriptions:
  GET /api/product/1/
  GET /api/product/1/subscriptions/

Get category and its products:
  GET /api/category/1/
  GET /api/category/1/products/
```

---

## ✅ Status Codes

```
200 OK          → Success
201 Created     → Resource created
204 No Content  → Success, no content
400 Bad Request → Invalid data
404 Not Found   → Resource not found
500 Server Error→ Server error
```

---

## 📍 Web URLs

| URL | Purpose |
|-----|---------|
| http://localhost:8000/ | Home |
| http://localhost:8000/api/ | API Root |
| http://localhost:8000/admin/ | Django Admin |
| http://localhost:8000/api/customer/ | Customer API |
| http://localhost:8000/api/product/ | Product API |
| http://localhost:8000/api/category/ | Category API |
| http://localhost:8000/api/subscription/ | Subscription API |
| http://localhost:8000/api/admin/ | Admin API |

---

## 📁 Important Files

```
models.py       → Database models definition
serializers.py  → API data serialization
views.py        → API endpoints logic
urls.py         → URL routing
admin.py        → Django admin config
settings.py     → Project settings
db.sqlite3      → Database file
```

---

## 🔧 Troubleshooting

| Issue | Solution |
|-------|----------|
| Port in use | `python manage.py runserver 8001` |
| No migrations | `python manage.py migrate` |
| Import error | `pip install -r requirements.txt` |
| Admin access denied | `python manage.py createsuperuser` |
| Database error | Delete `db.sqlite3` and run `migrate` |

---

## 📚 Documentation Files

- `README.md` - Complete documentation
- `QUICKSTART.md` - Getting started guide
- `SETUP_SUMMARY.md` - Setup overview
- `INSTALLATION_REPORT.md` - Installation details
- `QUICK_REFERENCE.md` - This file

---

**Print this for quick access!** 🖨️
