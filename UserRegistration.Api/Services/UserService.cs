using UserRegistration.Api.DTOs;
using UserRegistration.Api.Interfaces;

namespace UserRegistration.Api.Services;

public class UserService
{
    private readonly IUserRepository _repository;

    public UserService(IUserRepository repository)
    {
        _repository = repository;
    }

    public async Task CreateUserAsync(CreateUserRequest request)
    {
        if (string.IsNullOrWhiteSpace(request.Name))
            throw new ArgumentException("Nombre es obligatorio");

        if (string.IsNullOrWhiteSpace(request.Phone))
            throw new ArgumentException("Teléfono es obligatorio");

        await _repository.CreateUserAsync(request);
    }
}
