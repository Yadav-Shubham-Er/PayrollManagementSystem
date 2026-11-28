CREATE DATABASE PayrollDB;
GO

USE PayrollDB;
GO

----------------------------------------------------------  table creation ----------------------------------------------------
 
-- 1. Departments Table
CREATE TABLE Departments
(
    DepartmentId INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL UNIQUE,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

-- 2. Employees Table
CREATE TABLE Employees
(
    EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeCode NVARCHAR(20) NOT NULL UNIQUE,
    EmployeeName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    BasicSalary DECIMAL(18,2) NOT NULL,
    DepartmentId INT NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Employees_Departments
    FOREIGN KEY (DepartmentId)
    REFERENCES Departments(DepartmentId),

    CONSTRAINT CK_Employees_BasicSalary
    CHECK (BasicSalary > 0)
);
GO

-- 3. Attendance Table
CREATE TABLE Attendance
(
    AttendanceId INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId INT NOT NULL,
    Month INT NOT NULL,
    Year INT NOT NULL,
    WorkingDays INT NOT NULL,
    DaysPresent INT NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Attendance_Employees
    FOREIGN KEY (EmployeeId)
    REFERENCES Employees(EmployeeId),

    CONSTRAINT UQ_Attendance_Employee_Month_Year
    UNIQUE (EmployeeId, Month, Year),

    CONSTRAINT CK_Attendance_Month
    CHECK (Month BETWEEN 1 AND 12),

    CONSTRAINT CK_Attendance_Year
    CHECK (Year >= 2000),

    CONSTRAINT CK_Attendance_WorkingDays
    CHECK (WorkingDays > 0),

    CONSTRAINT CK_Attendance_DaysPresent
    CHECK (DaysPresent >= 0 AND DaysPresent <= WorkingDays)
);
GO

-- 4. PayrollRuns Table
CREATE TABLE PayrollRuns
(
    PayrollRunId INT IDENTITY(1,1) PRIMARY KEY,
    Month INT NOT NULL,
    Year INT NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Finalized',
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),

    CONSTRAINT UQ_PayrollRuns_Month_Year
    UNIQUE (Month, Year),

    CONSTRAINT CK_PayrollRuns_Month
    CHECK (Month BETWEEN 1 AND 12),

    CONSTRAINT CK_PayrollRuns_Year
    CHECK (Year >= 2000),

    CONSTRAINT CK_PayrollRuns_Status
    CHECK (Status IN ('Draft', 'Finalized'))
);
GO

-- 5. PayrollDetails Table
CREATE TABLE PayrollDetails
(
    PayrollDetailId INT IDENTITY(1,1) PRIMARY KEY,
    PayrollRunId INT NOT NULL,
    EmployeeId INT NOT NULL,

    EmployeeName NVARCHAR(100) NOT NULL,
    BasicSalary DECIMAL(18,2) NOT NULL,
    WorkingDays INT NOT NULL,
    DaysPresent INT NOT NULL,

    GrossPay DECIMAL(18,2) NOT NULL,
    PFDeduction DECIMAL(18,2) NOT NULL,
    ProfessionalTax DECIMAL(18,2) NOT NULL,
    NetPay DECIMAL(18,2) NOT NULL,

    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_PayrollDetails_PayrollRuns
    FOREIGN KEY (PayrollRunId)
    REFERENCES PayrollRuns(PayrollRunId),

    CONSTRAINT FK_PayrollDetails_Employees
    FOREIGN KEY (EmployeeId)
    REFERENCES Employees(EmployeeId),

    CONSTRAINT UQ_PayrollDetails_Run_Employee
    UNIQUE (PayrollRunId, EmployeeId),

    CONSTRAINT CK_PayrollDetails_WorkingDays
    CHECK (WorkingDays > 0),

    CONSTRAINT CK_PayrollDetails_DaysPresent
    CHECK (DaysPresent >= 0 AND DaysPresent <= WorkingDays),

    CONSTRAINT CK_PayrollDetails_Amounts
    CHECK (
        BasicSalary > 0
        AND GrossPay >= 0
        AND PFDeduction >= 0
        AND ProfessionalTax >= 0
        
    )
);
GO
----------------------------------------------------------------------------------------------------------------------

