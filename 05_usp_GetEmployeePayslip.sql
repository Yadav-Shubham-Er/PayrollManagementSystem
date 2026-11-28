USE PayrollDB
GO

CREATE PROCEDURE [dbo].[usp_GetEmployeePayslip]
(
    @RunId INT,
    @EmployeeId INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        PR.PayrollRunId,
        PR.[Month] AS PayrollMonth,
        PR.[Year] AS PayrollYear,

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

    WHERE PD.PayrollRunId = @RunId
      AND PD.EmployeeId = @EmployeeId;
END;