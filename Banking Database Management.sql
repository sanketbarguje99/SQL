CREATE DATABASE BankingDB;

SHOW DATABASES;

DROP DATABASE IF EXISTS BankingDB;

CREATE DATABASE BankingDB;

USE BankingDB;



CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Email VARCHAR(50) UNIQUE,
    Phone VARCHAR(20),
    AccountCreationDate DATE,
    DateOfBirth DATE
);


CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(20)
);


CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    BranchID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2),

    CONSTRAINT chk_MinBalance
    CHECK (Balance >= 1000),

    CONSTRAINT FK_Accounts_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    CONSTRAINT FK_Accounts_Branches
    FOREIGN KEY (BranchID)
    REFERENCES Branches(BranchID)
);


CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20),

    CONSTRAINT FK_Transactions_Accounts
    FOREIGN KEY (AccountID)
    REFERENCES Accounts(AccountID)
);


CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,

    CONSTRAINT FK_Loans_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);



INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(102,'Sanket','Barguje','sanket@gmail.com','9699363985','2026-01-10','2003-04-15'),
(103,'Rahul','Sharma','rahul@gmail.com','9876543210','2026-02-12','2003-05-12'),
(104,'Amit','Patil','amit@gmail.com','9876543211','2026-03-15','2002-08-20'),
(105,'Priya','Deshmukh','priya@gmail.com','9876543212','2026-04-20','2003-11-25');


INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(120,'SBI1','Pune','9699363985'),
(112,'SBI2','Nagar','9999999999'),
(113,'SBI3','Bhor','9123654759'),
(114,'SBI4','Thane','9763395845');


INSERT INTO Accounts
(AccountID, CustomerID, BranchID, AccountType, Balance)
VALUES
(202,102,120,'Current',50000),
(203,103,112,'Savings',35000),
(204,104,113,'Fixed Deposit',75000),
(205,105,114,'Savings',15000);


INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(1,202,'2026-12-01',5000.00,'Credit'),
(2,202,'2026-12-02',1500.50,'Debit'),
(3,203,'2026-12-03',7500.00,'Credit'),
(4,204,'2026-12-04',2000.00,'Debit');


INSERT INTO Loans
(LoanID, CustomerID, LoanAmount, InterestRate, StartDate, EndDate)
VALUES
(301,102,200000,8.50,'2026-01-01','2030-01-01'),
(302,103,150000,9.00,'2026-02-01','2029-02-01'),
(303,104,300000,8.75,'2026-03-01','2031-03-01');


UPDATE Customers
SET Phone = '1234567890'
WHERE CustomerID = 105;




UPDATE Customers
SET Email = 'rahulghandhi@gmail.com'
WHERE CustomerID = 103;



UPDATE Accounts
SET Balance = 1500
WHERE AccountID = 202;


SELECT * FROM Customers;

SELECT * FROM Accounts;

SELECT * FROM Transactions;

SELECT * FROM Branches;

SELECT * FROM Loans;


SELECT * FROM Customers
WHERE CustomerID = 105;

SELECT * FROM Customers
WHERE CustomerID = 103;


DELETE FROM Transactions
WHERE TransactionID = 1;

DELETE FROM Transactions
WHERE TransactionID = 3;


DELETE FROM Accounts
WHERE AccountID = 203;

DELETE FROM Accounts
WHERE AccountID = 204;

DELETE FROM Transactions
WHERE AccountID = 204;

SELECT * FROM Customers;

SELECT FirstName, LastName, Email, Phone
FROM Customers;

SELECT AccountID, AccountType, Balance
FROM Accounts;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
WHERE Balance > 25000;

SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

SELECT * FROM Accounts
WHERE AccountType = 'Current';

SELECT * FROM Accounts
WHERE Balance < 15000;

SELECT * FROM Transactions
WHERE Amount BETWEEN 1000 AND 10000;

SELECT * FROM Customers
WHERE CustomerID IN (104, 105);

SELECT * FROM Customers
WHERE LastName LIKE 'S%';

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

SELECT * FROM Customers
ORDER BY LastName ASC;

SELECT * FROM Transactions
ORDER BY Amount DESC
LIMIT 5;

SELECT DISTINCT TransactionType
FROM Transactions;

SELECT * FROM Transactions
LIMIT 4 OFFSET 3;

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;


SELECT * FROM Customers
WHERE Email IS NULL;

SELECT * FROM Accounts
WHERE Balance IS NOT NULL;

SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

SELECT 
    TransactionID,
    AccountID,
    TransactionDate,
    Amount,
    TransactionType,
    CASE 
        WHEN Amount >= 5000 THEN 'High Transaction'
        WHEN Amount >= 2000 THEN 'Medium Transaction'
        ELSE 'Low Transaction'
    END AS TransactionCategory
FROM Transactions;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    a.AccountID,
    a.Balance,
    DENSE_RANK() OVER (ORDER BY a.Balance DESC) AS BalanceRank
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID;



SELECT 
    CustomerID,
    FirstName,
    LastName,
    AccountID,
    Balance,
    DENSE_RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Customers
JOIN Accounts USING (CustomerID);


SELECT 
    AccountID,
    CustomerID,
    AccountType,
    Balance,
    SUM(Balance) OVER (ORDER BY AccountID ASC) AS RunningTotalBalance
FROM Accounts;


SELECT 
    TransactionID,
    AccountID,
    TransactionDate,
    Amount,
    TransactionType,
    MAX(Amount) OVER () AS MaxTransactionAmount
FROM Transactions;

select * from Customers
where FirstName like 'A%';


select * from Customers
where Email like '%gmail%';

select * from Customers
where LastName like 'Kar%';

select * from Customers
where FirstName like 'R%';

select * from Customers
where Email like '%yahoo%';

select * from Customers
where LastName like 'P%';


select * from Customers 
where Phone like "99%"; 

select * from Accounts
where AccountType in ('current','savings');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

select * from Accounts
where AccountType in ('salary','savings');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'payment');

SELECT *
FROM Customers
WHERE CustomerID IN (103,104);

select * from Accounts
where AccountID in (201,203);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY AccountType DESC;

SELECT *
FROM Transactions
ORDER BY Amount DESC;

SELECT *
FROM Customers
ORDER BY DateOfBirth ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT *
FROM Customers
LIMIT 4;

SELECT *
FROM Accounts
limit 3 offset 2;


SELECT *
FROM Transactions
ORDER BY TransactionDate DESC
LIMIT 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select * from Customers;

select FirstName, upper(FirstName) as UpperCaseName
from Customers;

select FirstName, lower(FirstName) as LowerCaseName
from Customers;

select FirstName, length(FirstName) as LengthName
from Customers;

select FirstName, left(FirstName,3) as Initals
from Customers;

select FirstName,LastName, concat(FirstName,'-',LastName) as FullName
from Customers;

SELECT ROUND(1256.75) AS Rounded_Value;

SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

select LoanId,CustomerId, LoanAmount , Rank() over (order by LoanAmount desc) as LoanRanks
from Loans;

select LoanId,CustomerId, LoanAmount , dense_Rank() over (order by LoanAmount desc) as DenseRanks
from Loans;

select LoanId,CustomerId, LoanAmount , row_number() over (order by LoanAmount desc) as Rownumber
from Loans;

select LoanId,CustomerId, LoanAmount , row_number() over (partition by CustomerID order by LoanAmount desc) as Rownumber
from Loans;

select LoanId,CustomerId, LoanAmount , sum(LoanAmount) over (order by LoanAmount desc) as RunningTotal
from Loans;

select LoanId,CustomerId, LoanAmount , Lag(LoanAmount) over (order by LoanAmount desc) as PreiousLoanAmount
from Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

Select a.AccountID,a.AccountType, a.Balance,
t.TransactionID,t.TransactionDate,t.TransactionType, t.Amount
from Accounts a
inner join Transactions t
on a.AccountId = t.AccountId;


Select a.AccountID,a.AccountType, a.Balance,
t.TransactionID,t.TransactionDate,t.TransactionType, t.Amount
from Accounts a
left join Transactions t
on a.AccountId = t.AccountId;


Select a.AccountID,a.AccountType, a.Balance,
t.TransactionID,t.TransactionDate,t.TransactionType, t.Amount
from Accounts a
inner join Transactions t
on a.AccountId = t.AccountId
where t.TransactionType = 'Deposite';

Select a.AccountID,a.AccountType, a.Balance,
t.TransactionID,t.TransactionDate,t.TransactionType, t.Amount
from Accounts a
inner join Transactions t
on a.AccountId = t.AccountId
where a.Balance > 30000
order by a.Balance Desc;

select * from Transactions
where Amount >
(
    select avg(Amount)
    from Transactions
);

select AccountID,AccountType,Balance,CustomerID
from Accounts
where Balance >
(
    select avg(Balance)
    from Accounts
)
order by Balance desc;

select AccountID, AccountType,Balance,CustomerID
from Accounts
where AccountID in
(
    select AccountID
    from Transactions
    where TransactionType = 'Deposit'
);

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance =
(
    SELECT MAX(Balance)
    FROM Accounts
);
	
CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;

SELECT *
FROM High_Balance_Accounts;

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.AccountID, a.AccountType, a.Balance, a.CustomerID,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000;










































