@echo off
setlocal
set ROOT=%~dp0
cd /d "%ROOT%java"
mvn -B spring-boot:run
