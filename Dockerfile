# Use the .NET 9.0 SDK image for building
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy csproj file and restore dependencies
COPY ["drilling_ai_app/drilling_ai_app.csproj", "drilling_ai_app/"]
RUN dotnet restore "drilling_ai_app/drilling_ai_app.csproj"

# Copy the rest of the source code and build
COPY . .
WORKDIR "/src/drilling_ai_app"
RUN dotnet build "drilling_ai_app.csproj" -c Release -o /app/build

# Publish the application
FROM build AS publish
RUN dotnet publish "drilling_ai_app.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Use the ASP.NET runtime image for running
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app

# Copy the published application from the publish stage
COPY --from=publish /app/publish .

# Expose the port the app runs on
EXPOSE 7148

# Set environment variables
ENV ASPNETCORE_URLS=http://+:7148
ENV ASPNETCORE_ENVIRONMENT=Production
# Unset default HTTP_PORTS to avoid conflicts
ENV HTTP_PORTS=
ENV HTTPS_PORTS=

# Run the application
ENTRYPOINT ["dotnet", "drilling_ai_app.dll"]

