namespace PayrollManagementSystem.Models
{
    public class Employees
    {
        public int EmployeeId { get; set; }

        public string EmployeeCode { get; set; } = string.Empty;

        public string EmployeeName { get; set; } = string.Empty;

        public string Email { get; set; } = string.Empty;

        public decimal BasicSalary { get; set; }

        public int DepartmentId { get; set; }

        public bool IsActive { get; set; }


//        EmployeeId
//EmployeeCode
//EmployeeName
//Email
//BasicSalary
//DepartmentId
//IsActive
//CreatedAt



    }
}
