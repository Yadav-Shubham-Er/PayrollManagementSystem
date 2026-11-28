using Dapper;
using System.Data;

namespace PayrollManagementSystem.RepositoryLayer.IRepository
{
    public interface IDapperServices  
    {
        Task<T?> GetAsync<T>(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default
        );

        Task<List<T>> GetAllAsync<T>(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default
        );

        Task<int> ExecuteAsync(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default
        );

        Task<T?> ExecuteScalarAsync<T>(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default
        );

        Task<(TFirst? First, List<TSecond> Second)>GetMultipleAsync<TFirst, TSecond>(
        string sp,
        DynamicParameters? parms = null,
        CommandType commandType = CommandType.StoredProcedure,
        CancellationToken cancellationToken = default);

    }
}
