namespace PayrollManagementSystem.Models.DTOs
{
    public class PayrollRunSummary
    {
        public int PayrollRunId { get; set; }

        public int PayrollMonth { get; set; }

        public int PayrollYear { get; set; }

        public int TotalEmployees { get; set; }

        public decimal TotalNetSalary { get; set; }

        public string PayrollStatus { get; set; } = string.Empty;
    }
}
