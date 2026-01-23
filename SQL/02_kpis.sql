
--1 TOP 3 Customers with the highest total Sales Balance Accross all Accounts

;with CTE AS (SELECT 
	CustomerID,
	TotalBalancePerCustomer, 
	DENSE_RANK() OVER (ORDER BY TotalBalancePerCustomer DESC) AS RankingTotalBalance
	FROM 
(SELECT CustomerID,
	SUM(Balance) AS TotalBalancePerCustomer
FROM Accounts
GROUP BY CustomerID) AS TB)

SELECT CTE.CustomerID,C.FullName, TotalBalancePerCustomer, CTE.RankingTotalBalance FROM CTE AS CTE
JOIN Customers AS C
ON CTE.CustomerID = C.CustomerID
WHERE RankingTotalBalance <= 3
ORDER BY RankingTotalBalance;



--2 CUSTOMERS WHO HAVE MORE THAN ONE ACTIVE LOAN

;WITH CTE AS (SELECT 
	CustomerID,
	Status, 
	COUNT(*) AS TotalActiveLoans
FROM Loans
WHERE Status = 'active'
GROUP BY CustomerID, Status)

SELECT l.CustomerID, l.Status, C.FullName, l.TotalActiveLoans from CTE as l
JOIN Customers AS C
ON l.CustomerID = C.CustomerID
WHERE TotalActiveLoans > 1

--3 Transactions that were flagged as Fraudulent
select * from AMLCases
SELECT * FROM FraudDetection
select * from Customers


;WITH CTE AS (
	SELECT 
		C.CustomerID, 
		FullName, 
		FD.TransactionID, 
		FD.ReportedDate, 
		FD.RiskLevel
		FROM Customers AS C
	JOIN FraudDetection AS FD
	ON C.CustomerID = FD.CustomerID)

SELECT * FROM CTE AS C
WHERE C.RiskLevel = 'Critical' OR C.RiskLevel = 'High';


--4. Total Loan Amount Issued Per Branch 
SELECT * FROM Customers
SELECT * FROM Accounts
SELECT * FROM Branches

;WITH CTE AS 
	(SELECT 
		C.CustomerID, 
		FullName, 
		AC.BranchID, 
		B.BranchName, 
		B.Address, 
		B.City,
		B.State, 
		B.Country
	FROM Customers AS C
	JOIN Accounts AS AC
	ON C.CustomerID = AC.CustomerID
	JOIN Branches AS B
	ON AC.BranchID = B.BranchID)

SELECT BranchID, BranchName, SUM(L.Amount)AS TotalAmountPerBranch FROM CTE AS C
JOIN Loans AS L
ON C.CustomerID = L.CustomerID
GROUP BY BranchID, BranchName
ORDER BY BranchID;


--5 Customers who made multiple large transactions (above $10 000)
--within a short time frame(less than 1 hour apart)

SELECT * FROM Customers
select * from Accounts
SELECT * FROM Transactions

;WITH CTE AS (SELECT 
	C.FullName, 
	A.AccountID, 
	T.Amount, 
	T.Date, 
	LAG(T.Date) OVER (PARTITION BY A.AccountID ORDER BY Date ASC) AS PrevActivityTime,
	T.Status
FROM Customers AS C
JOIN Accounts AS A
ON C.CustomerID = A.CustomerID
JOIN Transactions AS T
ON T.AccountID = A.AccountID
WHERE T.Status = 'Completed' and T.Amount  < 10000)

SELECT *, DATEDIff(Minute, PrevActivityTime, Date) as min FROM CTE
WHERE PrevActivityTime IS NOT NULL
AND DATEDIff(Minute, PrevActivityTime, Date) < 60;


--6. Customers who have made transactions from different countries within 
---10 minutes, a common red flag for fraud

select * from Customers

;WITH CTE AS (SELECT 
	C.CustomerID, 
	C.FullName,
	A.BranchID,
	T.TransactionID, 
	T.Date, 
	LAG(T.Date) OVER(partition by C.CustomerID ORDER BY DATE ASC) AS PreviousTransactionTime
FROM Customers AS C
JOIN Accounts AS A
ON C.CustomerID = A.CustomerID
JOIN Transactions AS T
ON A.AccountID = T.AccountID),

CTE2 AS (SELECT
	*, 
	DATEDIFF(MINUTE, PreviousTransactionTime, DATE) AS MinDiff 
FROM CTE
WHERE PreviousTransactionTime IS NOT NULL AND
DATEDIFF(MINUTE, PreviousTransactionTime, DATE) < 10)

SELECT 
	CustomerID, 
	c2.FullName,
	c2.TransactionID,
	c2.BranchID, 
	B.BranchName, 
	B.Country, 
	MinDiff
FROM CTE2 AS C2
JOIN Branches AS B
ON C2.BranchID = B.BranchID;
