# 🔴 START HERE: SQL Server Integration Guide

> **Read this first before doing anything else!**

---

## 📌 What You Need to Do

Your Django application is ready to connect to SQL Server. Follow these steps:

---

## ⭐ STEP-BY-STEP INSTRUCTIONS

### **STEP 1: Create Database (5 minutes)**

**What:** Run SQL script to create database in SSMS
**File:** `MilkWala_Database_Schema.sql`

#### 1.1 Open SQL Server Management Studio
```
Start Menu → Search "SQL Server Management Studio"
           → Click to open SSMS
```

#### 1.2 Connect to Your SQL Server
```
In "Connect to Server" dialog:
- Server name: localhost (or your server)
- Authentication: SQL Server Authentication
- Login: sa (or your admin user)
- Password: (your password)
Click: Connect
```

#### 1.3 Create Database
```
Step 1: Go to File → Open → File
Step 2: Select: MilkWala_Database_Schema.sql
Step 3: Click Open
Step 4: Click "Execute" button (or press F5)
Step 5: Wait for "Commands completed successfully"
```

#### 1.4 Verify Database Created
```
In SSMS left panel:
→ Expand "Databases" folder
→ You should see "MilkWala" database
→ Expand "MilkWala" → "Tables"
→ You should see: api_customer, api_product, etc.
```

✅ **If you see the tables, you're good!**

---

### **STEP 2: Update Django Settings (2 minutes)**

**What:** Update database credentials in Django
**File:** `d:\ECOM-TRAE\MilkWala\milkman\milkman\settings.py`

#### 2.1 Open settings.py in a text editor
```
- Notepad
- VS Code
- Or any text editor
```

Location: `d:\ECOM-TRAE\MilkWala\milkman\milkman\settings.py`

#### 2.2 Find Lines 77-92 (DATABASES section)

You'll see:
```python
DATABASES = {
    'default': {
        'ENGINE': 'mssql',
        'NAME': 'MilkWala',
        'USER': 'sa',  # ← Change this
        'PASSWORD': 'your_password',  # ← Change this
        'HOST': 'localhost',  # ← Change if different
        'PORT': '1433',  # ← Keep as is
        'OPTIONS': {
            'driver': 'ODBC Driver 17 for SQL Server',  # ← Check this
        },
    }
}
```

#### 2.3 Change These Values

| Line | Current | Change To | Example |
|------|---------|-----------|---------|
| USER | `'sa'` | Your SQL username | `'sa'` or `'admin'` |
| PASSWORD | `'your_password'` | Your SQL password | `'MyPassword123'` |
| HOST | `'localhost'` | Your server address | `'localhost'` or `'192.168.1.100'` |
| PORT | `'1433'` | Keep same unless custom | `'1433'` |
| driver | `'ODBC Driver 17...'` | Your ODBC driver installed | See Step 2.4 |

#### 2.4 Check Your ODBC Driver Version (Optional)

If you're not sure which driver you have:

**Option A: Check Control Panel**
1. Windows Control Panel
2. Search for "ODBC"
3. Click "ODBC Data Sources"
4. Click the "Drivers" tab
5. Look for "ODBC Driver XX for SQL Server"
6. Note the number (17, 13, etc.)
7. Update in settings.py: `'driver': 'ODBC Driver 17 for SQL Server'`

**Option B: Common Drivers** (try these)
- `'ODBC Driver 17 for SQL Server'` ← Most common
- `'ODBC Driver 13 for SQL Server'`
- `'SQL Server Native Client 11.0'`

#### 2.5 Save the File
```
Ctrl + S (in most editors)
Or File → Save
```

✅ **If file saved, you're good!**

---

### **STEP 3: Test Connection (1 minute)**

**What:** Verify Django can connect to SQL Server
**Where:** Terminal/Command Prompt

#### 3.1 Open Terminal
```
Windows: Search "Command Prompt" or "PowerShell"
         Click to open
```

#### 3.2 Navigate to Project
```bash
cd d:\ECOM-TRAE\MilkWala\milkman
```

#### 3.3 Test Connection
```bash
python manage.py dbshell
```

#### 3.4 Expected Output
```
1>
```

(You should see a SQL prompt like `1>`)

#### 3.5 Exit
```
Type: exit
Press: Enter
```

**✅ If you saw `1>` prompt, connection works!**

**If you see error:**
- Check username/password are correct
- Check SQL Server is running
- Check ODBC driver name is correct

---

### **STEP 4: Create Admin User (2 minutes)**

**What:** Create superuser account to login
**Where:** Terminal

#### 4.1 In Terminal (same location), Run:
```bash
python manage.py createsuperuser
```

#### 4.2 Answer the Prompts
```
Username: admin
Email: admin@example.com
Password: admin123
Password (again): admin123
Superuser created successfully!
```

**Note down these credentials! You'll need them to login.**

✅ **If you see "Superuser created successfully!", you're good!**

---

### **STEP 5: Start Server (1 minute)**

**What:** Start Django development server
**Where:** Terminal

#### 5.1 In Terminal, Run:
```bash
python manage.py runserver
```

#### 5.2 Expected Output
```
Watching for file changes with StatReloader
Performing system checks...
System check identified no issues (0 silenced).
Starting development server at http://127.0.0.1:8000/
Quit the server with CONTROL-C.
```

✅ **If you see this, server is running!**

---

### **STEP 6: Login and Test (2 minutes)**

**What:** Access admin dashboard and test CRUD
**Where:** Your web browser

#### 6.1 Open Browser
```
Go to: http://localhost:8000/
```

You'll be redirected to login page automatically.

**Or directly visit:**
```
http://localhost:8000/api/admin-panel/login/
```

#### 6.2 Login
```
Username: (the one you created in Step 4)
Password: (the password you created in Step 4)
Click: Login
```

#### 6.3 You Should See
```
Dashboard page showing:
- 4 statistics cards
- Sidebar menu
- Recent customers table
```

#### 6.4 Test Add Customer
```
1. Click "Customers" in sidebar menu
2. Click "+ Add Customer" button
3. Fill form:
   Name: John Doe
   Email: john@test.com
   Phone: 9876543210
   Address: 123 Main St
   City: New York
   Postal Code: 10001
4. Click "Save"
5. You should see new customer in list
```

✅ **If customer appears in list, everything works!**

---

## 🎉 Congratulations!

You've successfully:
✅ Created SQL Server database
✅ Connected Django to SQL Server
✅ Created admin user
✅ Started development server
✅ Tested CRUD operations

---

## 📋 Summary of What Happened

### What Changed
- **Before**: Django used SQLite (local file)
- **After**: Django uses SQL Server (MilkWala database)

### What You Did
1. ✅ Ran SQL script to create MilkWala database
2. ✅ Updated Django settings with SQL Server credentials
3. ✅ Verified connection to SQL Server
4. ✅ Created superuser for admin login
5. ✅ Started Django server
6. ✅ Tested CRUD operations

### What Still Works
✅ Admin login system (better now with real database)
✅ Admin dashboard (data from SQL Server)
✅ CRUD operations (queries stored in SQL Server)
✅ REST API (28 endpoints still work)
✅ All 4 modules: Customers, Categories, Products, Subscriptions

---

## 📁 File Locations (Reference)

| File | Purpose |
|------|---------|
| `MilkWala_Database_Schema.sql` | Database creation script |
| `milkman/settings.py` | Django configuration |
| `manage.py` | Django command tool |

---

## 🆘 Troubleshooting

### Problem: "Cannot connect to server"
- Check SQL Server is running
- Verify server address is correct
- Check username/password
- Try with Windows Authentication

### Problem: "Database MilkWala does not exist"
- Run SQL script again in SSMS
- Check script executed successfully

### Problem: "ODBC driver not found"
- Download from Microsoft: www.microsoft.com
- Install ODBC Driver 17
- Update driver name in settings.py

### Problem: "Port 8000 already in use"
```bash
python manage.py runserver 8001
Then visit: http://localhost:8001/
```

---

## 📖 More Information

For more detailed information, see these files:

| File | Content |
|------|---------|
| `COMPLETE_SQL_SERVER_MIGRATION.md` | Step-by-step guide with pictures |
| `SQL_SERVER_QUICK_REFERENCE.md` | Quick checklist and commands |
| `API_ENDPOINTS_WITH_SQLSERVER.md` | API documentation |
| `DATABASE_CONFIG_OPTIONS.txt` | Different config examples |

---

## ✅ Next Steps

1. **Immediate:** Follow the 6 steps above (takes ~15 minutes)
2. **Then:** Test adding/editing/deleting records
3. **Optional:** Explore REST API at http://localhost:8000/api/
4. **Production:** Implement proper backups and security

---

## 🎯 That's It!

You now have:
- ✅ Django application
- ✅ SQL Server database
- ✅ Admin interface with login
- ✅ Full CRUD capabilities
- ✅ REST API ready
- ✅ All working together!

**Happy coding!** 🚀

---

**Questions?** Check the other documentation files in this folder.

**Still stuck?** The detailed guide is in: `COMPLETE_SQL_SERVER_MIGRATION.md`
