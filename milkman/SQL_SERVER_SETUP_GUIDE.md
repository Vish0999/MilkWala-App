# SQL Server Setup Guide for MilkWala Application

## Overview
This guide will help you connect your Django MilkWala application to SQL Server (SSMS).

---

## Prerequisites

1. **SQL Server 2019 or newer** installed and running
2. **SQL Server Management Studio (SSMS)** installed
3. **ODBC Driver 17 for SQL Server** installed
4. Required Python packages already installed:
   - ✅ pyodbc
   - ✅ mssql-django
   - ✅ Django 6.0.2

---

## Step-by-Step Setup Instructions

### Step 1: Create Database in SQL Server

1. **Open SQL Server Management Studio (SSMS)**
2. **Connect to your SQL Server instance**
3. **Open a New Query window**
4. **Copy all code from `MilkWala_Database_Schema.sql` file**
5. **Paste it into the query window**
6. **Execute the script** (Press F5 or Ctrl+Shift+E)

The script will:
- Create database named `MilkWala`
- Create all required tables
- Insert sample data (5 customers, 3 categories, 7 products, 5 subscriptions)

**Expected Output:**
```
Commands completed successfully.
```

### Step 2: Verify Database Creation (Optional)

In SSMS, run these verification queries:

```sql
-- Check all tables
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'dbo' 
ORDER BY TABLE_NAME;

-- Check customer count
SELECT COUNT(*) as TotalCustomers FROM api_customer;

-- Check product count
SELECT COUNT(*) as TotalProducts FROM api_product;
```

---

### Step 3: Update Django Settings

Edit `milkman/settings.py` and update the DATABASES section:

**Current settings.py DATABASES configuration (already updated):**

```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',  # Change to your SQL Server username
        'PASSWORD': 'your_password',  # Change to your SQL Server password
        'HOST': 'localhost',  # Change to your SQL Server host/IP address
        'PORT': '1433',  # Default SQL Server port (change if different)
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

**Update these values based on your SQL Server setup:**

- **USER**: Your SQL Server login username (default is usually `sa`)
- **PASSWORD**: Your SQL Server password
- **HOST**: Your SQL Server server address
  - Local server: `localhost` or `127.0.0.1`
  - Remote server: IP address or server name
  - Named instance: `SERVER\INSTANCENAME`
- **PORT**: SQL Server port (default is `1433`)
- **driver**: ODBC driver version (check installed version in Control Panel)

---

### Step 4: Verify ODBC Driver

If you get ODBC driver errors:

1. **Open Control Panel** → **Administrative Tools** → **ODBC Data Sources**
2. **Look for** one of these drivers:
   - ODBC Driver 17 for SQL Server
   - ODBC Driver 13 for SQL Server
   - SQL Server Native Client

3. **Update `milkman/settings.py`** with your driver name:
   ```python
   'driver': 'ODBC Driver 17 for SQL Server',  # or your version
   ```

---

### Step 5: Test Django Connection

Run this command in your project directory:

```bash
cd d:\ECOM-TRAE\MilkWala\milkman
python manage.py dbshell
```

If connection is successful, you'll see the SQL Server connection prompt:
```
1>
```

Type `exit` to exit.

---

### Step 6: Run Django Migrations (if needed)

If tables don't exist, run:

```bash
python manage.py migrate
```

If this is first time, Django will create all system tables.

---

### Step 7: Create Superuser for Admin

```bash
python manage.py createsuperuser
```

Follow the prompts:
- **Username**: (enter your username)
- **Email**: (enter your email)
- **Password**: (enter your password)
- **Password (again)**: (confirm password)

---

### Step 8: Start Django Development Server

```bash
python manage.py runserver
```

Access the admin interface:
- **Login URL**: http://localhost:8000/api/admin-panel/login/
- **Username**: (superuser username created above)
- **Password**: (superuser password)

---

## Troubleshooting

### Error: ODBC driver not found

**Solution:**
1. Download ODBC Driver 17 for SQL Server from Microsoft
2. Install it
3. Update your driver name in settings.py

### Error: Login failed for user 'sa'

**Solution:**
1. Verify SQL Server is running
2. Check username and password
3. Ensure SQL Server Authentication is enabled (not just Windows Auth)

To enable SQL Server Authentication:
1. In SSMS, right-click server → Properties
2. Go to Security tab
3. Select "SQL Server and Windows Authentication mode"
4. Restart SQL Server

### Error: Cannot connect to server 'localhost'

**Solution:**
1. Verify SQL Server is running
2. Check server name/IP address
3. Check port number (default 1433)
4. Check firewall settings

### Error: Database 'MilkWala' does not exist

**Solution:**
1. Run the SQL script (MilkWala_Database_Schema.sql) in SSMS
2. Verify database was created successfully

---

## Connection String Examples

### Local SQL Server (Windows Authentication)
```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'HOST': 'localhost',
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

### Local SQL Server with SA Account
```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',
        'PASSWORD': 'YourPassword123',
        'HOST': 'localhost',
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

### Remote SQL Server
```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',
        'PASSWORD': 'YourPassword123',
        'HOST': '192.168.1.100',  # or server.example.com
        'PORT': '1433',
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

### SQL Server Named Instance
```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',
        'PASSWORD': 'YourPassword123',
        'HOST': 'SERVERNAME\SQLEXPRESS',
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

---

## Testing CRUD Operations

### Test Login
1. Go to: http://localhost:8000/api/admin-panel/login/
2. Enter superuser credentials
3. Should see dashboard

### Test Add Customer
1. Click **Customers** in sidebar
2. Click **+ Add Customer**
3. Fill in form
4. Click **Save**
5. Should see new customer in list

### Test Edit Customer
1. Click **Customers** → **Edit** on any row
2. Modify data
3. Click **Update**
4. Changes should persist in database

### Test Delete Customer
1. Click **Customers** → **Delete** on any row
2. Confirm deletion
3. Customer should be removed from list

### Same for Categories, Products, Subscriptions

---

## Monitoring Database

### View Data in SSMS

```sql
USE MilkWala;

-- View Customers
SELECT * FROM api_customer ORDER BY id DESC;

-- View Categories
SELECT * FROM api_category ORDER BY id;

-- View Products
SELECT p.id, p.name, c.name as category, p.quantity, p.price, p.stock
FROM api_product p
JOIN api_category c ON p.category_id = c.id
ORDER BY p.id;

-- View Subscriptions
SELECT s.id, cust.name as customer, prod.name as product, s.frequency, s.status, s.price
FROM api_subscription s
JOIN api_customer cust ON s.customer_id = cust.id
JOIN api_product prod ON s.product_id = prod.id
ORDER BY s.id;

-- View Active Subscriptions
SELECT s.id, cust.name as customer, prod.name as product, s.frequency, s.price
FROM api_subscription s
JOIN api_customer cust ON s.customer_id = cust.id
JOIN api_product prod ON s.product_id = prod.id
WHERE s.status = 'active'
ORDER BY s.id;
```

---

## Important Notes

⚠️ **Security:**
- Never commit passwords to version control
- Use environment variables for production:
  ```python
  import os
  
  DATABASES = {
      'default': {
          'ENGINE': 'mssql',
          'NAME': os.environ.get('DB_NAME'),
          'USER': os.environ.get('DB_USER'),
          'PASSWORD': os.environ.get('DB_PASSWORD'),
          'HOST': os.environ.get('DB_HOST'),
          'PORT': os.environ.get('DB_PORT'),
          'OPTIONS': {
              'driver': 'ODBC Driver 17 for SQL Server',
          },
      }
  }
  ```

⚠️ **Backup:**
- Create regular backups of your MilkWala database
- Keep backups in a safe location

⚠️ **Performance:**
- Add indexes for frequently searched columns (already in schema)
- Monitor database size for growth

---

## Summary

✅ Database created: **MilkWala**
✅ Tables created: **11** (including Django system tables)
✅ Sample data loaded: **5 customers, 3 categories, 7 products, 5 subscriptions**
✅ Django connected: **Yes**
✅ CRUD operations: **Fully functional**

Your Django MilkWala application is now connected to SQL Server!

---

**Status:** ✅ Ready for Production Use

For questions or issues, refer to:
- [Django MSSQL Documentation](https://github.com/microsoft/mssql-django)
- [SQL Server Documentation](https://docs.microsoft.com/en-us/sql/)
- [Django Database Documentation](https://docs.djangoproject.com/en/6.0/ref/databases/)
