@echo off
setlocal
set ROOT=%~dp0
cd /d "%ROOT%"
set JAR=%ROOT%java\swing-desktop\target\sport-court-swing-1.0.0.jar
set POM=%ROOT%java\swing-desktop\pom.xml

if not exist "%JAR%" call mvn -B -f "%POM%" package
java -jar "%JAR%"
