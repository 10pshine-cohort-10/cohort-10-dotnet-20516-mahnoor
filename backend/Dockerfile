# syntax=docker/dockerfile:1

# ---------- Build stage ----------
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Restore first (cached as long as project files don't change).
COPY Directory.Build.props .editorconfig ./
COPY src/TaskManagement.Api/TaskManagement.Api.csproj src/TaskManagement.Api/packages.lock.json src/TaskManagement.Api/
RUN dotnet restore --locked-mode src/TaskManagement.Api/TaskManagement.Api.csproj

COPY src/ src/
RUN dotnet publish src/TaskManagement.Api/TaskManagement.Api.csproj \
    --configuration Release \
    --no-restore \
    --output /app/publish \
    /p:UseAppHost=false

# ---------- Runtime stage ----------
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app

ENV ASPNETCORE_HTTP_PORTS=8080 \
    UseHttpsRedirection=false

COPY --from=build /app/publish .

# Logs folder writable by the non-root user.
USER root
RUN mkdir -p /app/logs && chown -R $APP_UID /app/logs
USER $APP_UID

EXPOSE 8080
ENTRYPOINT ["dotnet", "TaskManagement.Api.dll"]
