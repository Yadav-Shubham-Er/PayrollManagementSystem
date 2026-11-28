
---------------------------- usp_GetPayrollByMonthYear for get Payroll by passing month and year --------------------------

--exec usp_GetPayrollByMonthYear @Month = 11, @Year = 2026
--go

USE PayrollDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_GetPayrollByMonthYear
(
    @Month INT,
    @Year INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        PR.PayrollRunId,
        PR.[Month] AS PayrollMonth,
        PR.[Year] AS PayrollYear,

        
        COUNT(PD.EmployeeId) AS TotalEmployees,

        
        ISNULL(SUM(PD.NetPay), 0) AS TotalNetSalary,

        
        PR.[Status] AS PayrollStatus

    FROM PayrollRuns PR

    LEFT JOIN PayrollDetails PD
        ON PR.PayrollRunId = PD.PayrollRunId

    WHERE PR.[Month] = @Month
      AND PR.[Year] = @Year

    GROUP BY
        PR.PayrollRunId,
        PR.[Month],
        PR.[Year],
        PR.[Status];

    SELECT
    E.EmployeeId,
    E.EmployeeName,
    PD.BasicSalary,
    PD.WorkingDays,
    PD.DaysPresent,
    PD.GrossPay,
    PD.PFDeduction,
    PD.ProfessionalTax,
    PD.NetPay
FROM PayrollDetails PD
INNER JOIN Employees E
    ON E.EmployeeId = PD.EmployeeId
INNER JOIN PayrollRuns PR
    ON PR.PayrollRunId = PD.PayrollRunId
WHERE PR.[Month] = @Month
  AND PR.[Year] = @Year
ORDER BY E.EmployeeId;

END

GO