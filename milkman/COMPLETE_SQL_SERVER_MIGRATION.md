# 🔧 Complete SQL Server Migration Guide

## 📌 Summary of Changes Made

✅ **SQL Database Schema File Created**
- File: `MilkWala_Database_Schema.sql`
- Ready to run in SQL Server Management Studio
- Includes all table definitions and sample data

✅ **Python Packages Installed**
- pyodbc
- mssql-django

✅ **Django Settings Updated**
- Database engine changed from SQLite to SQL Server
- Database name set to: `MilkWala`
- File: `milkman/settings.py`

---

## 🚀 Complete Setup Process (Step-by-Step)

### **STEP 1: Create Database in SQL Server**

#### 1.1 Open SQL Server Management Studio

Screenshot:
```
[Start Menu] → Search "SQL Server Management Studio"
              → Click to open
```

#### 1.2 Connect to Your SQL Server

```
Server name: localhost          (or your server address)
Authentication: SQL Server Auth (or Windows Auth)
Login: sa                       (or your admin account)
Password: (enter password)
Click "Connect"
```

#### 1.3 Create Database Using SQL Script

1. Click: **File** → **Open** → **File**
2. Browse to: `d:\ECOM-TRAE\MilkWala\milkman\MilkWala_Database_Schema.sql`
3. Click **Open**
4. The script opens in the query editor
5. Click **Execute** button (or press F5)

**Expected Result:**
```
Commands completed successfully.
(XX rows affected)
```

#### 1.4 Verify Database Created

1. In SSMS, expand **Databases** folder
2. You should see **MilkWala** database
3. Expand **MilkWala** → **Tables**
4. You should see these tables:
   - api_admin
   - api_category (3 sample records)
   - api_customer (5 sample records)
   - api_product (7 sample records)
   - api_subscription (5 sample records)
   - auth_* (Django system tables)

---

### **STEP 2: Configure Django Database Connection**

#### 2.1 Open Settings File

**File Location:** `d:\ECOM-TRAE\MilkWala\milkman\milkman\settings.py`

Open with any text editor (Notepad, VS Code, etc.)

#### 2.2 Find Database Configuration (Already Updated)

**Lines 77-92** (already updated, but verify):

```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',  # ← Update this
        'PASSWORD': 'your_password',  # ← Update this
        'HOST': 'localhost',  # ← Update if different
        'PORT': '1433',  # ← Keep as is (default)
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',  # ← Check your driver
        },
    }
}
```

#### 2.3 Update Credentials

Replace these values with your SQL Server details:

| Parameter | Value | Example |
|-----------|-------|---------|
| USER | Your SQL Server username | `sa` or `admin` |
| PASSWORD | Your SQL Server password | `MyPassword123` |
| HOST | Your SQL Server address | `localhost` or `192.168.1.100` |
| PORT | SQL Server port | `1433` (default) |
| driver | Your ODBC driver version | See Step 2.4 |

#### 2.4 Find Your ODBC Driver Version

**Option A: Check in Control Panel**
1. Open **Control Panel** (Windows)
2. Go to **Administrative Tools**
3. Click **ODBC Data Sources**
4. Click **Drivers** tab
5. Look for "ODBC Driver XX for SQL Server"
6. Copy the exact name

**Option B: Common Drivers** (try these in order)
- `ODBC Driver 17 for SQL Server` ← Most Common (recommended)
- `ODBC Driver 13 for SQL Server`
- `SQL Server Native Client 11.0`

**Update in settings.py:**
```python
'driver': 'ODBC Driver 17 for SQL Server',  # Use what you found
```

#### 2.5 Save the File

Save `settings.py` (Ctrl+S in most editors)

---

### **STEP 3: Test Database Connection**

#### 3.1 Open Terminal/Command Prompt

```bash
cd d:\ECOM-TRAE\MilkWala\milkman
```

#### 3.2 Test Connection

```bash
python manage.py dbshell
```

**Expected Output (Success):**
```
1>
```

(You'll see a SQL Server prompt)

**Type exit to quit:**
```
1> exit
```

**If Connection Fails:**
- Check username and password are correct
- Verify SQL Server is running
- Ensure database 'MilkWala' exists
- Check ODBC driver name is correct

---

### **STEP 4: Create Django Superuser**

#### 4.1 Run Create Superuser Command

```bash
python manage.py createsuperuser
```

#### 4.2 Follow the Prompts

```
Username: admin              ← Enter your username
Email: admin@example.com     ← Enter your email
Password: mypassword123      ← Enter your password
Password (again): mypassword123  ← Confirm password
Superuser created successfully!
```

---

### **STEP 5: Start Django Development Server**

#### 5.1 In Terminal, Run:

```bash
python manage.py runserver
```

#### 5.2 Expected Output:

```
Watching for file changes with StatReloader
Performing system checks...
System check identified no issues (0 silenced).
Starting development server at http://127.0.0.1:8000/
Quit the server with CONTROL-C.
```

---

### **STEP 6: Access Admin Dashboard**

#### 6.1 Open Your Browser

Go to: **http://localhost:8000/**

You'll be automatically redirected to login page.

#### 6.2 Or Directly Visit

**http://localhost:8000/api/admin-panel/login/**

#### 6.3 Login

```
Username: (enter your superuser username)
Password: (enter your superuser password)
```

#### 6.4 You Should See

```
Dashboard page with:
- 4 statistics cards (Customers, Categories, Products, Subscriptions)
- Sidebar menu with options
- Recent customers table
- Quick action buttons
```

---

### **STEP 7: Test CRUD Operations**

#### 7.1 Test Add Customer

1. Click **Customers** in sidebar
2. Click **+ Add Customer**
3. Fill in the form:
   ```
   Name: John Doe
   Email: john@example.com
   Phone: 9876543210
   Address: 123 Main Street
   City: New York
   Postal Code: 10001
   ```
4. Click **Save**
5. You should see the new customer in the list

#### 7.2 Test Edit Customer

1. Click **Customers** → **Edit** on any customer
2. Modify some details
3. Click **Update**
4. Changes should be saved to database

#### 7.3 Test Delete Customer

1. Click **Customers** → **Delete** on any customer
2. Confirm deletion
3. Customer should be removed from database

#### 7.4 Same for Other Entities

Test Add/Edit/Delete for:
- Categories (milk types)
- Products (milk products)
- Subscriptions (customer orders)

---

## 🔍 Verify Everything Works

### Check Database Records in SQL Server

Open SSMS and run these queries:

```sql
USE MilkWala;

-- Check customer count
SELECT COUNT(*) as TotalCustomers FROM api_customer;

-- View all customers
SELECT * FROM api_customer ORDER BY created_at DESC;

-- Check products
SELECT p.name, c.name as category, p.price, p.stock
FROM api_product p
JOIN api_category c ON p.category_id = c.id
ORDER BY p.name;

-- Check subscriptions
SELECT cust.name, prod.name, s.frequency, s.status, s.price
FROM api_subscription s
JOIN api_customer cust ON s.customer_id = cust.id
JOIN api_product prod ON s.product_id = prod.id
ORDER BY s.created_at DESC;
```

---

## 📊 Database Status

### Tables Created in MilkWala Database

| Table | Records | Purpose |
|-------|---------|---------|
| api_customer | 5 | Customer information |
| api_category | 3 | Milk types (Cow, Buffalo, Sheep) |
| api_product | 7 | Milk products |
| api_subscription | 5 | Customer subscriptions |
| api_admin | - | Admin profiles |
| auth_user | 1+ | Django user accounts |
| auth_* | - | Django system tables |

### Sample Data Included

✅ 5 sample customers with full contact details
✅ 3 milk categories
✅ 7 products with different sizes and prices
✅ 5 subscription orders
✅ Fully linked relationships (foreign keys)

---

## 🆘 Troubleshooting

### Problem: ODBC driver not found

**Solution:**
1. Download ODBC Driver 17: https://www.microsoft.com/en-us/download/details.aspx?id=56567
2. Install it
3. Update `driver` name in settings.py to match installed version

### Problem: Login failed for user 'sa'

**Solution:**
1. Verify SQL Server password is correct
2. Check if SQL Server Authentication is enabled:
   - In SSMS: Right-click Server → Properties
   - Security tab → Select "SQL Server and Windows Authentication"
   - Restart SQL Server
3. Try with Windows Authentication instead

### Problem: Database 'MilkWala' does not exist

**Solution:**
1. Run the SQL script (MilkWala_Database_Schema.sql) in SSMS
2. The script will create the database automatically

### Problem: Connection timeout

**Solution:**
1. Verify SQL Server is running
2. Check correct server address for HOST
3. Verify port 1433 is open (or your custom port)
4. Check firewall settings allow SQL Server traffic

### Problem: Port 8000 already in use

**Solution:**
```bash
python manage.py runserver 8001
```

Then access: **http://localhost:8001/**

---

## 📝 Configuration Reference

### Your Current Settings (to verify)

**File:** `d:\ECOM-TRAE\MilkWala\milkman\milkman\settings.py`

Lines 77-92 should look like:

```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',
        'PASSWORD': 'your_actual_password',
        'HOST': 'localhost',
        'PORT': '1433',
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',
        },
    }
}
```

---

## ✨ What You Have Now

✅ **SQL Server Database**
- Database name: `MilkWala`
- Tables: 11 (including Django system tables)
- Sample data: Pre-loaded for testing

✅ **Django Application**
- Connected to SQL Server
- Admin interface with login
- Full CRUD operations for 4 entities
- Beautiful, responsive UI

✅ **REST API**
- 28 endpoints for all entities
- JSON responses
- Available at `/api/` routes

✅ **Admin Dashboard**
- Login system
- Dashboard with statistics
- Customer management
- Category management
- Product management
- Subscription management
- Search and filtering
- Form validation

---

## 🎯 File Locations

| File | Purpose |
|------|---------|
| `MilkWala_Database_Schema.sql` | SQL script to create database |
| `milkman/settings.py` | Django settings (database config) |
| `SQL_SERVER_SETUP_GUIDE.md` | Detailed setup instructions |
| `SQL_SERVER_QUICK_REFERENCE.md` | Quick reference guide |
| `DATABASE_CONFIG_OPTIONS.txt` | Different configuration options |

---

## 📞 Quick Commands Reference

```bash
# Change to project directory
cd d:\ECOM-TRAE\MilkWala\milkman

# Test database connection
python manage.py dbshell

# Create superuser
python manage.py createsuperuser

# Start development server
python manage.py runserver

# Start on different port
python manage.py runserver 8001

# Check Django configuration
python manage.py check

# Make migrations (if model changes)
python manage.py makemigrations

# Run migrations (if model changes)
python manage.py migrate
```

---

## 🔐 Security Notes

⚠️ **For Production:**
- Store passwords in environment variables, not code
- Use dedicated database user (not 'sa')
- Enable SQL Server encryption
- Set up regular backups
- Use strong passwords

**Example with environment variables:**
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

---

## 📚 Additional Resources

- **Django Documentation:** https://docs.djangoproject.com/
- **MSSQL-Django GitHub:** https://github.com/microsoft/mssql-django
- **SQL Server Documentation:** https://docs.microsoft.com/en-us/sql/
- **Python SQL Server:** https://pypi.org/project/pyodbc/

---

## ✅ Completion Checklist

- [ ] Downloaded/opened SQL Server Management Studio
- [ ] Created database using MilkWala_Database_Schema.sql
- [ ] Updated credentials in settings.py
- [ ] Verified ODBC driver name
- [ ] Tested connection with `python manage.py dbshell`
- [ ] Created superuser with `python manage.py createsuperuser`
- [ ] Started server with `python manage.py runserver`
- [ ] Logged into admin panel successfully
- [ ] Tested creating a new customer
- [ ] Tested editing a customer
- [ ] Tested deleting a customer
- [ ] Verified data in SQL Server using SSMS queries

---

**Status:** 🟢 Ready for Configuration

**Next Action:** Run the SQL script in SSMS to create the database

---

For detailed instructions, see:
- `SQL_SERVER_SETUP_GUIDE.md` (Comprehensive guide)
- `SQL_SERVER_QUICK_REFERENCE.md` (Quick checklist)
- `DATABASE_CONFIG_OPTIONS.txt` (Configuration options)
