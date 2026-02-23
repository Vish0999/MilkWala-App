-- =========================================
-- MILKWALA MILK DELIVERY SYSTEM DATABASE
-- SQL Server Script to Create All Tables
-- Database Name: MilkWala
-- =========================================

-- Create Database
CREATE DATABASE MilkWala;
GO

-- Use the database
USE MilkWala;
GO

-- =========================================
-- 1. AUTH_USER TABLE (Django User Table)
-- =========================================
CREATE TABLE [auth_user] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [password] NVARCHAR(128) NOT NULL,
    [last_login] DATETIME NULL,
    [is_superuser] BIT NOT NULL DEFAULT 0,
    [username] NVARCHAR(150) NOT NULL UNIQUE,
    [first_name] NVARCHAR(150) NOT NULL DEFAULT '',
    [last_name] NVARCHAR(150) NOT NULL DEFAULT '',
    [email] NVARCHAR(254) NOT NULL DEFAULT '',
    [is_staff] BIT NOT NULL DEFAULT 0,
    [is_active] BIT NOT NULL DEFAULT 1,
    [date_joined] DATETIME NOT NULL
);
GO

-- Create index on username
CREATE INDEX [auth_user_username] ON [auth_user]([username]);
GO

-- =========================================
-- 2. ADMIN TABLE
-- =========================================
CREATE TABLE [api_admin] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [user_id] INT NOT NULL UNIQUE,
    [phone] NVARCHAR(20) NOT NULL,
    [created_at] DATETIME NOT NULL DEFAULT GETDATE(),
    [updated_at] DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [FK_api_admin_user] FOREIGN KEY ([user_id]) REFERENCES [auth_user]([id]) ON DELETE CASCADE
);
GO

-- Create indexes
CREATE INDEX [api_admin_user_id] ON [api_admin]([user_id]);
GO

-- =========================================
-- 3. CUSTOMER TABLE
-- =========================================
CREATE TABLE [api_customer] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(100) NOT NULL,
    [email] NVARCHAR(254) NOT NULL UNIQUE,
    [phone] NVARCHAR(20) NOT NULL,
    [address] NVARCHAR(255) NOT NULL,
    [city] NVARCHAR(100) NOT NULL,
    [postal_code] NVARCHAR(20) NOT NULL,
    [created_at] DATETIME NOT NULL DEFAULT GETDATE(),
    [updated_at] DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Create indexes
CREATE INDEX [api_customer_email] ON [api_customer]([email]);
CREATE INDEX [api_customer_name] ON [api_customer]([name]);
GO

-- =========================================
-- 4. CATEGORY TABLE
-- =========================================
CREATE TABLE [api_category] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(50) NOT NULL,
    [description] NVARCHAR(255) NOT NULL DEFAULT '',
    [created_at] DATETIME NOT NULL DEFAULT GETDATE(),
    [updated_at] DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Create indexes
CREATE INDEX [api_category_name] ON [api_category]([name]);
GO

-- =========================================
-- 5. PRODUCT TABLE
-- =========================================
CREATE TABLE [api_product] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(100) NOT NULL,
    [category_id] INT NOT NULL,
    [quantity] NVARCHAR(50) NOT NULL,
    [price] DECIMAL(10, 2) NOT NULL,
    [stock] INT NOT NULL,
    [is_active] BIT NOT NULL DEFAULT 1,
    [description] NVARCHAR(255) NOT NULL DEFAULT '',
    [created_at] DATETIME NOT NULL DEFAULT GETDATE(),
    [updated_at] DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [FK_api_product_category] FOREIGN KEY ([category_id]) REFERENCES [api_category]([id]) ON DELETE CASCADE
);
GO

-- Create indexes
CREATE INDEX [api_product_category_id] ON [api_product]([category_id]);
CREATE INDEX [api_product_name] ON [api_product]([name]);
CREATE INDEX [api_product_is_active] ON [api_product]([is_active]);
GO

-- =========================================
-- 6. SUBSCRIPTION TABLE
-- =========================================
CREATE TABLE [api_subscription] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [customer_id] INT NOT NULL,
    [product_id] INT NOT NULL,
    [frequency] NVARCHAR(50) NOT NULL,
    [quantity_per_delivery] INT NOT NULL,
    [price] DECIMAL(10, 2) NOT NULL,
    [status] NVARCHAR(50) NOT NULL DEFAULT 'active',
    [start_date] DATE NOT NULL,
    [end_date] DATE NULL,
    [created_at] DATETIME NOT NULL DEFAULT GETDATE(),
    [updated_at] DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [FK_api_subscription_customer] FOREIGN KEY ([customer_id]) REFERENCES [api_customer]([id]) ON DELETE CASCADE,
    CONSTRAINT [FK_api_subscription_product] FOREIGN KEY ([product_id]) REFERENCES [api_product]([id]) ON DELETE CASCADE
);
GO

-- Create indexes
CREATE INDEX [api_subscription_customer_id] ON [api_subscription]([customer_id]);
CREATE INDEX [api_subscription_product_id] ON [api_subscription]([product_id]);
CREATE INDEX [api_subscription_status] ON [api_subscription]([status]);
GO

-- =========================================
-- 7. DJANGO SESSIONS TABLE (for session management)
-- =========================================
CREATE TABLE [django_session] (
    [session_key] VARCHAR(40) PRIMARY KEY,
    [session_data] NVARCHAR(MAX) NOT NULL,
    [expire_date] DATETIME NOT NULL
);
GO

-- Create indexes
CREATE INDEX [django_session_expire_date] ON [django_session]([expire_date]);
GO

-- =========================================
-- 8. SETUP SAMPLE DATA (Optional)
-- =========================================

-- Insert Categories
INSERT INTO [api_category] ([name], [description]) VALUES
('Cow Milk', 'Fresh milk from cow'),
('Buffalo Milk', 'Nutritious buffalo milk'),
('Sheep Milk', 'Premium sheep milk');
GO

-- Insert Products
INSERT INTO [api_product] ([name], [category_id], [quantity], [price], [stock], [is_active], [description]) VALUES
('Cow Milk 1L', 1, '1L', 50.00, 100, 1, 'Pure cow milk 1 liter'),
('Cow Milk 2L', 1, '2L', 90.00, 80, 1, 'Pure cow milk 2 liters'),
('Buffalo Milk 1L', 2, '1L', 60.00, 50, 1, 'Nutritious buffalo milk 1 liter'),
('Buffalo Milk 500ml', 2, '500ml', 35.00, 120, 1, 'Buffalo milk 500ml'),
('Sheep Milk 250ml', 3, '250ml', 40.00, 60, 1, 'Premium sheep milk 250ml');
GO

-- =========================================
-- SCRIPT COMPLETED SUCCESSFULLY
-- =========================================
-- Run this script in SQL Server Management Studio (SSMS)
-- Database: MilkWala
-- Tables Created: 8
-- Sample Data Inserted: Categories and Products
-- =========================================
