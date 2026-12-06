# Health API

A REST API built with Java and Spring Boot for managing patients and appointments.

## Tech
Java 25
Spring Boot
Spring Security + JWT
Spring Data JPA / Hibernate
PostgreSQL
Docker
PowerShell
JUnit 5, Mockito & MockMvc
Maven
## Features
Patient management
Appointment management
User registration and login
JWT authentication
Role-based authorization (USER / ADMIN)
BCrypt password hashing
Request validation
Exception handling
Automated tests
PostgreSQL health checks
Environment-based database configuration
Automated database backup and restore scripts
## Getting Started
1. Configure the environment variables
Copy .env.example to .env in project root.

Update the values in .env with your local database configuration.

The .env file contains local credentials and must not be committed to Git.

2. Start PostgreSQL
```bash
docker compose up -d
```
Check database health:
```bash
docker compose ps
```
PostgreSQL should report healthy once it is ready to connect.

3. Configure the application

Copy:

src/main/resources/application-example.properties

to:

src/main/resources/application.properties

Then add your local database password and JWT secret.

application.properties is ignored by Git and should not be committed.

4. Run the application

Windows:
```powershell
.\mvnw.cmd spring-boot:run
```
macOS/Linux:
```bash
./mvnw spring-boot:run
```
The API runs on:

http://localhost:8080
## Authentication

Register:

POST /auth/register

Login:

POST /auth/login

Login returns a JWT token. Use it for protected endpoints:

Authorization: Bearer <token>

USER accounts can access authenticated endpoints, while ADMIN accounts can also delete patients and appointments.

## Database Backup and Restore

The project includes PowerShell scripts for database maintenance.

### Create a backup
Run from the project root:
```powershell
.\scripts\backup.ps1
```
The script creates a timestamped PostgreSQL backup in the backups/ directory.

### Restore a backup
Run from the project root:
```powershell
.\scripts\restore.ps1
```
The restore script selects the latest available backup and restores it to the PostgreSQL database.

Backup files are stored locally and excluded from Git.

## Testing

Run all tests with:
```bash
./mvnw clean test
```
On Windows:
```powershell
.\mvnw.cmd clean test
```
**Warning:** Restoring a backup can replace existing database objects and data.

The project includes unit, controller, integration and security tests.

## Project Structure
```text
src/main/java/health_api/
├── config/
├── controller/
├── dto/
├── exception/
├── model/
├── repository/
└── service/
```
## Future Improvements
Swagger / OpenAPI
Flyway migrations
Pagination
Refresh tokens
GitHub Actions
