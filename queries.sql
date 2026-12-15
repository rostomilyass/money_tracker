-- Active: 1796983161342@@127.0.0.1@3306@money_tracker
SELECT * FROM transactions;
SELECT * FROM transactions WHERE TYPE = 'income';
SELECT * FROM transactions WHERE TYPE = 'expense';
SELECT * FROM transactions WHERE amount > 500;
SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-02-10' AND '2026-03-12';
SELECT * FROM transactions WHERE category_id=5;
SELECT * FROM transactions WHERE description LIKE "%salaire%";
SELECT * FROM transactions ORDER BY transaction_date DESC;
SELECT * FROM transactions ORDER BY amount ASC;
SELECT * FROM transactions ORDER BY amount DESC LIMIT 5;
SELECT * FROM transactions ORDER BY id DESC LIMIT 10;