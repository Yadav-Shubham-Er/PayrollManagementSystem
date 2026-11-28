using System.ComponentModel.DataAnnotations;

namespace PayrollManagementSystem.Models.DTOs
{
    public class RunPayrollRequest
    {
        [Required]
        [Range(1, 12)]
        public int Month { get; set; }

        [Required]
        [Range(2000, 2100)]
        public int Year { get; set; }
    }
}
