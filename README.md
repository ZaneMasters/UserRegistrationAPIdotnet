# User Registration API

API REST desarrollada en **.NET 9** que permite registrar usuarios con información de ubicación (País, Departamento y Municipio), utilizando **PostgreSQL** como base de datos y **Stored Procedures** para el acceso a datos.

Esta solución fue desarrollada como prueba técnica, aplicando buenas prácticas, diseño relacional y patrones de desarrollo.

---

## 🛠️ Tecnologías utilizadas

- .NET 9 (ASP.NET Web API)
- PostgreSQL
- Dapper
- Npgsql
- Swagger (OpenAPI)

---

## 📐 Arquitectura y buenas prácticas

- **API REST** siguiendo principios de separación de capas
- **Repository Pattern** para acceso a datos
- **Service Layer** para lógica de negocio
- **DTOs** para transporte de datos
- **Dependency Injection**
- Acceso a base de datos exclusivamente mediante **Stored Procedures**

---

## 🗄️ Base de datos

### Nombre de la base de datos
```
user_registration_db
```

### Creación de la base de datos
Ejecutar manualmente en PostgreSQL:

```sql
CREATE DATABASE user_registration_db;
```

Luego conectarse a la base de datos creada:

```sql
\c user_registration_db;
```

---

## 📜 Scripts SQL incluidos

La carpeta `database/` contiene los siguientes scripts:

1. **tables.sql**  
   - Creación de tablas:
     - country
     - department
     - municipality
     - app_user
   - Relaciones y claves foráneas

2. **stored_procedures.sql**  
   - Stored Procedure:
     - `sp_create_user`: Inserta un usuario validando integridad y datos obligatorios

3. **seed.sql** (opcional)  
   - Datos de prueba para país, departamento y municipio

### Orden de ejecución recomendado

1. Crear la base de datos
2. Ejecutar `tables.sql`
3. Ejecutar `stored_procedures.sql`
4. (Opcional) Ejecutar `seed.sql`

---

## ⚙️ Configuración de la aplicación

Editar el archivo `appsettings.json`:

```json
{
  "ConnectionStrings": {
    "PostgreSql": "Host=localhost;Port=5432;Database=user_registration_db;Username=postgres;Password=postgres"
  }
}
```

Ajustar usuario y contraseña según el entorno local.

---

## ▶️ Ejecución del proyecto

Desde la carpeta del proyecto:

```bash
dotnet restore
dotnet run
```

La API quedará disponible en:

```
https://localhost:{puerto}/swagger
```

---

## 📌 Endpoint disponible

### Registrar usuario

**POST** `/api/users`

#### Body (JSON)
```json
{
  "name": "Juan Pérez",
  "phone": "3001234567",
  "address": "Calle 123",
  "countryId": 1,
  "departmentId": 1,
  "municipalityId": 1
}
```

#### Respuesta exitosa
```
200 OK
Usuario registrado correctamente
```

---

## 🧪 Validaciones implementadas

- Campos obligatorios (nombre, teléfono, dirección)
- Validación de existencia de país, departamento y municipio
- Manejo de errores desde Stored Procedure y capa de servicio

---

## 📂 Estructura del proyecto

```
UserRegistration
 ├── UserRegistration.Api
 │    ├── Controllers
 │    ├── DTOs
 │    ├── Services
 │    ├── Repositories
 │    ├── Interfaces
 │    ├── Data
 │    └── Program.cs
 ├── database
 │    ├── tables.sql
 │    ├── stored_procedures.sql
 │    └── seed.sql
 └── README.md
```

---

## 📄 Notas finales

- La creación de la base de datos y ejecución de scripts SQL se realiza **manualmente**, como parte del control explícito del esquema.
- No se utilizan ORMs ni migraciones para priorizar el uso directo de SQL y Stored Procedures.
- El proyecto está preparado para ser extendido con nuevos endpoints y validaciones.

---

## 👤 Autor

Prueba técnica desarrollada por **Angel Rodriguez**.
