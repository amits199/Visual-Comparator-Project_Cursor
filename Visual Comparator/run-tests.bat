@echo off
echo Visual Regression Testing
echo ========================

REM Check if Maven is installed
mvn -version >nul 2>&1
if errorlevel 1 (
    echo Error: Maven is not installed or not in PATH
    echo Please install Maven and try again
    pause
    exit /b 1
)

REM Check if Java is installed
java -version >nul 2>&1
if errorlevel 1 (
    echo Error: Java is not installed or not in PATH
    echo Please install Java 11 or higher and try again
    pause
    exit /b 1
)

echo.
echo Choose an option:
echo 1. Create baseline images (first time setup)
echo 2. Run visual regression tests
echo 3. Run JUnit tests
echo 4. Clean and build project
echo 5. Exit

set /p choice="Enter your choice (1-5): "

if "%choice%"=="1" (
    echo.
    echo Creating baseline images...
    mvn exec:java -Dexec.mainClass="com.visualregression.BaselineCreator"
) else if "%choice%"=="2" (
    echo.
    echo Running visual regression tests...
    mvn exec:java -Dexec.mainClass="com.visualregression.Main"
) else if "%choice%"=="3" (
    echo.
    echo Running JUnit tests...
    mvn test
) else if "%choice%"=="4" (
    echo.
    echo Cleaning and building project...
    mvn clean install
) else if "%choice%"=="5" (
    echo.
    echo Exiting...
    exit /b 0
) else (
    echo.
    echo Invalid choice. Please try again.
    goto :eof
)

echo.
echo Operation completed.
pause 