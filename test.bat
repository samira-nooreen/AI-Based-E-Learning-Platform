@echo off
REM Test script for AI-Based E-Learning Platform

echo Testing AI-Based E-Learning Platform...

REM Test 1: Check if all directories exist
echo Test 1: Checking project structure...
if exist "client" if exist "server" if exist "ai-engine" (
  echo ✅ Project structure is correct
) else (
  echo ❌ Project structure is incorrect
  exit /b 1
)

REM Test 2: Check if essential files exist
echo Test 2: Checking essential files...
if exist "client\package.json" if exist "server\package.json" if exist "ai-engine\package.json" (
  echo ✅ Essential package.json files exist
) else (
  echo ❌ Missing package.json files
  exit /b 1
)

REM Test 3: Check if Docker files exist
echo Test 3: Checking Docker configuration...
if exist "docker-compose.yml" if exist "client\Dockerfile" if exist "server\Dockerfile" if exist "ai-engine\Dockerfile" (
  echo ✅ Docker configuration files exist
) else (
  echo ❌ Missing Docker configuration files
  exit /b 1
)

REM Test 4: Check if README exists
echo Test 4: Checking documentation...
if exist "README.md" (
  echo ✅ Documentation exists
) else (
  echo ❌ Documentation is missing
  exit /b 1
)

echo All tests passed! ✅
echo.
echo To run the application:
echo 1. Start the database: docker-compose up -d db
echo 2. Start all services: docker-compose up -d
echo 3. Access the application at http://localhost:3002