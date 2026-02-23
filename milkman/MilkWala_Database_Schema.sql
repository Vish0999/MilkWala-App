-- ======================================
-- MilkWala Database Schema for SQL Server
-- ======================================
-- Create this database in SQL Server Management Studio (SSMS)
-- Run all queries in sequence

-- Step 1: Create Database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'MilkWala')
BEGIN
    CREATE DATABASE MilkWala;
END
GO

-- Switch to MilkWala database
USE MilkWala;
GO

-- Step 2: Create Django Auth User Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'auth_user')
BEGIN
    CREATE TABLE auth_user (
        id INT PRIMARY KEY IDENTITY(1,1),
        password NVARCHAR(MAX) NOT NULL,
        last_login DATETIME NULL,
        is_superuser BIT NOT NULL DEFAULT 0,
        username NVARCHAR(150) NOT NULL UNIQUE,
        first_name NVARCHAR(150) NOT NULL DEFAULT '',
        last_name NVARCHAR(150) NOT NULL DEFAULT '',
        email NVARCHAR(254) NOT NULL DEFAULT '',
        is_staff BIT NOT NULL DEFAULT 0,
        is_active BIT NOT NULL DEFAULT 1,
        date_joined DATETIME NOT NULL DEFAULT GETDATE()
    );
    CREATE INDEX idx_username ON auth_user(username);
END
GO

-- Step 3: Create Admin Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'api_admin')
BEGIN
    CREATE TABLE api_admin (
        id INT PRIMARY KEY IDENTITY(1,1),
        phone NVARCHAR(15) NOT NULL DEFAULT '',
        created_at DATETIME NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME NOT NULL DEFAULT GETDATE(),
        user_id INT NOT NULL UNIQUE,
        CONSTRAINT fk_admin_user FOREIGN KEY (user_id) REFERENCES auth_user(id)
    );
    CREATE INDEX idx_admin_user ON api_admin(user_id);
END
GO

-- Step 4: Create Customer Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'api_customer')
BEGIN
    CREATE TABLE api_customer (
        id INT PRIMARY KEY IDENTITY(1,1),
        name NVARCHAR(255) NOT NULL,
        email NVARCHAR(254) NOT NULL UNIQUE,
        phone NVARCHAR(15) NOT NULL,
        address NVARCHAR(MAX) NOT NULL,
        city NVARCHAR(100) NOT NULL,
        postal_code NVARCHAR(10) NOT NULL,
        created_at DATETIME NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME NOT NULL DEFAULT GETDATE()
    );
    CREATE INDEX idx_customer_email ON api_customer(email);
    CREATE INDEX idx_customer_name ON api_customer(name);
END
GO

-- Step 5: Create Category Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'api_category')
BEGIN
    CREATE TABLE api_category (
        id INT PRIMARY KEY IDENTITY(1,1),
        name NVARCHAR(100) NOT NULL UNIQUE,
        description NVARCHAR(MAX) NOT NULL DEFAULT '',
        created_at DATETIME NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME NOT NULL DEFAULT GETDATE()
    );
    CREATE INDEX idx_category_name ON api_category(name);
END
GO

-- Step 6: Create Product Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'api_product')
BEGIN
    CREATE TABLE api_product (
        id INT PRIMARY KEY IDENTITY(1,1),
        name NVARCHAR(255) NOT NULL,
        quantity NVARCHAR(10) NOT NULL,
        price DECIMAL(10, 2) NOT NULL,
        description NVARCHAR(MAX) NOT NULL DEFAULT '',
        stock INT NOT NULL DEFAULT 0,
        is_active BIT NOT NULL DEFAULT 1,
        created_at DATETIME NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME NOT NULL DEFAULT GETDATE(),
        category_id INT NOT NULL,
        CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES api_category(id)
    );
    CREATE INDEX idx_product_category ON api_product(category_id);
    CREATE INDEX idx_product_name ON api_product(name);
    CREATE INDEX idx_product_active ON api_product(is_active);
END
GO

-- Step 7: Create Subscription Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'api_subscription')
BEGIN
    CREATE TABLE api_subscription (
        id INT PRIMARY KEY IDENTITY(1,1),
        frequency NVARCHAR(10) NOT NULL,
        quantity_per_delivery INT NOT NULL DEFAULT 1,
        price DECIMAL(10, 2) NOT NULL,
        status NVARCHAR(20) NOT NULL DEFAULT 'active',
        start_date DATETIME NOT NULL DEFAULT GETDATE(),
        end_date DATETIME NULL,
        created_at DATETIME NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME NOT NULL DEFAULT GETDATE(),
        customer_id INT NOT NULL,
        product_id INT NOT NULL,
        CONSTRAINT fk_subscription_customer FOREIGN KEY (customer_id) REFERENCES api_customer(id),
        CONSTRAINT fk_subscription_product FOREIGN KEY (product_id) REFERENCES api_product(id)
    );
    CREATE INDEX idx_subscription_customer ON api_subscription(customer_id);
    CREATE INDEX idx_subscription_product ON api_subscription(product_id);
    CREATE INDEX idx_subscription_status ON api_subscription(status);
END
GO

-- Step 8: Create Django User Permissions Tables (Required by Django)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'auth_permission')
BEGIN
    CREATE TABLE auth_permission (
        id INT PRIMARY KEY IDENTITY(1,1),
        name NVARCHAR(255) NOT NULL,
        content_type_id INT NOT NULL,
        codename NVARCHAR(100) NOT NULL,
        UNIQUE (content_type_id, codename)
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'auth_group')
BEGIN
    CREATE TABLE auth_group (
        id INT PRIMARY KEY IDENTITY(1,1),
        name NVARCHAR(150) NOT NULL UNIQUE
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'auth_user_groups')
BEGIN
    CREATE TABLE auth_user_groups (
        id INT PRIMARY KEY IDENTITY(1,1),
        user_id INT NOT NULL,
        group_id INT NOT NULL,
        CONSTRAINT fk_user_groups_user FOREIGN KEY (user_id) REFERENCES auth_user(id),
        CONSTRAINT fk_user_groups_group FOREIGN KEY (group_id) REFERENCES auth_group(id),
        UNIQUE (user_id, group_id)
    );
END
GO

-- Step 9: Create Content Type Table (Required by Django)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'django_content_type')
BEGIN
    CREATE TABLE django_content_type (
        id INT PRIMARY KEY IDENTITY(1,1),
        app_label NVARCHAR(100) NOT NULL,
        model NVARCHAR(100) NOT NULL,
        UNIQUE (app_label, model)
    );
END
GO

-- Step 10: Create Django Session Table (Required by Django)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'django_session')
BEGIN
    CREATE TABLE django_session (
        session_key NVARCHAR(40) PRIMARY KEY,
        session_data NVARCHAR(MAX) NOT NULL,
        expire_date DATETIME NOT NULL,
        CONSTRAINT idx_session_expire_date UNIQUE (expire_date)
    );
END
GO

-- Step 11: Create Django Migrations Table (Required by Django)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'django_migrations')
BEGIN
    CREATE TABLE django_migrations (
        id INT PRIMARY KEY IDENTITY(1,1),
        app NVARCHAR(255) NOT NULL,
        name NVARCHAR(255) NOT NULL,
        applied DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

-- ======================================
-- Sample Data (Optional - Comment out if not needed)
-- ======================================

-- Insert default admin user (password is hashed - DO NOT USE IN PRODUCTION)
-- For production, create user from Django admin panel

-- Sample Categories
INSERT INTO api_category (name, description) 
VALUES 
    ('cow', 'Fresh Cow Milk - Rich in nutrients'),
    ('buffalo', 'Creamy Buffalo Milk - High in fat content'),
    ('sheep', 'Nutrient-dense Sheep Milk - Alternative to cow milk');
GO

-- Sample Customers
INSERT INTO api_customer (name, email, phone, address, city, postal_code)
VALUES 
    ('Rajesh Kumar', 'rajesh@example.com', '9876543210', '123 Main Street', 'Delhi', '110001'),
    ('Priya Singh', 'priya@example.com', '9876543211', '456 Park Avenue', 'Mumbai', '400001'),
    ('Vikas Patel', 'vikas@example.com', '9876543212', '789 Queen Road', 'Bangalore', '560001'),
    ('Anjali Sharma', 'anjali@example.com', '9876543213', '321 Elm Street', 'Pune', '411001'),
    ('Amit Verma', 'amit@example.com', '9876543214', '654 Oak Lane', 'Hyderabad', '500001');
GO

-- Sample Products
INSERT INTO api_product (name, category_id, quantity, price, description, stock, is_active)
VALUES 
    ('Fresh Cow Milk 1L', 1, '1L', 50.00, 'Pure cow milk - Fresh and Pasteurized', 100, 1),
    ('Fresh Cow Milk 2L', 1, '2L', 95.00, 'Pure cow milk - Family Pack', 80, 1),
    ('Fresh Cow Milk 500ml', 1, '500ml', 28.00, 'Pure cow milk - Trial Pack', 150, 1),
    ('Buffalo Milk Creamy 1L', 2, '1L', 65.00, 'Rich and creamy buffalo milk', 90, 1),
    ('Buffalo Milk Creamy 2L', 2, '2L', 125.00, 'Rich and creamy buffalo milk - Family pack', 70, 1),
    ('Sheep Milk Premium 1L', 3, '1L', 80.00, 'Premium sheep milk - Nutrient rich', 60, 1),
    ('Sheep Milk Premium 500ml', 3, '500ml', 45.00, 'Premium sheep milk - Starter pack', 100, 1);
GO

-- Sample Subscriptions
INSERT INTO api_subscription (customer_id, product_id, frequency, quantity_per_delivery, price, status, start_date)
VALUES 
    (1, 1, 'weekly', 3, 150.00, 'active', GETDATE()),
    (2, 4, 'monthly', 10, 650.00, 'active', GETDATE()),
    (3, 2, 'weekly', 2, 190.00, 'active', GETDATE()),
    (4, 6, 'monthly', 5, 400.00, 'paused', GETDATE()),
    (5, 3, 'weekly', 4, 112.00, 'active', GETDATE());
GO

-- ======================================
-- Verification Queries (Run to verify setup)
-- ======================================

-- Check all tables created
/*
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'dbo';

-- Check Customer count
SELECT COUNT(*) as TotalCustomers FROM api_customer;

-- Check Category count
SELECT COUNT(*) as TotalCategories FROM api_category;

-- Check Product count
SELECT COUNT(*) as TotalProducts FROM api_product;

-- Check Subscription count
SELECT COUNT(*) as TotalSubscriptions FROM api_subscription;

-- View all customers
SELECT * FROM api_customer ORDER BY id;

-- View all categories
SELECT * FROM api_category ORDER BY id;

-- View all products with category
SELECT p.id, p.name, c.name as category, p.quantity, p.price, p.stock 
FROM api_product p 
JOIN api_category c ON p.category_id = c.id 
ORDER BY p.id;

-- View all subscriptions
SELECT s.id, cust.name as customer, prod.name as product, s.frequency, s.price, s.status 
FROM api_subscription s 
JOIN api_customer cust ON s.customer_id = cust.id 
JOIN api_product prod ON s.product_id = prod.id 
ORDER BY s.id;
*/

-- ======================================
-- Database Setup Complete!
-- ======================================
-- The MilkWala database is now ready for Django connection
-- Update Django settings.py with SQL Server connection details
-- Database Name: MilkWala
-- Tables Created: 11 (including Django system tables)
-- Sample Data: 5 Customers, 3 Categories, 7 Products, 5 Subscriptions
