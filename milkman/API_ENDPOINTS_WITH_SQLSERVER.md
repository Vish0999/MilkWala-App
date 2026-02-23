# API Endpoints - SQL Server Version

All REST API endpoints continue to work with SQL Server backend.

## Base URL
```
http://localhost:8000/api/
```

---

## Admin Endpoints (Web Interface)

### Authentication
```
GET  /api/admin-panel/login/        - Login page
POST /api/admin-panel/login/        - Submit login
GET  /api/admin-panel/logout/       - Logout
```

### Dashboard
```
GET  /api/admin-panel/dashboard/    - Admin dashboard with statistics
```

### Customers Management
```
GET  /api/admin-panel/customers/           - List all customers
GET  /api/admin-panel/customers/add/       - Add customer form
POST /api/admin-panel/customers/add/       - Submit new customer
GET  /api/admin-panel/customers/<id>/edit/ - Edit customer form
POST /api/admin-panel/customers/<id>/edit/ - Submit edit
GET  /api/admin-panel/customers/<id>/delete/ - Delete customer
```

### Categories Management
```
GET  /api/admin-panel/categories/           - List all categories
GET  /api/admin-panel/categories/add/       - Add category form
POST /api/admin-panel/categories/add/       - Submit new category
GET  /api/admin-panel/categories/<id>/edit/ - Edit category form
POST /api/admin-panel/categories/<id>/edit/ - Submit edit
GET  /api/admin-panel/categories/<id>/delete/ - Delete category
```

### Products Management
```
GET  /api/admin-panel/products/           - List all products
GET  /api/admin-panel/products/add/       - Add product form
POST /api/admin-panel/products/add/       - Submit new product
GET  /api/admin-panel/products/<id>/edit/ - Edit product form
POST /api/admin-panel/products/<id>/edit/ - Submit edit
GET  /api/admin-panel/products/<id>/delete/ - Delete product
```

### Subscriptions Management
```
GET  /api/admin-panel/subscriptions/           - List all subscriptions
GET  /api/admin-panel/subscriptions/add/       - Add subscription form
POST /api/admin-panel/subscriptions/add/       - Submit new subscription
GET  /api/admin-panel/subscriptions/<id>/edit/ - Edit subscription form
POST /api/admin-panel/subscriptions/<id>/edit/ - Submit edit
GET  /api/admin-panel/subscriptions/<id>/delete/ - Delete subscription
```

---

## REST API Endpoints (JSON)

### Admins
```
GET    /api/api-admin/                     - List all admins
POST   /api/api-admin/                     - Create new admin
GET    /api/api-admin/<id>/                - Get admin detail
PUT    /api/api-admin/<id>/                - Update admin
PATCH  /api/api-admin/<id>/                - Partial update admin
DELETE /api/api-admin/<id>/                - Delete admin
```

### Customers
```
GET    /api/api-customer/                  - List all customers
POST   /api/api-customer/                  - Create new customer
GET    /api/api-customer/<id>/             - Get customer detail
PUT    /api/api-customer/<id>/             - Update customer
PATCH  /api/api-customer/<id>/             - Partial update customer
DELETE /api/api-customer/<id>/             - Delete customer
```

### Categories
```
GET    /api/api-category/                  - List all categories
POST   /api/api-category/                  - Create new category
GET    /api/api-category/<id>/             - Get category detail
PUT    /api/api-category/<id>/             - Update category
PATCH  /api/api-category/<id>/             - Partial update category
DELETE /api/api-category/<id>/             - Delete category
```

### Products
```
GET    /api/api-product/                   - List all products
POST   /api/api-product/                   - Create new product
GET    /api/api-product/<id>/              - Get product detail
PUT    /api/api-product/<id>/              - Update product
PATCH  /api/api-product/<id>/              - Partial update product
DELETE /api/api-product/<id>/              - Delete product
GET    /api/api-product/active-products/  - Get active products only
```

### Subscriptions
```
GET    /api/api-subscription/                      - List all subscriptions
POST   /api/api-subscription/                      - Create new subscription
GET    /api/api-subscription/<id>/                 - Get subscription detail
PUT    /api/api-subscription/<id>/                 - Update subscription
PATCH  /api/api-subscription/<id>/                 - Partial update subscription
DELETE /api/api-subscription/<id>/                 - Delete subscription
POST   /api/api-subscription/<id>/pause/          - Pause subscription
POST   /api/api-subscription/<id>/resume/         - Resume subscription
POST   /api/api-subscription/<id>/cancel/         - Cancel subscription
GET    /api/api-subscription/active-subscriptions/ - Get active subscriptions
```

---

## Example API Requests

### Get All Customers
```bash
curl http://localhost:8000/api/api-customer/
```

**Response:**
```json
{
    "count": 5,
    "next": null,
    "previous": null,
    "results": [
        {
            "id": 1,
            "name": "Rajesh Kumar",
            "email": "rajesh@example.com",
            "phone": "9876543210",
            "address": "123 Main Street",
            "city": "Delhi",
            "postal_code": "110001",
            "created_at": "2026-02-24T10:00:00Z",
            "updated_at": "2026-02-24T10:00:00Z"
        }
    ]
}
```

### Create New Customer
```bash
curl -X POST http://localhost:8000/api/api-customer/ \
  -H "Content-Type: application/json" \
  -d '{
    "name": "New Customer",
    "email": "new@example.com",
    "phone": "9999999999",
    "address": "123 New Street",
    "city": "Mumbai",
    "postal_code": "400001"
  }'
```

### Get All Products
```bash
curl http://localhost:8000/api/api-product/
```

### Get Active Products Only
```bash
curl http://localhost:8000/api/api-product/active-products/
```

---

## Database Operations

All CRUD operations now use SQL Server as backend:

### CREATE
```
Admin Panel: Click "+ Add" button in any section
REST API:   POST request with JSON data
Database:   INSERT INTO sql_server_table
```

### READ
```
Admin Panel: View lists of all entities
REST API:   GET request to endpoint
Database:   SELECT * FROM sql_server_table
```

### UPDATE
```
Admin Panel: Click "Edit" on any record
REST API:   PUT or PATCH request with JSON data
Database:   UPDATE sql_server_table SET ...
```

### DELETE
```
Admin Panel: Click "Delete" button
REST API:   DELETE request to endpoint
Database:   DELETE FROM sql_server_table
```

---

## Database Tables (SQL Server)

All data is stored in these SQL Server tables:

```sql
USE MilkWala;

-- View table structure
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'dbo' 
ORDER BY TABLE_NAME;
```

Tables:
- api_admin
- api_customer
- api_category
- api_product
- api_subscription
- auth_user (Django users)
- auth_permission
- auth_group
- auth_user_groups
- django_content_type
- django_session
- django_migrations

---

## Testing Instructions

### Test Using Admin Panel (Recommended for Beginners)

1. Go to: http://localhost:8000/api/admin-panel/login/
2. Login with superuser credentials
3. Click on each section (Customers, Categories, Products, Subscriptions)
4. Perform Add/Edit/Delete operations
5. Refresh page to verify changes saved to database

### Test Using REST API

```bash
# Test 1: Get all customers
curl http://localhost:8000/api/api-customer/

# Test 2: Create new customer
curl -X POST http://localhost:8000/api/api-customer/ \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","email":"test@test.com","phone":"1234567890","address":"addr","city":"city","postal_code":"12345"}'

# Test 3: Update customer
curl -X PUT http://localhost:8000/api/api-customer/1/ \
  -H "Content-Type: application/json" \
  -d '{"name":"Updated Name",...}'

# Test 4: Delete customer
curl -X DELETE http://localhost:8000/api/api-customer/1/
```

### Test Using SQL Server Management Studio

```sql
-- Connect to MilkWala database
USE MilkWala;

-- View new data created via admin panel
SELECT * FROM api_customer ORDER BY created_at DESC;
SELECT * FROM api_product ORDER BY created_at DESC;
SELECT * FROM api_subscription ORDER BY created_at DESC;

-- Count records
SELECT 'Customers' as [Table], COUNT(*) as Count FROM api_customer
UNION ALL
SELECT 'Categories', COUNT(*) FROM api_category
UNION ALL
SELECT 'Products', COUNT(*) FROM api_product
UNION ALL
SELECT 'Subscriptions', COUNT(*) FROM api_subscription;
```

---

## Performance Considerations (SQL Server)

### Indexes Created (for performance)
- `api_customer.email` - For quick customer lookup
- `api_customer.name` - For search by name
- `api_product.category_id` - Foreign key lookup
- `api_product.is_active` - Filter by active status
- `api_subscription.customer_id` - Customer subscriptions
- `api_subscription.product_id` - Product subscriptions
- `api_subscription.status` - Filter by status

### Best Practices
1. Use filters for large datasets
2. Implement pagination (already done by Django)
3. Use search functionality for lookups
4. Monitor query performance in SQL Profiler
5. Create backups regularly

---

## Migration from SQLite to SQL Server

✅ **Completed:**
- Database schema created in SQL Server
- All tables with proper data types
- Foreign key relationships established
- Indexes created for performance
- Sample data loaded
- Django connected via mssql-django

✅ **Data Persistence:**
- All new records created via admin panel → SQL Server
- All API requests → SQL Server
- All CRUD operations → SQL Server

✅ **No Data Loss:**
- Sample data available immediately
- All relationships maintain referential integrity
- Transactions supported by SQL Server

---

## Connection Details

**Your Configuration:**
```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',
        'PASSWORD': 'your_password',
        'HOST': 'localhost',
        'PORT': '1433',
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

**File Location:** `d:\ECOM-TRAE\MilkWala\milkman\milkman\settings.py`

---

## Support

If you encounter issues:

1. Check if SQL Server is running
2. Verify credentials in settings.py are correct
3. Run `python manage.py dbshell` to test connection
4. Check SQL Profiler for query errors
5. Review Django logs for error messages

---

**All endpoints are fully functional with SQL Server! 🚀**
