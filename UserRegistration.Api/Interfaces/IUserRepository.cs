using UserRegistration.Api.DTOs;

namespace UserRegistration.Api.Interfaces;

public interface IUserRepository
{
    Task CreateUserAsync(CreateUserRequest request);
}
