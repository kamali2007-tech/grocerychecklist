-- Grocery App Database Schema
-- This file contains the complete database structure for the grocery application

-- Users table - stores user account information
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    profile_image VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP NULL
);

-- User preferences table - stores user settings and preferences
CREATE TABLE user_preferences (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    language VARCHAR(5) DEFAULT 'en',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    dark_mode BOOLEAN DEFAULT FALSE,
    default_store_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Shopping lists table - stores user's shopping lists
CREATE TABLE shopping_lists (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    is_shared BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Categories table - stores item categories
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    icon VARCHAR(50),
    color VARCHAR(7) DEFAULT '#10B981',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Items table - stores individual items
CREATE TABLE items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category_id INT,
    description TEXT,
    image_url VARCHAR(255),
    barcode VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Shopping list items table - stores items in shopping lists
CREATE TABLE shopping_list_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    shopping_list_id INT NOT NULL,
    item_id INT,
    custom_name VARCHAR(100),
    quantity VARCHAR(50) DEFAULT '1',
    unit VARCHAR(20),
    is_purchased BOOLEAN DEFAULT FALSE,
    priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
    notes TEXT,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    purchased_at TIMESTAMP NULL,
    FOREIGN KEY (shopping_list_id) REFERENCES shopping_lists(id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE SET NULL
);

-- Pantry stock table - stores user's pantry inventory
CREATE TABLE pantry_stock (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    item_id INT,
    custom_name VARCHAR(100),
    quantity DECIMAL(10,2) DEFAULT 1,
    unit VARCHAR(20),
    purchase_date DATE,
    expiry_date DATE,
    storage_location VARCHAR(50),
    notes TEXT,
    is_expired BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE SET NULL
);

-- Stores table - stores information about grocery stores
CREATE TABLE stores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    address TEXT NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    country VARCHAR(50) DEFAULT 'USA',
    phone VARCHAR(20),
    website VARCHAR(255),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- User stores table - stores user's favorite stores
CREATE TABLE user_stores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    store_id INT NOT NULL,
    is_favorite BOOLEAN DEFAULT FALSE,
    is_default BOOLEAN DEFAULT FALSE,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (store_id) REFERENCES stores(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_store (user_id, store_id)
);

-- Expenses table - stores user's shopping expenses
CREATE TABLE expenses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    store_id INT,
    amount DECIMAL(10,2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    purchase_date DATE NOT NULL,
    receipt_image VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (store_id) REFERENCES stores(id) ON DELETE SET NULL
);

-- Expense items table - stores individual items in expenses
CREATE TABLE expense_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    expense_id INT NOT NULL,
    item_id INT,
    custom_name VARCHAR(100),
    quantity DECIMAL(10,2) DEFAULT 1,
    unit VARCHAR(20),
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    FOREIGN KEY (expense_id) REFERENCES expenses(id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE SET NULL
);

-- User sessions table - stores user login sessions
CREATE TABLE user_sessions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    session_token VARCHAR(255) UNIQUE NOT NULL,
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert default categories
INSERT INTO categories (name, description, icon, color) VALUES
('Produce', 'Fresh fruits and vegetables', 'apple', '#10B981'),
('Dairy & Eggs', 'Milk, cheese, yogurt, eggs', 'milk', '#3B82F6'),
('Meat & Seafood', 'Fresh meat, poultry, fish', 'fish', '#EF4444'),
('Pantry Staples', 'Rice, pasta, canned goods', 'package', '#F59E0B'),
('Beverages', 'Drinks, juices, water', 'coffee', '#8B5CF6'),
('Snacks', 'Chips, cookies, crackers', 'cookie', '#F97316'),
('Frozen', 'Frozen foods and ice cream', 'snowflake', '#06B6D4'),
('Bakery', 'Bread, pastries, baked goods', 'croissant', '#84CC16'),
('Health & Beauty', 'Personal care items', 'heart', '#EC4899'),
('Household', 'Cleaning supplies, paper products', 'home', '#6B7280');

-- Insert sample stores
INSERT INTO stores (name, address, city, state, zip_code, phone, latitude, longitude) VALUES
('City Market', '123 Main St', 'Chennai', 'Tamil Nadu', '600001', '+91-44-1234-5678', 13.0827, 80.2707),
('FreshMart', '456 Oak Ave', 'Chennai', 'Tamil Nadu', '600002', '+91-44-2345-6789', 13.0830, 80.2710),
('Reliance Fresh', '789 Pine Ln', 'Chennai', 'Tamil Nadu', '600003', '+91-44-3456-7890', 13.0833, 80.2713),
('Walmart', '321 Commerce St', 'Chennai', 'Tamil Nadu', '600004', '+91-44-4567-8901', 13.0836, 80.2716),
('Corner Store', '654 Local Rd', 'Chennai', 'Tamil Nadu', '600005', '+91-44-5678-9012', 13.0839, 80.2719);

-- Insert sample items
INSERT INTO items (name, category_id, description, barcode) VALUES
('Apples', 1, 'Fresh red apples', '1234567890123'),
('Bananas', 1, 'Fresh yellow bananas', '1234567890124'),
('Milk', 2, 'Fresh whole milk', '1234567890125'),
('Eggs', 2, 'Farm fresh eggs', '1234567890126'),
('Chicken Breast', 3, 'Fresh chicken breast', '1234567890127'),
('Rice', 4, 'Basmati rice', '1234567890128'),
('Pasta', 4, 'Spaghetti pasta', '1234567890129'),
('Bread', 8, 'Whole wheat bread', '1234567890130'),
('Yogurt', 2, 'Greek yogurt', '1234567890131'),
('Orange Juice', 5, 'Fresh orange juice', '1234567890132');

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_shopping_lists_user_id ON shopping_lists(user_id);
CREATE INDEX idx_shopping_list_items_list_id ON shopping_list_items(shopping_list_id);
CREATE INDEX idx_pantry_stock_user_id ON pantry_stock(user_id);
CREATE INDEX idx_expenses_user_id ON expenses(user_id);
CREATE INDEX idx_expenses_date ON expenses(purchase_date);
CREATE INDEX idx_user_sessions_token ON user_sessions(session_token);
CREATE INDEX idx_user_sessions_user_id ON user_sessions(user_id);
