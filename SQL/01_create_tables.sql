
GO
--CreaditCardTransactions and CreditCards
CREATE TABLE CreditCards
	(CardID INT IDENTITY(1,1) PRIMARY KEY, 
	CustomerID INT, 
	CardNumber VARCHAR(50), 
	CardType VARCHAR(50), 
	CVV INT,
	ExpiryDate DATE, 
	Limit DECIMAL(10,2), 
	Status VARCHAR(50), 
	CONSTRAINT FK_CreditCards FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))



	CREATE TABLE CreditCardTransactions
(
    TransactionID INT IDENTITY(1,1) PRIMARY KEY, 
    CardID INT NOT NULL, 
    Merchant VARCHAR(50), 
    Amount DECIMAL(10,2), 
    Currency VARCHAR(10), 
    TransactionDate DATE,
    Status VARCHAR(20),
    CONSTRAINT FK_CreditCardTransactions 
        FOREIGN KEY (CardID) REFERENCES CreditCards (CardID)
)



---FACT TABLE 


CREATE TABLE dbo.Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(200), 
    DOB DATE, 
    Email VARCHAR(200), 
    PhoneNumber VARCHAR(200), 
    Address VARCHAR(200), 
    NationalID VARCHAR(200), 
    TaxID INT, 
    EmploymentStatus VARCHAR(200), 
    AnnualIncome DECIMAL(10,2), 
    CreatedAt DATETIME, 
    UpdatedAt DATETIME);

----BIRIRNCHI BO'LIM YAKUNLANDI
select * from Customers
--TRUNCATE TABLE Customers

select * from CreditCards
--ALTER TABLE CreditCards
--DROP FK_CreditCards
--TRUNCATE TABLE CreditCards

select * from CreditCardTransactions
--ALTER TABLE CreditCardTransactions
--DROP FK_CreditCardTransactions
--TRUNCATE TABLE CreditCardTransactions

-----IKKINCHI BO'LIM 

CREATE TABLE Merchants
	(MerchantID INT IDENTITY(1,1) PRIMARY KEY, 
	MerchantName VARCHAR(50), 
	Industry VARCHAR(50), 
	Location VARCHAR(50), 
	CustomerID INT, 
	CONSTRAINT FK_Merchants FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

SELECT * FROM Merchants
SELECT * FROM MerchantTransactions
SELECT * FROM Customers

--ALTER TABLE Merchants
--DROP FK_Merchants
--TRUNCATE TABLE Merchants


CREATE TABLE MerchantTransactions 
	(TransactionID INT IDENTITY(1,1) PRIMARY KEY, 
	MerchantID INT, 
	Amount DECIMAL(10,2), 
	PaymentMethod VARCHAR(50), 
	Date DATE, 
	CONSTRAINT FK_MerchantTransactions FOREIGN KEY (MerchantID) REFERENCES Merchants(MerchantID))

--ALTER TABLE MerchantTransactions
--DROP FK_MerchantTransactions
--TRUNCATE TABLE MerchantTransactions


---AmlCases

CREATE TABLE AMLCases 
	(CaseID INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	CaseType VARCHAR(50), 
	Status VARCHAR(50), 
	InvestigatorID INT, 
	CONSTRAINT FK_AMLCases FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))

	select * from AMLCases
	select * from Customers


----KYC

CREATE TABLE KYC 
	(KYCID INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	DocumentType VARCHAR(50), 
	DocumentNumber VARCHAR(50), 
	VerifiedBy VARCHAR(50), 
	CONSTRAINT FK_KYC FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

select * from KYC


----StockTradingAccounts

CREATE TABLE StockTradingAccounts
	(AccountID INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	BrokerageFirm VARCHAR(50), 
	TotalInvested DECIMAL(10,2), 
	CurrentValue DECIMAL(10,2), 
	CONSTRAINT FK_StockTradingAccounts FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))

SELECT * FROM StockTradingAccounts


----MobileBankingTransactions

CREATE TABLE MobileBankingTransactions
	(TransactionID INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	DeviceID INT, 
	AppVersion VARCHAR(50), 
	TransactionType VARCHAR(50), 
	Amount DECIMAL(10,2), 
	Date DATE
	CONSTRAINT FK_MobileBankingTransactions FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

	select * from MobileBankingTransactions

----CreditScores
	CREATE TABLE CreditScores
	(CustomerID INT, 
	CreditScores INT, 
	UpdatedAt DATE,
	CONSTRAINT FK_CreditScores FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))


---- Loans va LoanPayments

---Loans 

CREATE TABLE Loans
	(LoanID INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	LoanType VARCHAR(50), 
	Amount DECIMAL(10,2), 
	InterestRate DECIMAL(10,2), 
	StartDate DATE, 
	EndDate DATE, 
	Status VARCHAR(50), 
	CONSTRAINT FK_Loans FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

	--alter table Loans
	--drop FK_Loans
	--truncate table Loans

	select * from Loans
---LoanPayments

CREATE TABLE LoanPayments
	(PaymentID INT IDENTITY (1,1) PRIMARY KEY, 
	LoanID INT, 
	AmountPaid DECIMAL (10,2), 
	PaymentDate DATE, 
	RemainingBalance DECIMAL(10,2)
	CONSTRAINT FK_LoanPayments FOREIGN KEY(LoanID) REFERENCES Loans(LoanID))
	
	select * from LoanPayments

	--alter table LoanPayments
	--drop FK_LoanPayments
	--truncate table LoanPayments



------ForeignExchange
CREATE TABLE ForeignExchange
	(FXID INT identity (1,1)PRIMARY KEY, 
	CustomerID INT,
	CurrencyPair VARCHAR(50), 
	ExchangeRate DECIMAL(10,2), 
	AmountExchanged DECIMAL(10,2)
	CONSTRAINT FK_ForeignExchange FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

	SELECT * FROM ForeignExchange

------DebtCollection 

CREATE TABLE DebtCollection
	(DebtID INT IDENTITY(1,1) PRIMARY KEY, 
	CustomerID INT, 
	AmountDUE DECIMAL(10,2), 
	DueDate DATE, 
	CollectorAssigned VARCHAR(50), 
	CONSTRAINT FK_DebtCollection FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

SELECT * FROM DebtCollection

-------BillPayments

CREATE TABLE BillPayments
	(PaymentID INT IDENTITY (1,1)PRIMARY KEY, 
	CustomerID INT, 
	BillerName VARCHAR(50), 
	Amount DECIMAL(10,2), 
	Date DATE, 
	Status VARCHAR(50), 
	CONSTRAINT FK_BillPayments FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

select * from BillPayments



----InsurancePolicies 

CREATE TABLE InsurancePolicies
	(PolicyID INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	InsuranceType VARCHAR(50), 
	PremiumAmount DECIMAL(10,2), 
	CoverageAmount DECIMAL(10,2), 
	CONSTRAINT FK_InsurancePolicies FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

----Claims 

CREATE TABLE Claims
	(ClaimID INT IDENTITY (1,1) PRIMARY KEY, 
	PolicyID INT, 
	ClaimAmount DECIMAL(10,2), 
	Status VARCHAR(50), 
	FiledDate DATE, 
	CONSTRAINT FK_Claims FOREIGN KEY(PolicyID) REFERENCES InsurancePolicies(PolicyID))

select * from InsurancePolicies
select * from Claims

-----OnlineBankingUsers

CREATE TABLE OnlineBankingUsers
	(UserID  INT IDENTITY (1,1) PRIMARY KEY, 
	CustomerID INT, 
	UserName VARCHAR(50), 
	PasswordHash VARCHAR(100), 
	LastLogin DATE, 
	CONSTRAINT FK_OnlineBankingUsers FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))

	select * from  OnlineBankingUsers

	ALTER TABLE OnlineBankingUsers
ALTER COLUMN PasswordHash VARCHAR(100);

---UserAccessLogs 
drop table UserAccessLogs
CREATE TABLE UserAccessLogs
	(LogID INT IDENTITY (1,1) PRIMARY KEY, 
	UserID INT,
	ActionType VARCHAR(50), 
	TimeStamp DATE
	CONSTRAINT FK_UserAccessLogs FOREIGN KEY(UserID) REFERENCES OnlineBankingUsers(UserID))

	select * from 
	UserAccessLogs

	alter table UserAccessLogs
	drop  FK_UserAccessLogs

------FraudDetection

	CREATE TABLE FraudDetection 
	(FraudID INT identity(1,1) PRIMARY KEY, 
	CustomerID INT, 
	TransactionID INT, 
	RiskLevel VARCHAR(50), 
	ReportedDate DATE, 
	CONSTRAINT FK_FraudDetection FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))


-------Investments

CREATE TABLE Investments 
	(InvestmentID INT identity(1,1) PRIMARY KEY, 
	CustomerID INT, 
	InvestmentType VARCHAR(50), 
	Amount DECIMAL(10,2), 
	ROI DECIMAL(10,2), 
	MaturityDate DATE 
	CONSTRAINT FK_Investments FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID))



-----Employees

CREATE TABLE Employees 
	(EmployeeID INT identity(1,1) PRIMARY KEY, 
	BranchID INT,
	FullName VARCHAR(50), 
	Position VARCHAR(50), 
	Department VARCHAR(50), 
	Salary DECIMAL(10,2), 
	HireDate DATE, 
	Status VARCHAR(50))
	ALTER TABLE Employees
	add
	CONSTRAINT FK_Employees FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)

--alter table Employees
--drop FK_Employees


	--1.Departments
	drop table Departments

CREATE TABLE Departments
	(DepartmentID INT identity (1,1) PRIMARY KEY, 
	EmployeeID INT, 
	DepartmentName VARCHAR(50), 
	ManagerID INT, 
	CONSTRAINT FK_Departments FOREIGN KEY(ManagerID) REFERENCES Employees(EmployeeID))
	

	--alter table Departments
	--drop FK_Departments



--2.Salaries 
CREATE TABLE Salaries
	(SalaryID INT identity (1,1) PRIMARY KEY, 
	EmployeeID INT, 
	BaseSalary DECIMAL(10,2), 
	Bonus DECIMAL(10,2), 
	Deductions DECIMAL(10,2), 
	PaymentDate DATE, 
	CONSTRAINT FK_Salaries FOREIGN KEY(EmployeeID) REFERENCES Employees(EmployeeID))

----EmployeeAttendance
	CREATE TABLE EmployeeAttendance 
	(AttendanceID INT identity (1,1)PRIMARY KEY, 
	EmployeeID INT, 
	CheckinTime TIME, 
	CheckOutTime TIME, 
	TotalHours DECIMAL(10,2), 
	CONSTRAINT FK_EmployeeAttendance FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID))


	----Branches
	drop table Branches

	CREATE TABLE Branches
	(BranchID INT identity(1,1) PRIMARY KEY, 
	BranchName VARCHAR(50), 
	Address VARCHAR(50), 
	City VARCHAR(50), 
	State VARCHAR(50), 
	Country VARCHAR(50), 
	ManagerID INT, 
	ContactNumber INT)

	ALTER TABLE Branches
ALTER COLUMN Address VARCHAR(200)

ALTER TABLE Branches
ALTER COLUMN ContactNumber BIGINT
	drop table Accounts


	CREATE TABLE Accounts 
	(AccountID INT identity (1,1)PRIMARY KEY, 
	CustomerID INT, 
	AccounType VARCHAR(50), 
	Balance DECIMAL(10,2), 
	Currency DECIMAL(10,2), 
	Status VARCHAR(50), 
	BranchID INT,
	CreatedDate DATE, 
	CONSTRAINT FK_Accounts FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))
ALTER TABLE Accounts
ADD CONSTRAINT FK_FK_Accounts2 FOREIGN KEY(BranchID) REFERENCES Branches(BranchID)


-----transactions 

DROP TABLE Transactions
CREATE TABLE Transactions 
	(TransactionID INT identity (1,1) PRIMARY KEY, 
	AccountID INT,
	TransactionType VARCHAR(50), 
	Amount DECIMAL(10,2), 
	Currency VARCHAR(10), 
	Date DATETIME2, 
	Status VARCHAR(50), 
	ReferenceNO INT, 
	CONSTRAINT FK_Transactions FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID))

SELECT * FROM Transactions

--	ALTER TABLE Transactions
--ALTER COLUMN Currency VARCHAR(10);

----Date Data type ni Datime2 o'zgartirb minut va sotalarni ham olish

--ALTER TABLE Transactions
--ALTER Column Date DATETIME2;

------two separate tables 

CREATE TABLE RegulatoryReports
	(ReportID INT identity (1,1)PRIMARY KEY, 
	ReportType VARCHAR(50), 
	SubmissionDate DATE)



CREATE TABLE CyberSecurity
	(IncidentID INT identity (1,1) PRIMARY KEY, 
	AffectedSystem VARCHAR(50), 
	ReportedDate DATE, 
	ResolutionStatus VARCHAR(50))
