USE master;
GO

DROP DATABASE DW_HR;
GO


CREATE DATABASE DW_HR;
GO

USE DW_HR;
GO

CREATE TABLE DimEmployee (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeNumber INT,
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

CREATE TABLE DimSatisfaction (
    SatisfactionID INT IDENTITY(1,1) PRIMARY KEY,
    JobSatisfaction INT,
    EnvironmentSatisfaction INT,
    RelationshipSatisfaction INT,
    WorkLifeBalance INT,
    JobInvolvement INT,
    PerformanceRating INT
);
GO

CREATE TABLE DimCompensation (
    CompensationID INT IDENTITY(1,1) PRIMARY KEY,
    MonthlyIncome INT,
    HourlyRate INT,
    DailyRate INT,
    PercentSalaryHike INT,
    StockOptionLevel INT,
    OverTime NVARCHAR(10)
);
GO

CREATE TABLE FaitsEmployeeAnalytics (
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

    FOREIGN KEY (EmployeeID) REFERENCES DimEmployee(EmployeeID),
    FOREIGN KEY (SatisfactionID) REFERENCES DimSatisfaction(SatisfactionID),
    FOREIGN KEY (CompensationID) REFERENCES DimCompensation(CompensationID)
);
GO


select * from DimEmployee;
select * from DimSatisfaction;
select * from DimCompensation;
select * from FaitsEmployeeAnalytics;