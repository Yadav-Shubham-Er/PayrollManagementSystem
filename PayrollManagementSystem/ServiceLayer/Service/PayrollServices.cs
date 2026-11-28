using Dapper;
using Microsoft.Data.SqlClient;
using PayrollManagementSystem.Models;
using PayrollManagementSystem.Models.DTOs;
using PayrollManagementSystem.RepositoryLayer.IRepository;
using PayrollManagementSystem.RepositoryLayer.Repository;
using PayrollManagementSystem.ServiceLayer.Exceptions;
using PayrollManagementSystem.ServiceLayer.IService;
using System.Data;

namespace PayrollManagementSystem.ServiceLayer.Service
{
    public class PayrollServices : IPayrollServices
    {
        private readonly IDapperServices _dapper;

        public PayrollServices(IDapperServices dapper)
        {
            _dapper = dapper;
        }

        public async Task<PayrollRunSummary?> RunPayrollAsync(int month, int year)
        {
            
            try
            {
                var parameters = new DynamicParameters();

                parameters.Add("@Month", month, DbType.Int32);
                parameters.Add("@Year", year, DbType.Int32);

                var result = await _dapper.GetAsync<PayrollRunSummary>("dbo.usp_RunPayroll", parameters, CommandType.StoredProcedure);

                return result;
            }
            catch (SqlException ex) when (ex.Number >= 50000)
            {
                throw new BusinessException(ex.Message, ex.Number);
            }
        }


        public async Task<PayrollDetailsSummary?> GetPayrollByMonthYearAsync(int month, int year)
        {
            var parameters = new DynamicParameters();

            parameters.Add("@Month", month, DbType.Int32);
            parameters.Add("@Year", year, DbType.Int32);

            var result = await _dapper
                .GetMultipleAsync<PayrollDetailsSummary, PayrollDetails>(
                    "dbo.usp_GetPayrollByMonthYear",
                    parameters,
                    CommandType.StoredProcedure);

            if (result.First == null)
                return null;

            result.First.Employees = result.Second;

            return result.First;
            

        }

        public async Task<EmployeePayslip?> GetEmployeePayslipAsync(int runId, int employeeId)
        {
            var parameters = new DynamicParameters();

            parameters.Add("@RunId", runId, DbType.Int32);
            parameters.Add("@EmployeeId", employeeId, DbType.Int32);

            return await _dapper.GetAsync<EmployeePayslip>("dbo.usp_GetEmployeePayslip", parameters, CommandType.StoredProcedure);
        }

    }
}