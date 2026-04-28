CREATE DATABASE IF NOT EXISTS BankingSystem;
USE BankingSystem;
CREATE TABLE IF NOT EXISTS Customer(
customer_id INT primary KEY
auto_increment,
name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(20),
address VARCHAR(150)
);
create table Branch(
branch_id INT primary KEY
auto_increment,
branch_name varchar(100),
location varchar(100)
 );
 CREATE TABLE Account (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_type VARCHAR(50),
    balance DECIMAL(10,2),
    customer_id INT,
    branch_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Transaction(
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_type VARCHAR(50),
    amount DECIMAL(10,2),
     transaction_date DATE,
   account_id INT,
    
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

INSERT INTO Customer (name, email, phone, address) VALUES
('Ahmed Ali', 'ahmed@gmail.com', '01012345678', 'Cairo'),
('Sara Mohamed', 'sara@gmail.com', '01198765432', 'Mansoura'),
('Omar Hassan', 'omar@gmail.com', '01234567890', 'Alexandria'),
('Mona Adel', 'mona@gmail.com', '01055554444', 'Giza'),
('Khaled Mostafa', 'khaled@gmail.com', '01122223333', 'Tanta'),
('Nour Elhoda', 'nour@gmail.com', '01299998888', 'Damietta'),
('Youssef Ali', 'youssef@gmail.com', '01077776666', 'Zagazig'),
('Heba Samir', 'heba@gmail.com', '01144445555', 'Port Said');


INSERT INTO Branch (branch_name, location) VALUES
('Main Branch', 'Cairo'),
('Delta Branch', 'Mansoura'),
('Alex Branch', 'Alexandria'),
('Canal Branch', 'Suez');

INSERT INTO Account (account_type, balance, customer_id, branch_id) VALUES
('Saving', 5000, 1, 1),
('Current', 3000, 2, 2),
('Saving', 7000, 3, 3),
('Current', 2000, 4, 1),
('Saving', 10000, 5, 2),
('Saving', 4500, 6, 4),
('Current', 6000, 7, 3),
('Saving', 3500, 8, 1),
('Current', 8000, 1, 2),
('Saving', 12000, 2, 3);

INSERT INTO Transaction (transaction_type, amount, transaction_date, account_id) VALUES
('Deposit', 1000, '2024-04-01', 1),
('Withdraw', 500, '2024-04-02', 2),
('Deposit', 2000, '2024-04-03', 3),
('Withdraw', 1000, '2024-04-04', 4),
('Deposit', 1500, '2024-04-05', 5),
('Withdraw', 700, '2024-04-06', 6),
('Deposit', 3000, '2024-04-07', 7),
('Withdraw', 1200, '2024-04-08', 8),
('Deposit', 2500, '2024-04-09', 9),
('Withdraw', 900, '2024-04-10', 10),
('Deposit', 4000, '2024-04-11', 1),
('Withdraw', 600, '2024-04-12', 2),
('Deposit', 1800, '2024-04-13', 3),
('Withdraw', 1100, '2024-04-14', 4),
('Deposit', 2200, '2024-04-15', 5);

SELECT * FROM Customer;

SELECT Customer.name, Account.balance
FROM Customer
JOIN Account ON Customer.customer_id = Account.customer_id;

SELECT Transaction.transaction_type, Transaction.amount, Account.account_id
FROM Transaction
JOIN Account ON Transaction.account_id = Account.account_id;

SELECT SUM(balance) AS total_balance FROM Account;

SELECT Customer.name, COUNT(Account.account_id) AS num_accounts
FROM Customer
JOIN Account ON Customer.customer_id = Account.customer_id
GROUP BY Customer.name;

SELECT MAX(balance)FROM Account;

SELECT MIN(balance)FROM Account;

SELECT AVG(balance)FROM Account;

SELECT Customer.name, Transaction.transaction_type, Transaction.amount
FROM Transaction
JOIN Account ON Transaction.account_id = Account.account_id
JOIN Customer ON Account.customer_id = Customer.customer_id;

SELECT customer_id, COUNT(account_id)
FROM Account
GROUP BY customer_id
HAVING COUNT(account_id) > 1;


