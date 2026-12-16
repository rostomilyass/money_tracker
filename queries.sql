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
SELECT SUM(amount) AS total_revenus FROM transactions WHERE TYPE = 'income';
SELECT SUM(amount) AS total_depenses FROM transactions WHERE TYPE = 'expense';
SELECT 
    (SELECT SUM(amount) AS total_revenus FROM transactions WHERE TYPE = 'income') -
    (SELECT SUM(amount) AS total_depenses FROM transactions WHERE TYPE = 'expense') AS solde_actuel;
SELECT SUM(amount) AS total_transac FROM transactions;
SELECT ROUND(AVG(amount), 2) AS moyen_depenses FROM transactions WHERE TYPE = 'expense';
SELECT MAX(amount) AS max_depenses FROM transactions WHERE TYPE = 'expense';
SELECT MIN(amount) AS min_depenses FROM transactions WHERE TYPE = 'expense';
SELECT SUM(amount) AS total_depenses_avril FROM transactions WHERE TYPE = 'expense' AND transaction_date >= '2026-04-01' 
AND transaction_date < '2026-05-01';
SELECT SUM(amount) AS total_depenses_january FROM transactions WHERE TYPE = 'income' AND transaction_date >= '2026-01-01' 
AND transaction_date < '2026-02-01';