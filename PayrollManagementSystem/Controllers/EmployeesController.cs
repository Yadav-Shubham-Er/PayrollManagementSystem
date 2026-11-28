using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using PayrollManagementSystem.ServiceLayer.IService;
using static PayrollManagementSystem.ServiceLayer.IService.IEmployeeServices;

namespace PayrollManagementSystem.Controllers
{
    //[Route("api/[controller]")]
    [Route("api/employees")]
    [ApiController]
    public class EmployeesController : ControllerBase
    {
        private readonly IEmployeeServices _service;

        public EmployeesController(IEmployeeServices service)
        {
            _service = service;
        }


        // testing coomment -  added git version control
        [HttpGet]
        public async Task<IActionResult> GetEmployees()
        {
            var employees = await _service.GetAllEmployeesAsync();


            return Ok(employees);
        }
    }
}
