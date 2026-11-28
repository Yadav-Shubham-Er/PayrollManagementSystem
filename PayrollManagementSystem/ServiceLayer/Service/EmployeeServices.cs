using PayrollManagementSystem.Models;
using PayrollManagementSystem.RepositoryLayer.IRepository;
using PayrollManagementSystem.ServiceLayer.IService;
using System.Data;

namespace PayrollManagementSystem.ServiceLayer.Service
{
    public class EmployeeServices: IEmployeeServices
    {
        private readonly IDapperServices _dapper;

        public EmployeeServices(IDapperServices dapper)
        {
            _dapper = dapper;
        }

        public async Task<List<Employees>> GetAllEmployeesAsync()
        {
            string query = @"
                    SELECT
                    EmployeeId,
                    EmployeeCode,
                    EmployeeName,
                    Email,
                    BasicSalary,
                    DepartmentId,
                    IsActive
                FROM Employees
                WHERE IsActive = 1";

            return await _dapper.GetAllAsync<Employees>(
                query,
                null,
                commandType: CommandType.Text
            );
        }
    }
}
