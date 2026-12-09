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
