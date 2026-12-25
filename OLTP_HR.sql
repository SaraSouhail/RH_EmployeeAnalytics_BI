ALTER DATABASE OLTP_HR SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

DROP DATABASE OLTP_HR;
GO

CREATE DATABASE OLTP_HR;
GO
USE OLTP_HR;
GO

CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,   -- Clé technique (surrogate key)
    EmployeeNumber INT,                         -- Clé naturelle (du fichier source)
    Age INT,
    Gender NVARCHAR(20),
    MaritalStatus NVARCHAR(20),
    DistanceFromHome INT,
    Education INT,
    EducationField NVARCHAR(50), 
    Department NVARCHAR(50),
    JobRole NVARCHAR(50),
    JobLevel INT,
    BusinessTravel NVARCHAR(50),
    StandardHours INT
);
GO



CREATE TABLE Satisfactions (
    SatisfactionID INT IDENTITY(1,1) PRIMARY KEY,
    JobSatisfaction INT,
    EnvironmentSatisfaction INT,
    RelationshipSatisfaction INT,
    WorkLifeBalance INT,
    JobInvolvement INT,
    PerformanceRating INT
);
GO

CREATE TABLE Compensations (
    CompensationID INT IDENTITY(1,1) PRIMARY KEY,
    MonthlyIncome INT,
    HourlyRate INT,
    DailyRate INT,
    PercentSalaryHike INT,
    StockOptionLevel INT,
    OverTime NVARCHAR(10)
);
GO

CREATE TABLE EmployeeAnalytics (
    EmployeeAnalyticID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    SatisfactionID INT,
    CompensationID INT,
    Attrition NVARCHAR(10),
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    NumCompaniesWorked INT,

    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (SatisfactionID) REFERENCES Satisfactions(SatisfactionID),
    FOREIGN KEY (CompensationID) REFERENCES Compensations(CompensationID)
);
GO
-- flat file RawData_HR
-- inserting data :

INSERT INTO OLTP_HR.dbo.Employees (
    EmployeeNumber,
    Age,
    Gender,
    MaritalStatus,
    DistanceFromHome,
    Education,
    EducationField,
    Department,
    JobRole,
    JobLevel,
    BusinessTravel,
    StandardHours
)
SELECT
    EmployeeNumber,
    Age,
    Gender,
    MaritalStatus,
    DistanceFromHome,
    Education,
    EducationField,
    Department,
    JobRole,
    JobLevel,
    BusinessTravel,
    StandardHours
FROM dbo.RawData_HR;

INSERT INTO OLTP_HR.dbo.Satisfactions (
    JobSatisfaction,
    EnvironmentSatisfaction,
    RelationshipSatisfaction,
    WorkLifeBalance,
    JobInvolvement,
    PerformanceRating
)
SELECT
    JobSatisfaction,
    EnvironmentSatisfaction,
    RelationshipSatisfaction,
    WorkLifeBalance,
    JobInvolvement,
    PerformanceRating
FROM dbo.RawData_HR;

INSERT INTO OLTP_HR.dbo.Compensations (
    MonthlyIncome,
    HourlyRate,
    DailyRate,
    PercentSalaryHike,
    StockOptionLevel,
    OverTime
)
SELECT
    MonthlyIncome,
    HourlyRate,
    DailyRate,
    PercentSalaryHike,
    StockOptionLevel,
    OverTime
FROM dbo.RawData_HR;


INSERT INTO OLTP_HR.dbo.EmployeeAnalytics (
    EmployeeID,
    SatisfactionID,
    CompensationID,
    Attrition,
    YearsAtCompany,
    YearsInCurrentRole,
    YearsSinceLastPromotion,
    YearsWithCurrManager,
    TotalWorkingYears,
    TrainingTimesLastYear,
    NumCompaniesWorked
)
SELECT
    e.EmployeeID,
    s.SatisfactionID,
    c.CompensationID,
    r.Attrition,
    r.YearsAtCompany,
    r.YearsInCurrentRole,
    r.YearsSinceLastPromotion,
    r.YearsWithCurrManager,
    r.TotalWorkingYears,
    r.TrainingTimesLastYear,
    r.NumCompaniesWorked
FROM dbo.RawData_HR r
JOIN OLTP_HR.dbo.Employees e 
    ON r.EmployeeNumber = e.EmployeeNumber
JOIN OLTP_HR.dbo.Satisfactions s 
    ON r.JobSatisfaction = s.JobSatisfaction
   AND r.EnvironmentSatisfaction = s.EnvironmentSatisfaction
   AND r.RelationshipSatisfaction = s.RelationshipSatisfaction
   AND r.WorkLifeBalance = s.WorkLifeBalance
   AND r.JobInvolvement = s.JobInvolvement
   AND r.PerformanceRating = s.PerformanceRating
JOIN OLTP_HR.dbo.Compensations c 
    ON r.MonthlyIncome = c.MonthlyIncome
   AND r.HourlyRate = c.HourlyRate
   AND r.DailyRate = c.DailyRate
   AND r.PercentSalaryHike = c.PercentSalaryHike
   AND r.StockOptionLevel = c.StockOptionLevel
   AND r.OverTime = c.OverTime;


select * from Employees;
select * from Compensations;
select * from Satisfactions;
select * from EmployeeAnalytics;
