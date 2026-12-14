FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /app

COPY . .

RUN dotnet publish -c Release -o /out

FROM mcr.microsoft.com/dotnet/aspnet:8.0

WORKDIR /app

COPY --from=build /out .

EXPOSE 8080

CMD ["sh", "-c", "dotnet Baithi.dll --urls http://0.0.0.0:${PORT:-8080}"]