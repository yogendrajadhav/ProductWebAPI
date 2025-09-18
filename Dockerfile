# Build stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

ARG BUILD_CONFIGURATION=Release
# copy project csproj file and restore it in docker directory
#COPY ./*.csproj ./
#RUN dotnet restore
COPY ["ProductWebAPI/ProductWebAPI.csproj", "ProductWebAPI/"]
RUN dotnet restore "./ProductWebAPI/ProductWebAPI.csproj"

# Copy everything into the docker directory and build
COPY . .
#RUN dotnet publish -c Release -o out
RUN dotnet publish "./ProductWebAPI/ProductWebAPI.csproj" -c $BUILD_CONFIGURATION -o out
# Build runtime final image
#FROM mcr.microsoft.com/dotnet/aspnet:6.0
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
COPY --from=build /app/out .
ENTRYPOINT ["dotnet", "ProductWebAPI.dll"]