CREATE DATABASE IF NOT EXISTS khans_mart CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE khans_mart;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(30),
  address TEXT,
  role ENUM('customer','admin') DEFAULT 'customer',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  icon VARCHAR(20) DEFAULT '🛒'
);

CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_id INT,
  name VARCHAR(160) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  image VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  address TEXT NOT NULL,
  phone VARCHAR(30) NOT NULL,
  status ENUM('Pending','Confirmed','Packed','Out for delivery','Delivered','Cancelled') DEFAULT 'Pending',
  payment_method VARCHAR(40) DEFAULT 'Cash on Delivery',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT,
  product_name VARCHAR(160) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  quantity INT NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);

INSERT IGNORE INTO categories (id,name,icon) VALUES
(1,'Fruits & Vegetables','🥬'),(2,'Dairy & Bakery','🥛'),(3,'Snacks','🍪'),
(4,'Beverages','🥤'),(5,'Household','🧹'),(6,'Personal Care','🧴'),(7,'Grocery','🌾');

INSERT INTO products (category_id,name,description,price,stock,image) VALUES
(1,'Fresh Bananas','Fresh seasonal bananas, per dozen',220,40,'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=600'),
(1,'Red Apples','Crisp red apples, per kg',380,30,'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=600'),
(1,'Fresh Tomatoes','Farm fresh tomatoes, per kg',150,50,'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=600'),
(2,'Fresh Milk','Full cream milk, 1 litre',280,35,'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=600'),
(2,'White Bread','Freshly baked bread loaf',160,25,'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=600'),
(3,'Potato Chips','Classic salted potato chips',100,60,'https://images.unsplash.com/photo-1566478989037-eec170784d0b?w=600'),
(4,'Orange Juice','Refreshing orange juice, 1 litre',320,20,'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=600'),
(5,'Dishwashing Liquid','Lemon dishwashing liquid',250,18,'https://images.unsplash.com/photo-1585421514738-01798e348b17?w=600'),
(6,'Shampoo','Daily care shampoo bottle',450,15,'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=600'),
(7,'Basmati Rice','Premium basmati rice, 1 kg',420,40,'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=600');
