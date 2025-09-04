CREATE DATABASE IF NOT EXISTS transactions;
USE transactions;
CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    description VARCHAR(255),
    amount INT,
    date DATE NOT NULL
);
CREATE USER IF NOT EXISTS 'expense'@'%' IDENTIFIED BY 'ExpenseApp@1';
GRANT ALL ON transactions.* to 'expense'@'%';
FLUSH PRIVILEGES;