using Microsoft.AspNetCore.Mvc;
using UserRegistration.Api.DTOs;
using UserRegistration.Api.Services;

namespace UserRegistration.Api.Controllers;

[ApiController]
[Route("api/users")]
public class UserController : ControllerBase
{
    private readonly UserService _service;

    public UserController(UserService service)
    {
        _service = service;
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] CreateUserRequest request)
    {
        await _service.CreateUserAsync(request);
        return Ok("Usuario registrado correctamente");
    }
}
