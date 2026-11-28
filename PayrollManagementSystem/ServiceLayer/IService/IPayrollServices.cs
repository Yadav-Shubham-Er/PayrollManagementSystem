using PayrollManagementSystem.Models.DTOs;

namespace PayrollManagementSystem.ServiceLayer.IService
{
    public interface IPayrollServices
    {
        Task<PayrollRunSummary?> RunPayrollAsync(int month,int year);
        
        Task<PayrollDetailsSummary?> GetPayrollByMonthYearAsync(int month, int year);
        Task<EmployeePayslip?> GetEmployeePayslipAsync(int runId, int employeeId);
    }
}
