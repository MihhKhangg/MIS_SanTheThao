@echo off
setlocal
set ROOT=%~dp0
dotnet run --project "%ROOT%csharp\SportCourtMIS.WinForms\SportCourtMIS.WinForms.csproj" -c Release
