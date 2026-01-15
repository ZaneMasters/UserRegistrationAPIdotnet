using System.Data;
using Dapper;
using UserRegistration.Api.Data;
using UserRegistration.Api.DTOs;
using UserRegistration.Api.Interfaces;

namespace UserRegistration.Api.Repositories;

public class UserRepository : IUserRepository
{
    private readonly DbConnectionFactory _factory;

    public UserRepository(DbConnectionFactory factory)
    {
        _factory = factory;
    }

    public async Task CreateUserAsync(CreateUserRequest request)
    {
        using var connection = _factory.CreateConnection();

        var parameters = new
        {
            p_name = request.Name,
            p_phone = request.Phone,
            p_address = request.Address,
            p_country_id = request.CountryId,
            p_department_id = request.DepartmentId,
            p_municipality_id = request.MunicipalityId
        };

        await connection.ExecuteAsync(
            "sp_create_user",
            parameters,
            commandType: CommandType.StoredProcedure
        );
    }
}
