CREATE DATABASE BankChurnDB;

USE BankChurnDB;

CREATE TABLE BankCustomers
(
    CustomerId BIGINT PRIMARY KEY,
    Surname VARCHAR(50),
    CreditScore INT,
    Geography VARCHAR(30),
    Gender VARCHAR(10),
    Age INT,
    Tenure INT,
    Balance DECIMAL(18,2),
    NumOfProducts INT,
    HasCrCard BIT,
    IsActiveMember BIT,
    EstimatedSalary DECIMAL(18,2),
    Exited BIT
);


SELECT *
FROM BankCustomers;

SELECT TOP 5 *
FROM BankCustomers;




