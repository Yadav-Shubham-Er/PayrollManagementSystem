using PayrollManagementSystem.Models;
using System.Data;

namespace PayrollManagementSystem.ServiceLayer.IService
{
    public interface IEmployeeServices
    {
        Task<List<Employees>> GetAllEmployeesAsync();
    }
}






