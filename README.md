# Drilling AI App

ASP.NET Core 9.0 Web API application with Docker support.

## Features

- ASP.NET Core 9.0 Web API
- Docker support with multi-stage builds
- Docker Compose configuration
- OpenAPI/Swagger documentation (in Development mode)

## Prerequisites

- .NET 9.0 SDK
- Docker Desktop (for containerization)

## Running Locally

```bash
cd drilling_ai_app
dotnet run
```

The app will be available at:
- HTTP: http://localhost:5135
- HTTPS: https://localhost:7148

## Docker

### Build and Run with Docker Compose

```powershell
docker-compose up --build
```

Or use the PowerShell script:
```powershell
.\build-compose.ps1
```

### Build and Run with Docker

```powershell
docker build -t drilling-ai-app .
docker run -p 7148:7148 drilling-ai-app
```

Or use the PowerShell scripts:
```powershell
.\build.ps1          # Build only
.\build-and-run.ps1  # Build and run
```

The app will be available at: http://localhost:7148

## Git

### Setup Git Repository

```powershell
.\git-setup.ps1
```

### Push to Repository

```powershell
.\git-push.ps1
```

Or manually:
```powershell
git add .
git commit -m "Your commit message"
git remote add origin <repository-url>
git push -u origin master
```

## Project Structure

```
drilling_ai_app/
├── drilling_ai_app/          # Main application
│   ├── Controllers/          # API Controllers
│   ├── Program.cs           # Application entry point
│   └── appsettings.json     # Configuration
├── Dockerfile               # Docker build configuration
├── docker-compose.yml       # Docker Compose configuration
└── .gitignore              # Git ignore rules
```

## Scripts

### PowerShell Scripts
- `git-setup.ps1` - Setup Git repository and configuration
- `git-push.ps1` - Commit and push to Git repository
- `build.ps1` - Build Docker image
- `build-compose.ps1` - Build using Docker Compose
- `build-and-run.ps1` - Build and run Docker container
- `check-port.ps1` - Check what's using port 7148
- `stop-containers.ps1` - Stop Docker containers
- `free-port-auto.ps1` - Automatically free port 7148
- `clean-and-build.ps1` - Clean and rebuild Docker image

### Batch Scripts
- `build.bat` - Build Docker image
- `build-compose.bat` - Build using Docker Compose
- `build-and-run.bat` - Build and run Docker container

## Port Configuration

The application runs on port 7148 in Docker. If the port is already in use:

```powershell
.\free-port-auto.ps1
```

## License

[Add your license here]


