using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using PayrollManagementSystem.Models.DTOs;
using PayrollManagementSystem.ServiceLayer.Exceptions;
using PayrollManagementSystem.ServiceLayer.IService;

namespace PayrollManagementSystem.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class PayrollsController : ControllerBase
    {
        private readonly IPayrollServices _service;

        public PayrollsController(IPayrollServices service)
        {
            _service = service;
        }

        [HttpPost("run")]
        [ProducesResponseType(typeof(PayrollRunSummary), StatusCodes.Status201Created)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status409Conflict)]
        public async Task<IActionResult> RunPayroll([FromBody] RunPayrollRequest request)
        {
            try
            {
                var result = await _service.RunPayrollAsync(request.Month, request.Year);

                
                if (result == null)
                {
                    return Problem(
                        statusCode: StatusCodes.Status500InternalServerError,
                        title: "Payroll generation failed."
                    );
                }
                return StatusCode(StatusCodes.Status201Created, result);

            }
            catch (BusinessException ex)
            {
                if (ex.ErrorNumber == 50003)
                {
                    return Conflict(new
                    {
                        success = false,
                        message = ex.Message
                    });
                }
                return BadRequest(new
                {
                    success = false,
                    message = ex.Message
                });
            }
        }


        [HttpGet("{month:int}/{year:int}")]
        [ProducesResponseType(typeof(PayrollRunSummary), StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> GetPayrollByMonthYear(int month, int year)
        {
            if (month < 1 || month > 12 || year < 2000 || year > 2100)
            {
                return BadRequest(new
                {
                    message = "Invalid month or year."
                });
            }

            var result = await _service.GetPayrollByMonthYearAsync(month, year);

            if (result == null)
            {
                return NotFound(new
                {
                    message = $"Payroll not found for {month}/{year}."
                });
            }

            return Ok(result);
        }

        // GET: api/payroll/{runId}/slip/{employeeId}

        [HttpGet("{runId:int}/slip/{employeeId:int}")]
        public async Task<IActionResult> GetEmployeePayslip(int runId, int employeeId)
        {
            if (runId <= 0 || employeeId <= 0)
            {
                return BadRequest(new
                {
                    message = "Invalid Payroll Run ID or Employee ID."
                });
            }

            var payslip = await _service.GetEmployeePayslipAsync(runId, employeeId);

            if (payslip == null)
            {
                return NotFound(new
                {
                    message = "Payslip not found for this employee and payroll run."
                });
            }

            return Ok(payslip);
        }



    }
}
