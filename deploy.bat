@echo off
setlocal enabledelayedexpansion

echo ================================
echo TrustOS Docker Build and Push to ECR
echo ================================

REM Set variables - UPDATE THESE WITH YOUR ECR DETAILS
set AWS_REGION=eu-west-1
set ECR_REPOSITORY_URI=
set IMAGE_NAME=growthgorilla-app
set IMAGE_TAG=latest

echo.
echo Step 1: Building Docker image...
docker build -t %IMAGE_NAME%:%IMAGE_TAG% .
if %errorlevel% neq 0 (
    echo ERROR: Docker build failed!
    exit /b 1
)
echo SUCCESS: Docker image built successfully

echo.
echo Step 2: Starting container for health check...
docker run -d -p 8000:8000 --name trustos-test %IMAGE_NAME%:%IMAGE_TAG%
if %errorlevel% neq 0 (
    echo ERROR: Failed to start container!
    exit /b 1
)

echo Waiting 10 seconds for container to start...
timeout /t 10 /nobreak > nul

echo.
echo Step 3: Testing health endpoint...
powershell -Command "try { $response = Invoke-RestMethod -Uri 'http://localhost:8000/health' -TimeoutSec 5; Write-Host 'Health check response:' $response.message; if ($response.status -eq 'healthy') { exit 0 } else { exit 1 } } catch { Write-Host 'Health check failed:' $_.Exception.Message; exit 1 }"
set health_check_result=%errorlevel%

echo.
echo Step 4: Cleaning up test container...
docker stop trustos-test > nul 2>&1
docker rm trustos-test > nul 2>&1

if %health_check_result% neq 0 (
    echo ERROR: Health check failed! Not pushing to ECR.
    exit /b 1
)
echo SUCCESS: Health check passed!

echo.
echo Step 5: Logging into AWS ECR...
aws ecr get-login-password --region %AWS_REGION% | docker login --username AWS --password-stdin %ECR_REPOSITORY_URI%
if %errorlevel% neq 0 (
    echo ERROR: AWS ECR login failed! Make sure AWS CLI is configured.
    exit /b 1
)
echo SUCCESS: Logged into ECR

echo.
echo Step 6: Tagging image for ECR...
docker tag %IMAGE_NAME%:%IMAGE_TAG% %ECR_REPOSITORY_URI%:%IMAGE_TAG%
if %errorlevel% neq 0 (
    echo ERROR: Failed to tag image!
    exit /b 1
)

echo.
echo Step 7: Pushing to ECR...
docker push %ECR_REPOSITORY_URI%:%IMAGE_TAG%
if %errorlevel% neq 0 (
    echo ERROR: Failed to push to ECR!
    exit /b 1
)

echo.
echo ================================
echo SUCCESS: Image pushed to ECR!
echo Image URI: %ECR_REPOSITORY_URI%:%IMAGE_TAG%
echo ================================
echo.

endlocal