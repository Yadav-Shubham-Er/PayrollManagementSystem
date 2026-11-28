
# Payroll Management System

## 1. How to set up and run the project locally (step by step). 
## 2. Database setup instructions (connection string format, migration or script to run). 

# How to Run and Database Setup
1. Clone or download the repository.
2. Open the solution in Visual Studio.
3. Open SQL Server Management Studio (SSMS).
4. Execute the following SQL scripts in order:
   - Database/01_DatabaseSchema.sql
   - Database/02_SeedData.sql
   - Database/03_usp_RunPayroll.sql
   - Database/04_usp_GetPayrollByMonthYear.sql
5. Update the connection string in appsettings.json.
- In project PayrollManagementSystem > appsetting.json > at line 10 change your connection string.
- Change Server - (localdb)\\MSSQLLocalDB to (YOUR SERVER NAME) and save it.
- "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=PayrollDB;Trusted_Connection=True;TrustServerCertificate=True;" (for refrence)
6. Run the application.

## 3. Any assumptions you made that are not covered by the brief. 
- fill and save payroll data in excel file on single click of button.
- create crud operation for dapartment, employee and attadance record.
- implement authentcation and authorization with JWT token.
- implement CI/CD pipeline.


## 4. What you did not have time to complete, and what you would add next with more time.
Bonus deliverables (not required, but we love to see them) 
• Unit test for the net pay calculation logic (any framework: xUnit, NUnit, MSTest). 
• Pagination on the GET /payroll endpoint. 
• A printable payslip view per employee. 


## implemented bonus
• Return HTTP 409 Conflict if a payroll run already exists for the selected month/year.  (implemented)

## Required deliverables 
- completed


## Author
Shubham Yadav
