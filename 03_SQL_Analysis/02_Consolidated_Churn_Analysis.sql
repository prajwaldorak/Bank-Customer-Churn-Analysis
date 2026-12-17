USE BankChurnDB;
GO

SELECT COUNT(*) AS Total_Customers
FROM dbo.Bank_Churn;

SELECT Top 10 * 
FROM dbo.Bank_Churn

EXEC sp_help 'dbo.Bank_Churn';

SELECT COUNT(*) AS Total_Customers
FROM dbo.Bank_Churn;

SELECT
    Exited,
    COUNT(*) AS Customer_Count
FROM dbo.Bank_Churn
GROUP BY Exited;

SELECT
    CustomerId,
    COUNT(*) AS Duplicate_Count
FROM dbo.Bank_Churn
GROUP BY CustomerId
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN CustomerId IS NULL THEN 1 ELSE 0 END) AS Missing_CustomerId,
    SUM(CASE WHEN Surname IS NULL THEN 1 ELSE 0 END) AS Missing_Surname,
    SUM(CASE WHEN Geography IS NULL THEN 1 ELSE 0 END) AS Missing_Geography,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Missing_Gender,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Missing_Age,
    SUM(CASE WHEN Balance IS NULL THEN 1 ELSE 0 END) AS Missing_Balance,
    SUM(CASE WHEN EstimatedSalary IS NULL THEN 1 ELSE 0 END) AS Missing_Salary
FROM dbo.Bank_Churn;

SELECT
    MIN(CreditScore) AS Min_CreditScore,
    MAX(CreditScore) AS Max_CreditScore,
    MIN(Age) AS Min_Age,
    MAX(Age) AS Max_Age,
    MIN(Tenure) AS Min_Tenure,
    MAX(Tenure) AS Max_Tenure,
    MIN(Balance) AS Min_Balance,
    MIN(EstimatedSalary) AS Min_Salary
FROM dbo.Bank_Churn;

SELECT
    MAX(Balance) AS Max_Balance,
    MAX(EstimatedSalary) AS Max_Salary
FROM dbo.Bank_Churn;

SELECT COUNT(*) AS Final_Table_Rows
FROM dbo.BankCustomers;


INSERT INTO dbo.BankCustomers
(
    CustomerId,
    Surname,
    CreditScore,
    Geography,
    Gender,
    Age,
    Tenure,
    Balance,
    NumOfProducts,
    HasCrCard,
    IsActiveMember,
    EstimatedSalary,
    Exited
)
SELECT
    CustomerId,
    Surname,
    CreditScore,
    Geography,
    Gender,
    Age,
    Tenure,
    CAST(Balance AS DECIMAL(18,2)),
    NumOfProducts,
    HasCrCard,
    IsActiveMember,
    CAST(EstimatedSalary AS DECIMAL(18,2)),
    Exited
FROM dbo.Bank_Churn;

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    COUNT(*) - SUM(CAST(Exited AS INT)) AS Retained_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percentage
FROM dbo.BankCustomers


SELECT
    Geography,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography
ORDER BY Churn_Rate DESC;

SELECT
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Gender
ORDER BY Churn_Rate DESC;

SELECT
    CustomerId,
    Age,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END AS Age_Group
FROM dbo.BankCustomers;

SELECT
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END AS Age_Group,

    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers

FROM dbo.BankCustomers
GROUP BY
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END;


    SELECT
    Age_Group,
    Total_Customers,
    Churned_Customers,

    CAST(
        Churned_Customers * 100.0 / Total_Customers
        AS DECIMAL(5,2)
    ) AS Churn_Rate

FROM
(
    SELECT
        CASE
            WHEN Age < 30 THEN 'Young'
            WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
            WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
            ELSE 'Older'
        END AS Age_Group,

        COUNT(*) AS Total_Customers,
        SUM(CAST(Exited AS INT)) AS Churned_Customers

    FROM dbo.BankCustomers

    GROUP BY
        CASE
            WHEN Age < 30 THEN 'Young'
            WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
            WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
            ELSE 'Older'
        END
) AS Age_Analysis

ORDER BY Churn_Rate DESC;


SELECT
    IsActiveMember,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY IsActiveMember;

SELECT
    IsActiveMember,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY IsActiveMember
ORDER BY Churn_Rate DESC;

SELECT
    NumOfProducts,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

SELECT
    NumOfProducts,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY NumOfProducts
ORDER BY Churn_Rate DESC;

SELECT
    HasCrCard,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY HasCrCard;

SELECT
    Tenure,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY Tenure
ORDER BY Tenure;

SELECT
    Tenure,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Tenure
ORDER BY Tenure;


SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS Balance_Group,

    COUNT(*) AS Total_Customers,

    SUM(CAST(Exited AS INT)) AS Churned_Customers,

    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate

FROM dbo.BankCustomers

GROUP BY
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END;


SELECT
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END AS Credit_Group,

    COUNT(*) AS Total_Customers,

    SUM(CAST(Exited AS INT)) AS Churned_Customers

FROM dbo.BankCustomers

GROUP BY
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END;

    SELECT
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END AS Credit_Group,

    COUNT(*) AS Total_Customers,

    SUM(CAST(Exited AS INT)) AS Churned_Customers,

    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate

FROM dbo.BankCustomers

GROUP BY
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END

ORDER BY Churn_Rate DESC;



SELECT
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low Salary'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS Salary_Group,

    COUNT(*) AS Total_Customers,

    SUM(CAST(Exited AS INT)) AS Churned_Customers

FROM dbo.BankCustomers

GROUP BY
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low Salary'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END;


    SELECT
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low Salary'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS Salary_Group,

    COUNT(*) AS Total_Customers,

    SUM(CAST(Exited AS INT)) AS Churned_Customers,

    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate

FROM dbo.BankCustomers

GROUP BY
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low Salary'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END

ORDER BY Churn_Rate DESC;



USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT
    'Gender',
    Gender,
    COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    )
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT
    'Activity Status',
    CASE
        WHEN IsActiveMember = 1 THEN 'Active'
        ELSE 'Inactive'
    END,
    COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    )
FROM dbo.BankCustomers
GROUP BY IsActiveMember

ORDER BY Analysis_Type, Churn_Rate DESC;


USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
         AS DECIMAL(5,2)) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT
    'Gender',
    Gender,
    COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
         AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT
    'Activity Status',
    CASE WHEN IsActiveMember = 1 THEN 'Active'
         ELSE 'Inactive' END,
    COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
         AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY IsActiveMember

UNION ALL

SELECT
    'Age Group',
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END,
    COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
         AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END

ORDER BY Analysis_Type, Churn_Rate DESC;

USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT
    'Gender', Gender, COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT
    'Activity Status',
    CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END,
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY IsActiveMember

UNION ALL

SELECT
    'Age Group',
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END,
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END

UNION ALL

SELECT
    'Number of Products',
    CAST(NumOfProducts AS VARCHAR(10)),
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY NumOfProducts

ORDER BY Analysis_Type, Churn_Rate DESC;


USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT
    'Gender', Gender, COUNT(*),
    SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT
    'Activity Status',
    CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END,
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY IsActiveMember

UNION ALL

SELECT
    'Age Group',
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END,
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END

UNION ALL

SELECT
    'Number of Products',
    CAST(NumOfProducts AS VARCHAR(10)),
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY NumOfProducts

UNION ALL

SELECT
    'Credit Score',
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END,
    COUNT(*), SUM(CAST(Exited AS INT)),
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END

ORDER BY Analysis_Type, Churn_Rate DESC;


USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT 'Gender', Gender, COUNT(*),
       SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT 'Activity Status',
       CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY IsActiveMember

UNION ALL

SELECT 'Age Group',
       CASE
           WHEN Age < 30 THEN 'Young'
           WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
           WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
           ELSE 'Older'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN Age < 30 THEN 'Young'
           WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
           WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
           ELSE 'Older'
       END

UNION ALL

SELECT 'Number of Products',
       CAST(NumOfProducts AS VARCHAR(10)),
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY NumOfProducts

UNION ALL

SELECT 'Credit Score',
       CASE
           WHEN CreditScore < 580 THEN 'Low'
           WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
           ELSE 'High'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN CreditScore < 580 THEN 'Low'
           WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
           ELSE 'High'
       END

UNION ALL

SELECT 'Tenure',
       CAST(Tenure AS VARCHAR(10)),
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Tenure

ORDER BY Analysis_Type, Churn_Rate DESC;



USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2)) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT 'Gender', Gender, COUNT(*),
       SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT 'Activity Status',
       CASE WHEN IsActiveMember=1 THEN 'Active' ELSE 'Inactive' END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY IsActiveMember

UNION ALL

SELECT 'Age Group',
       CASE
           WHEN Age<30 THEN 'Young'
           WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
           WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
           ELSE 'Older'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN Age<30 THEN 'Young'
           WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
           WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
           ELSE 'Older'
       END

UNION ALL

SELECT 'Number of Products',
       CAST(NumOfProducts AS VARCHAR(10)),
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY NumOfProducts

UNION ALL

SELECT 'Credit Score',
       CASE
           WHEN CreditScore<580 THEN 'Low'
           WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
           ELSE 'High'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN CreditScore<580 THEN 'Low'
           WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
           ELSE 'High'
       END

UNION ALL

SELECT 'Tenure',
       CAST(Tenure AS VARCHAR(10)),
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Tenure

UNION ALL

SELECT 'Account Balance',
       CASE
           WHEN Balance=0 THEN 'Zero Balance'
           WHEN Balance<=50000 THEN 'Low Balance'
           WHEN Balance<=150000 THEN 'Medium Balance'
           ELSE 'High Balance'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN Balance=0 THEN 'Zero Balance'
           WHEN Balance<=50000 THEN 'Low Balance'
           WHEN Balance<=150000 THEN 'Medium Balance'
           ELSE 'High Balance'
       END

ORDER BY Analysis_Type, Churn_Rate DESC;


USE BankChurnDB;

SELECT
    'Geography' AS Analysis_Type,
    Geography AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2)) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography

UNION ALL

SELECT 'Gender', Gender, COUNT(*),
       SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Gender

UNION ALL

SELECT 'Activity Status',
       CASE WHEN IsActiveMember=1 THEN 'Active' ELSE 'Inactive' END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY IsActiveMember

UNION ALL

SELECT 'Age Group',
       CASE
           WHEN Age<30 THEN 'Young'
           WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
           WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
           ELSE 'Older'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN Age<30 THEN 'Young'
           WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
           WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
           ELSE 'Older'
       END

UNION ALL

SELECT 'Number of Products',
       CAST(NumOfProducts AS VARCHAR(10)),
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY NumOfProducts

UNION ALL

SELECT 'Credit Score',
       CASE
           WHEN CreditScore<580 THEN 'Low'
           WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
           ELSE 'High'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN CreditScore<580 THEN 'Low'
           WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
           ELSE 'High'
       END

UNION ALL

SELECT 'Tenure',
       CAST(Tenure AS VARCHAR(10)),
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY Tenure

UNION ALL

SELECT 'Account Balance',
       CASE
           WHEN Balance=0 THEN 'Zero Balance'
           WHEN Balance<=50000 THEN 'Low Balance'
           WHEN Balance<=150000 THEN 'Medium Balance'
           ELSE 'High Balance'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN Balance=0 THEN 'Zero Balance'
           WHEN Balance<=50000 THEN 'Low Balance'
           WHEN Balance<=150000 THEN 'Medium Balance'
           ELSE 'High Balance'
       END

UNION ALL

SELECT 'Estimated Salary',
       CASE
           WHEN EstimatedSalary<50000 THEN 'Low Salary'
           WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium Salary'
           ELSE 'High Salary'
       END,
       COUNT(*), SUM(CAST(Exited AS INT)),
       CAST(SUM(CAST(Exited AS INT))*100.0/COUNT(*) AS DECIMAL(5,2))
FROM dbo.BankCustomers
GROUP BY
       CASE
           WHEN EstimatedSalary<50000 THEN 'Low Salary'
           WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium Salary'
           ELSE 'High Salary'
       END

ORDER BY Analysis_Type, Churn_Rate DESC;

SELECT
    Geography,
    COUNT(*) AS Total_Customers
FROM dbo.BankCustomers
GROUP BY Geography;

SELECT
    Geography,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END AS Age_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END
ORDER BY Geography, Age_Group;

--Anylasis customers by country and gender

SELECT
    Geography,
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    Gender
ORDER BY
    Geography,
    Gender;


    -- GENDER + GEOGRAPHY CHURN RATE

SELECT
    Geography,
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY Geography, Gender
ORDER BY Geography, Gender;



-- ANALYSIS: PRODUCTS + GEOGRAPHY

SELECT
    Geography,
    NumOfProducts,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    NumOfProducts
ORDER BY
    Geography,
    NumOfProducts;

    -- ANALYSIS: PRODUCTS + GEOGRAPHY CHURN RATE

SELECT
    Geography,
    NumOfProducts,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    NumOfProducts
ORDER BY
    Geography,
    NumOfProducts;
    
    -- ANALYSIS: ACTIVE MEMBERSHIP + GEOGRAPHY

SELECT
    Geography,
    IsActiveMember,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    IsActiveMember
ORDER BY
    Geography,
    IsActiveMember;

    -- ANALYSIS: ACTIVE MEMBERSHIP + GEOGRAPHY CHURN RATE

SELECT
    Geography,
    IsActiveMember,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    IsActiveMember
ORDER BY
    Geography,
    IsActiveMember;

    -- ANALYSIS: CREDIT SCORE + GEOGRAPHY

SELECT
    Geography,
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END AS Credit_Score_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY Geography, Credit_Score_Group;

SELECT
    Geography,
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END AS Credit_Score_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN CreditScore < 580 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 700 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY Geography, Credit_Score_Group;


-- ANALYSIS: TENURE + GEOGRAPHY

SELECT
    Geography,
    Tenure,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    Tenure
ORDER BY
    Geography,
    Tenure;

    -- ANALYSIS: TENURE + GEOGRAPHY CHURN RATE

SELECT
    Geography,
    Tenure,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    Tenure
ORDER BY
    Geography,
    Tenure;

    -- ANALYSIS: ACCOUNT BALANCE + GEOGRAPHY

SELECT
    Geography,
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS Balance_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END
ORDER BY Geography, Balance_Group;

-- ANALYSIS: ACCOUNT BALANCE + GEOGRAPHY CHURN RATE

SELECT
    Geography,
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS Balance_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END
ORDER BY Geography, Balance_Group;

-- ANALYSIS: ESTIMATED SALARY + GEOGRAPHY

SELECT
    Geography,
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium'
        ELSE 'High'
    END AS Salary_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY Geography, Salary_Group;

-- ANALYSIS: ESTIMATED SALARY + GEOGRAPHY CHURN RATE

SELECT
    Geography,
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium'
        ELSE 'High'
    END AS Salary_Group,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY Geography, Salary_Group;

-- STEP 20: Combined Customer Risk Analysis
-- Analysis 1: Geography + Age Group + Gender

SELECT
    Geography,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END AS Age_Group,
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.BankCustomers
GROUP BY
    Geography,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END,
    Gender
ORDER BY
    Geography,
    Age_Group,
    Gender;

 -- Analysis 2: Geography + Active Membership + Age Group

SELECT
    Geography,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 40 THEN 'Adults'
        WHEN Age BETWEEN 41 AND 50 THEN 'Middle-aged'
        ELSE 'Older'
    END AS Age_Group,
    IsActiveMember,
     
     COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate


    SELECT
    Geography,
    NumOfProducts,
    Gender,
        COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
    FROM dbo.BankCustomers
GROUP BY
    Geography,
    NumOfProducts,
    Gender
ORDER BY
    Geography,
    NumOfProducts,
    Gender;


    SELECT
    Geography,
    IsActiveMember,
    NumOfProducts,
        COUNT(*) AS Total_Customers,
    SUM(CAST(Exited AS INT)) AS Churned_Customers,
    CAST(
        SUM(CAST(Exited AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
    FROM dbo.BankCustomers
GROUP BY
    Geography,
    IsActiveMember,
    NumOfProducts
ORDER BY
    Geography,
    IsActiveMember,
    NumOfProducts;

