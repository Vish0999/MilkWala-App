# SQL Server Configuration - Quick Reference

## 📋 Updated Django Settings

Your `milkman/settings.py` has been automatically updated with:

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

---

## 🔧 Installation Checklist

✅ **Python Packages Installed:**
- pyodbc
- mssql-django
- Django 6.0.2
- Django REST Framework 3.14.0

✅ **Django Settings Updated:**
- DATABASE ENGINE changed to `mssql`
- Database name set to `MilkWala`

---

## 🚀 Next Steps (In Order)

### 1️⃣ Create Database in SQL Server

**File Location:** `MilkWala_Database_Schema.sql`

**How to create:**
1. Open SQL Server Management Studio (SSMS)
2. Connect to your SQL Server
3. Open New Query
4. Copy all content from `MilkWala_Database_Schema.sql`
5. Paste into query window
6. Execute (F5)

### 2️⃣ Update credentials in Django Settings

**File:** `milkman/settings.py` (Lines 78-92)

**Update these values:**
```python
'USER': 'sa',                    # ← Your SQL Server username
'PASSWORD': 'your_password',     # ← Your SQL Server password
'HOST': 'localhost',             # ← Your SQL Server address
'PORT': '1433',                  # ← Keep as is (default SQL Server port)
```

### 3️⃣ Find Your ODBC Driver Version

**Method 1: Windows Control Panel**
- Control Panel → Administrative Tools → ODBC Data Sources → Drivers tab
- Look for "ODBC Driver XX for SQL Server"

**Method 2: Common drivers**
- ODBC Driver 17 for SQL Server ← Most common
- ODBC Driver 13 for SQL Server
- SQL Server Native Client 11.0

**Update in settings.py:**
```python
'driver': 'ODBC Driver 17 for SQL Server',  # ← Match your driver
```

### 4️⃣ Test Connection

**Run in terminal:**
```bash
cd d:\ECOM-TRAE\MilkWala\milkman
python manage.py dbshell
```

**Expected output:**
```
1>
```
(SQL Server command prompt)

Type `exit` to quit.

### 5️⃣ Create Superuser

```bash
python manage.py createsuperuser
```

### 6️⃣ Start Server

```bash
python manage.py runserver
```

### 7️⃣ Access Admin Interface

Open browser: **http://localhost:8000/api/admin-panel/login/**

---

## 📊 Database Contents (After Schema Script)

### Tables Created
1. ✅ auth_user (Django system)
2. ✅ api_admin
3. ✅ api_customer (5 sample records)
4. ✅ api_category (3 sample records)
5. ✅ api_product (7 sample records)
6. ✅ api_subscription (5 sample records)

### Sample Data Included
- **5 Customers** with contact info
- **3 Milk Types** (Cow, Buffalo, Sheep)
- **7 Products** with pricing
- **5 Active/Paused Subscriptions**

---

## 🔗 Quick SQL Commands

```sql
-- Switch to MilkWala database
USE MilkWala;

-- View all customers
SELECT * FROM api_customer;

-- View all products with category
SELECT p.name, c.name as category, p.price, p.stock
FROM api_product p
JOIN api_category c ON p.category_id = c.id;

-- View all subscriptions
SELECT s.id, cust.name, prod.name, s.frequency, s.status
FROM api_subscription s
JOIN api_customer cust ON s.customer_id = cust.id
JOIN api_product prod ON s.product_id = prod.id;

-- Count all records
SELECT 'Customers' as [Table], COUNT(*) as Count FROM api_customer
UNION ALL
SELECT 'Categories', COUNT(*) FROM api_category
UNION ALL
SELECT 'Products', COUNT(*) FROM api_product
UNION ALL
SELECT 'Subscriptions', COUNT(*) FROM api_subscription;
```

---

## ⚙️ Configuration Variations

### Linux/Mac Local Server
```python
'HOST': 'localhost',
```

### Windows Local Named Instance
```python
'HOST': 'COMPUTERNAME\\SQLEXPRESS',
```

### Remote Server (IP)
```python
'HOST': '192.168.1.100',
'PORT': '1433',
```

### Remote Server (Domain)
```python
'HOST': 'server.example.com',
'PORT': '1433',
```

### With Windows Authentication
```python
'HOST': 'localhost',
# Remove 'USER' and 'PASSWORD'
```

---

## 🆘 Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| `ODBC driver not found` | Download from Microsoft, or check driver name in Control Panel |
| `Login failed for user 'sa'` | Check password, enable SQL Auth in SQL Server properties |
| `Connection refused` | Check SQL Server is running, check HOST/PORT |
| `Database 'MilkWala' does not exist` | Run the schema SQL script in SSMS |
| `Port already in use` | Use `python manage.py runserver 8001` |

---

## 📁 Files Provided

1. **MilkWala_Database_Schema.sql**
   - Complete SQL script for database creation
   - Sample data included
   - Ready to run in SSMS

2. **SQL_SERVER_SETUP_GUIDE.md**
   - Detailed setup instructions
   - Troubleshooting guide
   - Connection string examples

3. **SQL_SERVER_QUICK_REFERENCE.md** (this file)
   - Quick checklist
   - Common commands
   - Configuration variations

4. **milkman/settings.py** (Updated)
   - DATABASE configuration changed to SQL Server
   - Ready to customize with your credentials

---

## ✨ Features Ready to Use

✅ Admin login system
✅ Dashboard with statistics
✅ Customer CRUD operations
✅ Category management
✅ Product management
✅ Subscription management
✅ Search and filtering
✅ Form validation
✅ Error handling
✅ User feedback messages

---

## 🎯 Expected Workflow

1. **Create Database** (Run SQL script)
   ↓
2. **Update Django Credentials** (Edit settings.py)
   ↓
3. **Test Connection** (python manage.py dbshell)
   ↓
4. **Create Superuser** (python manage.py createsuperuser)
   ↓
5. **Start Server** (python manage.py runserver)
   ↓
6. **Login** (http://localhost:8000/api/admin-panel/login/)
   ↓
7. **Manage Data** (Add, edit, delete records)

---

## 📞 Support Resources

- **Setting.py Location:** `d:\ECOM-TRAE\MilkWala\milkman\milkman\settings.py`
- **Database Schema:** `d:\ECOM-TRAE\MilkWala\milkman\MilkWala_Database_Schema.sql`
- **Project Root:** `d:\ECOM-TRAE\MilkWala\milkman\`
- **Django Docs:** https://docs.djangoproject.com/
- **MSSQL-Django:** https://github.com/microsoft/mssql-django

---

**Status:** ✅ Ready to Configure
**Next Action:** Run MilkWala_Database_Schema.sql in SSMS
