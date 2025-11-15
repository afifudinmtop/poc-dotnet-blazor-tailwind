# Stage build
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy csproj dan restore dulu
COPY PocDotNetBlazorTailwind.csproj ./
RUN dotnet restore "PocDotNetBlazorTailwind.csproj"

# Copy semua source
COPY . ./

# Publish release
RUN dotnet publish "PocDotNetBlazorTailwind.csproj" -c Release -o /app/publish

# Stage runtime
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

COPY --from=build /app/publish .
EXPOSE 8080

ENV ASPNETCORE_URLS=http://+:8080

ENTRYPOINT ["dotnet", "PocDotNetBlazorTailwind.dll"]
