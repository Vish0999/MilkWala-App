# Milkman API - Quick Start Guide

## Setup Instructions

### 1. Navigate to Project Directory
```bash
cd d:\ECOM-TRAE\MilkWala\milkman
```

### 2. Create Superuser (Admin Account)
```bash
python manage.py createsuperuser
```
Enter username, email, and password when prompted.

### 3. Run the Development Server
```bash
python manage.py runserver
```

The server will start at: **http://127.0.0.1:8000/**

### 4. Access Django Admin Panel
Visit: **http://127.0.0.1:8000/admin/**
Login with your superuser credentials to manage data through the web interface.

### 5. Access Browsable API
Visit: **http://127.0.0.1:8000/api/**
You can view and test all API endpoints through the browsable interface.

---

## Data Model Overview

### 1. **Category** (Milk Types)
- Cow Milk
- Buffalo Milk  
- Sheep Milk

### 2. **Product** (Milk Quantities)
Categories contain Products with different quantities:
- 1 Litre
- 2 Litre
- 500 ml
- 250 ml

Each product has:
- Price
- Stock availability
- Active/Inactive status

### 3. **Customer** (End Users)
Customers have:
- Profile information (name, email, phone)
- Address details (address, city, postal code)
- Tracking of created/updated dates

### 4. **Subscription** (Customer Orders)
Customers subscribe to products with:
- Frequency: Weekly, Monthly, or Yearly
- Status: Active, Paused, or Cancelled
- Track start date and end date

### 5. **Admin** (System Administrators)
Admin users can:
- Manage all CRUD operations
- Access Django admin panel
- Manage users and permissions

---

## Sample Data Setup

To populate the database with sample data:

```bash
python manage.py shell < sample_data.py
```

This creates:
- 3 categories (Cow, Buffalo, Sheep)
- 5 sample products
- 3 sample customers
- 3 sample subscriptions

---

## API Endpoints Summary

### Admin Endpoints
```
/api/admin/                    - List/Create Admins
/api/admin/{id}/               - Retrieve/Update/Delete Admin
```

### Customer Endpoints
```
/api/customer/                 - List/Create Customers
/api/customer/{id}/            - Retrieve/Update/Delete Customer
/api/customer/{id}/subscriptions/ - Get Customer's Subscriptions
```

### Category Endpoints
```
/api/category/                 - List/Create Categories
/api/category/{id}/            - Retrieve/Update/Delete Category
/api/category/{id}/products/   - Get Products in Category
```

### Product Endpoints
```
/api/product/                  - List/Create Products
/api/product/{id}/             - Retrieve/Update/Delete Product
/api/product/{id}/subscriptions/ - Get Product Subscriptions
/api/product/active/           - Get Only Active Products
```

### Subscription Endpoints
```
/api/subscription/             - List/Create Subscriptions
/api/subscription/{id}/        - Retrieve/Update/Delete Subscription
/api/subscription/{id}/pause/  - Pause a Subscription (POST)
/api/subscription/{id}/resume/ - Resume a Subscription (POST)
/api/subscription/{id}/cancel/ - Cancel a Subscription (POST)
/api/subscription/active/      - Get Only Active Subscriptions
```

---

## Testing the API

### Method 1: Using Browsable API
1. Go to http://localhost:8000/api/
2. Click on any endpoint
3. Fill in the form and submit to test

### Method 2: Using cURL Commands
```bash
# Get all customers
curl http://localhost:8000/api/customer/

# Create a new customer
curl -X POST http://localhost:8000/api/customer/ \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Customer",
    "email": "test@example.com",
    "phone": "1234567890",
    "address": "123 Test St",
    "city": "TestCity",
    "postal_code": "12345"
  }'
```

### Method 3: Using Python Requests
```python
import requests

# Get all products
response = requests.get('http://localhost:8000/api/product/')
products = response.json()
print(products)

# Create a customer
customer_data = {
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "address": "123 Main St",
    "city": "Mumbai",
    "postal_code": "400001"
}
response = requests.post('http://localhost:8000/api/customer/', json=customer_data)
new_customer = response.json()
print(new_customer)
```

---

## Common Use Cases

### 1. Create a Customer Order
1. POST to `/api/subscription/` with:
   - customer ID
   - product ID
   - frequency (weekly/monthly/yearly)
   - quantity_per_delivery
   - price

### 2. Check Customer Subscriptions
GET `/api/customer/{customer_id}/subscriptions/`

### 3. Pause a Subscription
POST to `/api/subscription/{subscription_id}/pause/`

### 4. Resume a Subscription
POST to `/api/subscription/{subscription_id}/resume/`

### 5. Cancel a Subscription
POST to `/api/subscription/{subscription_id}/cancel/`

### 6. Get Products by Category
GET `/api/category/{category_id}/products/`

### 7. Get Only Active Products
GET `/api/product/active/`

---

## Database Information

- **Type**: SQLite (db.sqlite3)
- **Location**: `d:\ECOM-TRAE\MilkWala\milkman\db.sqlite3`
- **No additional setup required** - SQLite is included with Django
- All CRUD operations work seamlessly with SQLite

---

## Admin Panel Features

Access at: **http://127.0.0.1:8000/admin/**

### Manage:
- **Customers**: View, Add, Edit, Delete customer records
- **Products**: Manage milk products, quantities, prices, stock
- **Categories**: Manage milk types
- **Subscriptions**: Track customer subscriptions, their status
- **Admins**: Manage admin users

### Features:
- Search functionality
- Filter by date, status, city, etc.
- Bulk operations
- Audit trail (created_at, updated_at)

---

## Troubleshooting

### Issue: "migrate" command shows errors
**Solution**: Run `python manage.py migrate` to apply all migrations

### Issue: Cannot access admin panel
**Solution**: Create a superuser using `python manage.py createsuperuser`

### Issue: "ModuleNotFoundError: No module named 'rest_framework'"
**Solution**: Run `pip install -r requirements.txt`

### Issue: Port 8000 already in use
**Solution**: Run `python manage.py runserver 8001` to use a different port

---

## File Structure
```
milkman/
├── api/
│   ├── admin.py              # Django admin configurations
│   ├── models.py             # Database models
│   ├── serializers.py        # API serializers
│   ├── views.py              # API viewsets
│   ├── urls.py               # API URL routes
│   └── migrations/           # Database migrations
├── milkman/
│   ├── settings.py           # Project settings
│   ├── urls.py               # Main URL configuration
│   └── ...
├── manage.py                 # Django management script
├── db.sqlite3                # SQLite database
├── requirements.txt          # Python dependencies
├── README.md                 # Full documentation
├── sample_data.py            # Sample data script
├── api_test.py               # API testing script
└── QUICKSTART.md             # This file
```

---

## Support

For more detailed documentation, see **README.md** in the project root.

Happy milking! 🥛
