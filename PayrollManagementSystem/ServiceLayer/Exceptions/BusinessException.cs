namespace PayrollManagementSystem.ServiceLayer.Exceptions
{
    
    public class BusinessException : Exception
    {
        public int ErrorNumber { get; }

        public BusinessException(string message, int errorNumber)
            : base(message)
        {
            ErrorNumber = errorNumber;
        }



    }




}
