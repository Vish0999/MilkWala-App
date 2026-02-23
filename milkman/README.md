# Milkman - Milk Delivery Subscription API

A Django REST Framework API for managing milk delivery subscriptions with support for different milk types, quantities, and subscription frequencies.

## Project Structure

```
milkman/
├── api/
│   ├── migrations/
│   ├── admin.py              # Django admin configuration
│   ├── models.py             # Database models
│   ├── serializers.py        # DRF serializers
│   ├── views.py              # ViewSets and API views
│   ├── urls.py               # API URL routing
│   └── apps.py
├── milkman/
│   ├── settings.py           # Project settings
│   ├── urls.py               # Main URL configuration
│   ├── asgi.py
│   └── wsgi.py
├── manage.py
└── requirements.txt          # Python dependencies
```

## Installation & Setup

### 1. Install Requirements
```bash
pip install -r requirements.txt
```

### 2. Create Superuser (Admin)
```bash
python manage.py createsuperuser
```

### 3. Run Development Server
```bash
python manage.py runserver
```

The API will be available at: `http://127.0.0.1:8000/`

## Database Models

### 1. **Admin**
- Manages the system
- Fields: user (OneToOne User), phone, created_at, updated_at

### 2. **Customer**
- End-user information
- Fields: name, email, phone, address, city, postal_code, created_at, updated_at

### 3. **Category**
- Milk types: Cow Milk, Buffalo Milk, Sheep Milk
- Fields: name (choices), description, created_at, updated_at

### 4. **Product**
- Milk products with quantities: 1L, 2L, 500ml, 250ml
- Fields: name, category (FK), quantity, price, description, stock, is_active, created_at, updated_at

### 5. **Subscription**
- Customer subscriptions to products
- Frequencies: Weekly, Monthly, Yearly
- Status: Active, Paused, Cancelled
- Fields: customer (FK), product (FK), frequency, quantity_per_delivery, price, status, start_date, end_date, created_at, updated_at

## API Endpoints

### Admin Management
```
GET    /api/admin/                  # List all admins
POST   /api/admin/                  # Create new admin
GET    /api/admin/{id}/             # Get admin details
PUT    /api/admin/{id}/             # Update admin
DELETE /api/admin/{id}/             # Delete admin
```

**Create Admin Example:**
```json
{
    "username": "admin_user",
    "email": "admin@milkman.com",
    "phone": "9876543210"
}
```

### Customer Management
```
GET    /api/customer/               # List all customers
POST   /api/customer/               # Create new customer
GET    /api/customer/{id}/          # Get customer details
PUT    /api/customer/{id}/          # Update customer
DELETE /api/customer/{id}/          # Delete customer
GET    /api/customer/{id}/subscriptions/  # Get customer subscriptions
```

**Create Customer Example:**
```json
{
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "address": "123 Main St",
    "city": "Mumbai",
    "postal_code": "400001"
}
```

### Category Management
```
GET    /api/category/               # List all categories
POST   /api/category/               # Create new category
GET    /api/category/{id}/          # Get category details
PUT    /api/category/{id}/          # Update category
DELETE /api/category/{id}/          # Delete category
GET    /api/category/{id}/products/ # Get products in category
```

**Create Category Example:**
```json
{
    "name": "cow",
    "description": "Fresh cow milk"
}
```

### Product Management
```
GET    /api/product/                           # List all products
POST   /api/product/                           # Create new product
GET    /api/product/{id}/                      # Get product details
PUT    /api/product/{id}/                      # Update product
DELETE /api/product/{id}/                      # Delete product
GET    /api/product/{id}/subscriptions/        # Get product subscriptions
GET    /api/product/active/                    # Get active products
```

**Create Product Example:**
```json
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

### Subscription Management
```
GET    /api/subscription/                      # List all subscriptions
POST   /api/subscription/                      # Create new subscription
GET    /api/subscription/{id}/                 # Get subscription details
PUT    /api/subscription/{id}/                 # Update subscription
DELETE /api/subscription/{id}/                 # Delete subscription
POST   /api/subscription/{id}/pause/           # Pause subscription
POST   /api/subscription/{id}/resume/          # Resume subscription
POST   /api/subscription/{id}/cancel/          # Cancel subscription
GET    /api/subscription/active/               # Get active subscriptions
```

**Create Subscription Example:**
```json
{
    "customer": 1,
    "product": 1,
    "frequency": "weekly",
    "quantity_per_delivery": 2,
    "price": "100.00",
    "status": "active"
}
```

## CRUD Operations with Examples

### Creating Resources
```bash
curl -X POST http://localhost:8000/api/customer/ \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Smith",
    "email": "jane@example.com",
    "phone": "9876543211",
    "address": "456 Oak Ave",
    "city": "Delhi",
    "postal_code": "110001"
  }'
```

### Reading Resources
```bash
curl http://localhost:8000/api/customer/1/
```

### Updating Resources
```bash
curl -X PUT http://localhost:8000/api/customer/1/ \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Doe",
    "email": "jane.doe@example.com",
    "phone": "9876543211",
    "address": "456 Oak Ave",
    "city": "Delhi",
    "postal_code": "110001"
  }'
```

### Deleting Resources
```bash
curl -X DELETE http://localhost:8000/api/customer/1/
```

## Django Admin Panel

Access the Django admin panel at: `http://127.0.0.1:8000/admin/`

Login with the superuser credentials created during setup.

The admin panel allows you to:
- Manage all customers, products, categories, subscriptions, and admins
- View relationships between models
- Perform CRUD operations through the web interface
- Filter and search data

## Database

The project uses SQLite database by default (`db.sqlite3`), which is ideal for development and allows for all CRUD operations without additional setup.

## Key Features

1. **Multiple Milk Types**: Cow, Buffalo, and Sheep milk products
2. **Flexible Quantities**: 1L, 2L, 500ml, 250ml options
3. **Subscription Management**: Weekly, Monthly, and Yearly frequencies
4. **Subscription Control**: Pause, Resume, and Cancel actions
5. **Customer Tracking**: Full customer profile and order history
6. **Product Inventory**: Track stock and product status
7. **Admin Management**: Create and manage admin users
8. **RESTful API**: Complete REST API for all operations
9. **Browsable API**: DRF provides a browsable API interface

## Notes

- The database is SQLite, no additional database setup required
- All timestamps are automatically managed
- Customer emails are unique
- Admins are linked to Django User accounts
- Subscriptions track pricing separately for flexibility
