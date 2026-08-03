-- create database
CREATE DATABASE bank_churn_db;
USE bank_churn_db;

-- Create the table structure to hold customer data
CREATE TABLE customers (
    CreditScore INT,
    Geography VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    Tenure INT,
    Balance DECIMAL(15,2),
    NumOfProducts INT,
    HasCrCard INT,
    IsActiveMember INT,
    EstimatedSalary DECIMAL(15,2),
    Exited INT,
    Complain INT,
    SatisfactionScore INT,
    CardType VARCHAR(20),
    PointEarned INT
);

-- Check where MySQL allows file imports from
SHOW VARIABLES LIKE 'secure_file_priv';

-- Clear the table before importing
TRUNCATE TABLE customers;

--  Import the CSV file into the customers table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customer-Churn-Records.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@RowNumber, @CustomerId, @Surname, CreditScore, Geography, Gender, Age, Tenure, Balance, NumOfProducts, HasCrCard, IsActiveMember, EstimatedSalary, Exited, Complain, SatisfactionScore, CardType, PointEarned);

-- Verify the import worked correctly
SELECT COUNT(*) FROM customers;
SELECT * FROM customers LIMIT 5;

-- Overall churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers;

-- Churn rate by Complain status
SELECT Complain,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Complain;

-- Churn rate by Geography
SELECT Geography,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Geography
ORDER BY churn_rate_pct DESC;

-- Churn rate by Active Member status
SELECT IsActiveMember,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY IsActiveMember;

-- Churn rate by Number of Products
SELECT NumOfProducts,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- Churn rate by Card Type
SELECT CardType,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY CardType
ORDER BY churn_rate_pct DESC;

-- Average Age and Balance: churned vs retained
SELECT CASE WHEN Exited = 1 THEN 'Churned' ELSE 'Retained' END AS status,
       ROUND(AVG(Age), 1) AS avg_age,
       ROUND(AVG(Balance), 2) AS avg_balance,
       ROUND(AVG(CreditScore), 1) AS avg_credit_score
FROM customers
GROUP BY Exited;

-- Churn rate by Age Group
SELECT
    CASE
        WHEN Age < 30 THEN '18-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY age_group
ORDER BY age_group;

-- Check the zero-balance customer segment
SELECT
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
WHERE Balance = 0;