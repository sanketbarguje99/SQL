show databases;

create database BankingDB;

use BankingDB;

create table customers(
customerID  int,
firstname varchar(50),
lastname varchar(50),
email varchar(50),
phone varchar(15),
accountcreationdate date
);

create table accounts (
accountid int,
accounttype varchar(20),
balance decimal(10,2)
);

create table transctions(
transctionid int,
transcationdate date,
amout decimal(10,2),
transcitiontype varchar(20)
);

create table branches(
branchid int,
branchname varchar(100),
branchaddress varchar(200),
branchphone varchar(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

drop table AccountBranches;

alter table customers
add primary key (customerId);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (customerID)
REFERENCES customers(customerID);

ALTER TABLE customers
MODIFY firstname VARCHAR(50) NOT NULL;

ALTER TABLE customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

use bankingdb

INSERT INTO customers
(customerID, firstname, lastname, email, phone, DateOfBirth)
VALUES
(102,'sanket','barguje','sanket@gmail.com','9699363985','1608-04-15'),
(103,'Rahul','Sharma','rahul@gmail.com','9876543210','2003-05-12'),
(104,'Amit','Patil','amit@gmail.com','9876543211','2002-08-20'),
(105,'Priya','Deshmukh','priya@gmail.com','9876543212','2003-11-25');

DELETE FROM customers
WHERE customerID = 101;

INSERT INTO Accounts
(accountid, customerID, accounttype, balance)
VALUES
(202,102,'Current',50000),
(203,103,'Savings',35000),
(204,104,'Fixed Deposit',75000),
(205,105,'Savings',15000);

SET SQL_SAFE_UPDATES = 0;

UPDATE customers
SET Phone = '1234567890'
WHERE customerID = 105;
select * from accounts;

select * from customers;

select * from customers
where customerID=105;

UPDATE customers
SET email = "rahulghandhi@gmail.com"
where customerID = 103;

select * from customers
where customerID=103;

INSERT INTO transctions
(transctionid, transcationdate, amout, transcitiontype)
VALUES
(1, '2026-12-01', 5000.00, 'Credit'),
(2, '2026-12-02', 1500.50, 'Debit'),
(3, '2026-12-03', 7500.00, 'Credit'),
(4, '2026-12-04', 2000.00, 'Debit');

insert into branches
(branchid,branchname,branchaddress,branchphone)
values
(120,"SBI1","pune",9699363985),
(112,"SBI2","nagar",9999999999),
(113,"SBI3","bhor",9123654759),
(114,"SBI4","thane",9763395845);

update Accounts
SET balance = 1500
where accountid=201;


select * from branches;

select * from accounts;

DELETE FROM transctions
WHERE transctionid = 1;

DELETE from accounts
where accountid=203;

select * from accounts;

DELETE FROM transctions
WHERE transctionid = 3;

DELETE from accounts
where accountid=204;










