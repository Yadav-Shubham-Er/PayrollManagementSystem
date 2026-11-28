
---------- usp_RunPayroll for genrate payroll of each employee by passing month and year -------------------

-- EXEC usp_RunPayroll @Month = 11, @Year = 2026;
--go

USE PayrollDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_RunPayroll
(
    @Month INT,
    @Year INT
)
AS
BEGIN
    SET NOCOUNT ON;  -- Unnecessary messages reduce karne ke liye hai
    SET XACT_ABORT ON; -- Runtime error aane par current transaction ko automatically terminate/rollback karwane ke liye hai.

    DECLARE @PayrollRunId INT;

    BEGIN TRY

        BEGIN TRANSACTION

        -- 1. Validate Month and Year
        IF @Month NOT BETWEEN 1 AND 12
        BEGIN
            ;THROW 50001, 'Invalid month. Month must be between 1 and 12.', 1; -- THROW error_number, message, state;
        END

        IF @Year < 2000 OR @Year > 2100
        BEGIN
            ;THROW 50002, 'Invalid payroll year.', 1;  -- THROW error_number, message, state;
        END

        -- 2. Check whether payroll already exists
        IF EXISTS
        (
            SELECT 1
            FROM PayrollRuns
            WHERE [Month] = @Month
              AND [Year] = @Year
        )
        BEGIN
            ;THROW 50003, 'Payroll already generated for this month.', 1;   -- THROW error_number, message, state;
        END

        -- 3. Validate attendance data
        IF NOT EXISTS
        (
            SELECT 1
            FROM Attendance
            WHERE [Month] = @Month
              AND [Year] = @Year
        )
        BEGIN
            ;THROW 50004, 'Attendance records not found for this month.', 1;   -- THROW error_number, message, state;
        END

        IF EXISTS
        (
            SELECT 1
            FROM Attendance
            WHERE [Month] = @Month
              AND [Year] = @Year
              AND WorkingDays <= 0
        )
        BEGIN
            ;THROW 50005, 'Working days must be greater than zero.', 1;   -- THROW error_number, message, state;
        END

        -- 4. Create Payroll Run
        INSERT INTO PayrollRuns
        (
            [Month],
            [Year],
            [Status]
        )
        VALUES
        (
            @Month,
            @Year,
            'Draft'
        );

        -- 5. Get newly generated PayrollRunId
        SET @PayrollRunId = CONVERT(INT, SCOPE_IDENTITY());

        -- 6. Calculate salary and insert Payroll Details
        INSERT INTO PayrollDetails
        (
            PayrollRunId,
            EmployeeId,
            EmployeeName,
            BasicSalary,
            WorkingDays,
            DaysPresent,
            GrossPay,
            PFDeduction,
            ProfessionalTax,
            NetPay
        )
        SELECT
            @PayrollRunId,
            E.EmployeeId,
            E.EmployeeName,
            E.BasicSalary,
            A.WorkingDays,
            A.DaysPresent,

            -- Gross Salary
            CAST(
                (E.BasicSalary / NULLIF(A.WorkingDays, 0))
                * A.DaysPresent
                AS DECIMAL(18,2)
            ),

            -- PF Deduction: 12% of Basic Salary
            CAST(E.BasicSalary * 0.12 AS DECIMAL(18,2)),

            -- Professional Tax
            CAST(200 AS DECIMAL(18,2)),

            -- Net Salary
            CAST(
                (
                    (E.BasicSalary / NULLIF(A.WorkingDays, 0))
                    * A.DaysPresent
                )
                - (E.BasicSalary * 0.12)
                - 200
                AS DECIMAL(18,2)
            )

        FROM Employees E

        INNER JOIN Attendance A
            ON E.EmployeeId = A.EmployeeId

        WHERE A.[Month] = @Month
          AND A.[Year] = @Year
          AND E.IsActive = 1;

        -- 7. Commit Transaction
        COMMIT TRANSACTION;

        -- 8. Return Payroll Summary
        SELECT
            @PayrollRunId AS PayrollRunId,
            @Month AS PayrollMonth,
            @Year AS PayrollYear,
            COUNT(*) AS TotalEmployees,
            SUM(NetPay) AS TotalNetSalary,
            'Draft' AS PayrollStatus
        FROM PayrollDetails
        WHERE PayrollRunId = @PayrollRunId;

    END TRY

    BEGIN CATCH

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END;

        THROW;

    END CATCH

END
GO
-------------------------------------------------------------------------------------------------------------------------
