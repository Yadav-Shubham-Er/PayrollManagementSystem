

----------------------------------------------- seed data into table --------------------------------------------------
USE PayrollDB;
GO

-- 1. Departments
IF NOT EXISTS (SELECT 1 FROM Departments WHERE DepartmentName = 'IT')
    INSERT INTO Departments (DepartmentName) VALUES ('IT');

IF NOT EXISTS (SELECT 1 FROM Departments WHERE DepartmentName = 'HR')
    INSERT INTO Departments (DepartmentName) VALUES ('HR');
GO

-- 2. Employees
IF NOT EXISTS (SELECT 1 FROM Employees WHERE EmployeeCode = 'EMP001')
INSERT INTO Employees
(EmployeeCode, EmployeeName, Email, BasicSalary, DepartmentId, IsActive)
SELECT 'EMP001', 'Rahul Sharma', 'rahul@gmail.com', 30000, DepartmentId, 1
FROM Departments WHERE DepartmentName = 'IT';

IF NOT EXISTS (SELECT 1 FROM Employees WHERE EmployeeCode = 'EMP002')
INSERT INTO Employees
(EmployeeCode, EmployeeName, Email, BasicSalary, DepartmentId, IsActive)
SELECT 'EMP002', 'Amit Verma', 'amit@gmail.com', 25000, DepartmentId, 1
FROM Departments WHERE DepartmentName = 'IT';

IF NOT EXISTS (SELECT 1 FROM Employees WHERE EmployeeCode = 'EMP003')
INSERT INTO Employees
(EmployeeCode, EmployeeName, Email, BasicSalary, DepartmentId, IsActive)
SELECT 'EMP003', 'Priya Singh', 'priya@gmail.com', 35000, DepartmentId, 1
FROM Departments WHERE DepartmentName = 'IT';

IF NOT EXISTS (SELECT 1 FROM Employees WHERE EmployeeCode = 'EMP004')
INSERT INTO Employees
(EmployeeCode, EmployeeName, Email, BasicSalary, DepartmentId, IsActive)
SELECT 'EMP004', 'Neha Gupta', 'neha@gmail.com', 28000, DepartmentId, 1
FROM Departments WHERE DepartmentName = 'HR';

IF NOT EXISTS (SELECT 1 FROM Employees WHERE EmployeeCode = 'EMP005')
INSERT INTO Employees
(EmployeeCode, EmployeeName, Email, BasicSalary, DepartmentId, IsActive)
SELECT 'EMP005', 'Rohit Kumar', 'rohit@gmail.com', 32000, DepartmentId, 1
FROM Departments WHERE DepartmentName = 'HR';

GO

-- 3. Attendance for November 2026
IF NOT EXISTS (
    SELECT 1 FROM Attendance
    WHERE EmployeeId = (SELECT EmployeeId FROM Employees WHERE EmployeeCode = 'EMP001')
      AND [Month] = 11 AND [Year] = 2026
)
INSERT INTO Attendance (EmployeeId, [Month], [Year], WorkingDays, DaysPresent)
SELECT EmployeeId, 11, 2026, 26, 24
FROM Employees WHERE EmployeeCode = 'EMP001';

IF NOT EXISTS (
    SELECT 1 FROM Attendance
    WHERE EmployeeId = (SELECT EmployeeId FROM Employees WHERE EmployeeCode = 'EMP002')
      AND [Month] = 11 AND [Year] = 2026
)
INSERT INTO Attendance (EmployeeId, [Month], [Year], WorkingDays, DaysPresent)
SELECT EmployeeId, 11, 2026, 26, 23
FROM Employees WHERE EmployeeCode = 'EMP002';

IF NOT EXISTS (
    SELECT 1 FROM Attendance
    WHERE EmployeeId = (SELECT EmployeeId FROM Employees WHERE EmployeeCode = 'EMP003')
      AND [Month] = 11 AND [Year] = 2026
)
INSERT INTO Attendance (EmployeeId, [Month], [Year], WorkingDays, DaysPresent)
SELECT EmployeeId, 11, 2026, 26, 26
FROM Employees WHERE EmployeeCode = 'EMP003';

IF NOT EXISTS (
    SELECT 1 FROM Attendance
    WHERE EmployeeId = (SELECT EmployeeId FROM Employees WHERE EmployeeCode = 'EMP004')
      AND [Month] = 11 AND [Year] = 2026
)
INSERT INTO Attendance (EmployeeId, [Month], [Year], WorkingDays, DaysPresent)
SELECT EmployeeId, 11, 2026, 26, 24
FROM Employees WHERE EmployeeCode = 'EMP004';

IF NOT EXISTS (
    SELECT 1 FROM Attendance
    WHERE EmployeeId = (SELECT EmployeeId FROM Employees WHERE EmployeeCode = 'EMP005')
      AND [Month] = 11 AND [Year] = 2026
)
INSERT INTO Attendance (EmployeeId, [Month], [Year], WorkingDays, DaysPresent)
SELECT EmployeeId, 11, 2026, 26, 22
FROM Employees WHERE EmployeeCode = 'EMP005';
GO


---------------------------------------------------------------------------------------------------------------------------
