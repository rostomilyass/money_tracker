-- Active: 1796983161342@@127.0.0.1@3306@money_tracker
DROP DATABASE if EXISTS money_tracker;
CREATE DATABASE money_tracker;
USE money_tracker;
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL
);
DESCRIBE categories;

CREATE TABLE IF NOT EXISTS transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    type ENUM('income', 'expense') NOT NULL,
    description VARCHAR(255) NULL,
    transaction_date DATE NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
DESCRIBE transactions;

ALTER TABLE transactions ADD CONSTRAINT amount_check check(amount>0);
SHOW create TABLE transactions;

