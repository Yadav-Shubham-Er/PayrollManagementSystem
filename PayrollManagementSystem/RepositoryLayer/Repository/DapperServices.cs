using Dapper;
using Microsoft.Data.SqlClient;
using PayrollManagementSystem.RepositoryLayer.IRepository;
using System.Data;

namespace PayrollManagementSystem.RepositoryLayer.Repository
{

    public class DapperServices : IDapperServices
    {
        private readonly IConfiguration _config;

        private const string ConnectionString = "DefaultConnection";

        public DapperServices(IConfiguration config)
        {
            _config = config;
        }

       
        public async Task<T?> GetAsync<T>(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default)
        {
            await using var db = new SqlConnection(
                _config.GetConnectionString(ConnectionString));

            await db.OpenAsync(cancellationToken);

            var command = new CommandDefinition(
                sp,
                parms,
                commandType: commandType,
                cancellationToken: cancellationToken
            );

            return await db.QueryFirstOrDefaultAsync<T>(command);
        }

        
        public async Task<List<T>> GetAllAsync<T>(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default)
        {
            await using var db = new SqlConnection(
                _config.GetConnectionString(ConnectionString));

            await db.OpenAsync(cancellationToken);

            var command = new CommandDefinition(
                sp,
                parms,
                commandType: commandType,
                cancellationToken: cancellationToken
            );

            var result = await db.QueryAsync<T>(command);

            return result.ToList();
        }

        
        public async Task<int> ExecuteAsync(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default)
        {
            await using var db = new SqlConnection(
                _config.GetConnectionString(ConnectionString));

            await db.OpenAsync(cancellationToken);

            var command = new CommandDefinition(
                sp,
                parms,
                commandType: commandType,
                cancellationToken: cancellationToken
            );

            return await db.ExecuteAsync(command);
        }

        
        public async Task<T?> ExecuteScalarAsync<T>(
            string sp,
            DynamicParameters? parms = null,
            CommandType commandType = CommandType.StoredProcedure,
            CancellationToken cancellationToken = default)
        {
            await using var db = new SqlConnection(
                _config.GetConnectionString(ConnectionString));

            await db.OpenAsync(cancellationToken);

            var command = new CommandDefinition(
                sp,
                parms,
                commandType: commandType,
                cancellationToken: cancellationToken
            );

            return await db.ExecuteScalarAsync<T>(command);
        }

        
        public async Task<(TFirst? First, List<TSecond> Second)>GetMultipleAsync<TFirst, TSecond>(
        string sp,
        DynamicParameters? parms = null,
        CommandType commandType = CommandType.StoredProcedure,
        CancellationToken cancellationToken = default)
        {
            await using var db = new SqlConnection(
                _config.GetConnectionString(ConnectionString));

            await db.OpenAsync(cancellationToken);

            var command = new CommandDefinition(
                sp,
                parms,
                commandType: commandType,
                cancellationToken: cancellationToken);

            using var multi = await db.QueryMultipleAsync(command);

            var first = await multi.ReadFirstOrDefaultAsync<TFirst>();

            var second = (await multi.ReadAsync<TSecond>()).ToList();

            return (first, second);
        }
    }
}







