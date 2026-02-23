-- ======================================
-- MilkWala Database Schema for SQL Server
-- ======================================
-- Create this database in SQL Server Management Studio (SSMS)
-- Copy and paste all code into a new query, then execute

-- Switch to MilkWala database (database should already exist)
USE MilkWala;
GO

-- ======================================
-- Drop existing tables (optional - comment out if you want to keep existing data)
-- ======================================
-- DROP TABLE IF EXISTS api_subscription;
-- DROP TABLE IF EXISTS api_product;
-- DROP TABLE IF EXISTS api_category;
-- DROP TABLE IF EXISTS api_customer;
-- DROP TABLE IF EXISTS api_admin;
-- GO

-- ======================================
-- Step 1: Create Admin Table
-- ======================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'api_admin')
BEGIN
    CREATE TABLE api_admin (
        id INT PRIMARY KEY IDENTITY(1,1),
        phone NVARCHAR(15) NOT NULL DEFAULT '',
        created_at DATETIME NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME NOT NULL DEFAULT GETDATE(),
        user_id INT NOT NULL UNIQUE
    );
    CREATE INDEX idx_admin_user ON api_admin(user_id);
    PRINT 'Table api_admin created successfully';
END
ELSE
BEGIN
    PRINT 'Table api_admin already exists';
END
GO

-- ======================================
-- Step 2: Create Customer Table
-- ======================================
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
    PRINT 'Table api_customer created successfully';
END
ELSE
BEGIN
    PRINT 'Table api_customer already exists';
END
GO

-- ======================================
-- Step 3: Create Category Table
-- ======================================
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
    PRINT 'Table api_category created successfully';
END
ELSE
BEGIN
    PRINT 'Table api_category already exists';
END
GO

-- ======================================
-- Step 4: Create Product Table
-- ======================================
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
        category_id INT NOT NULL
    );
    CREATE INDEX idx_product_category ON api_product(category_id);
    CREATE INDEX idx_product_name ON api_product(name);
    CREATE INDEX idx_product_active ON api_product(is_active);
    PRINT 'Table api_product created successfully';
END
ELSE
BEGIN
    PRINT 'Table api_product already exists';
END
GO

-- ======================================
-- Step 5: Create Subscription Table
-- ======================================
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
        product_id INT NOT NULL
    );
    CREATE INDEX idx_subscription_customer ON api_subscription(customer_id);
    CREATE INDEX idx_subscription_product ON api_subscription(product_id);
    CREATE INDEX idx_subscription_status ON api_subscription(status);
    PRINT 'Table api_subscription created successfully';
END
ELSE
BEGIN
    PRINT 'Table api_subscription already exists';
END
GO

-- ======================================
-- Verification Query
-- ======================================
PRINT '';
PRINT 'Database setup complete!';
PRINT 'Created tables:';
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'dbo' AND TABLE_NAME LIKE 'api_%'
ORDER BY TABLE_NAME;
GO
