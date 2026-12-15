# Khan's Mart — Setup Guide

A full-stack grocery e-commerce application built with HTML, CSS, JavaScript, Node.js, Express and MySQL.

## Requirements
- Node.js (LTS)
- XAMPP (MySQL)
- VS Code

## 1. Database setup
1. Open XAMPP Control Panel and start **MySQL**.
2. Open `http://localhost/phpmyadmin`.
3. Choose **Import** and select this project's `db.sql` file.
4. Click **Import/Go**. This creates the `khans_mart` database and sample categories/products.

## 2. Configure the project
1. Open the `khans-mart` folder in VS Code.
2. In the terminal run:
   ```bash
   npm install
   ```
3. Copy `.env.example` and rename the copy to `.env`.
4. If your XAMPP MySQL has a password, put it in `DB_PASSWORD` in `.env`.
5. Change `JWT_SECRET` to a long private random value.

## 3. Create the first admin
1. Register a normal account through `http://localhost:3000/login.html`.
2. Open phpMyAdmin → `khans_mart` → `users` → SQL.
3. Run this query, replacing the email with the account you registered:
   ```sql
   UPDATE users SET role='admin' WHERE email='your-email@example.com';
   ```
4. Log out and log back in. The Admin link will appear.

## 4. Run
In VS Code terminal:
```bash
npm start
```
Open **http://localhost:3000** in your browser.

## Included features
- Customer registration and login (bcrypt password hashing, JWT sessions)
- Product catalogue, category filters and search
- Cart stored in the browser
- Checkout with Cash on Delivery
- Order history and order status
- Admin product create, edit and delete
- Admin order list and status management
- MySQL stock validation and transaction-based order placement

## Important notes
- Product image links use remote Unsplash images, so an internet connection is needed for those images. The application itself runs locally.
- This is a university/demo application. Before real public deployment, add stronger validation, rate limiting, secure HTTPS cookies/token handling, CSRF protection where applicable, logging, backups, and a proper payment/shipping integration.
- Do not publish your `.env` file or share your JWT secret.
