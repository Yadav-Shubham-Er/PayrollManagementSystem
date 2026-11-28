namespace PayrollManagementSystem.Models.DTOs
{
    public class PayrollDetailsSummary
    {
        public int PayrollRunId { get; set; }
        public int PayrollMonth { get; set; }
        public int PayrollYear { get; set; }
        public int TotalEmployees { get; set; }
        public decimal TotalNetSalary { get; set; }
        public string PayrollStatus { get; set; } = string.Empty;

        public List<PayrollDetails> Employees { get; set; }
            = new List<PayrollDetails>();
    }
}
