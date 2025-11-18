@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    https://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ECHO is on.

@setlocal enabledelayedexpansion

set ERROR_CODE=0

:arg_loop
if "%~1"=="" goto arg_loop_end
if "%~1"=="-h" (
  echo Usage: %0 [-h] [-v VERSION]
  echo.
  echo -h              Show this help message
  echo -v VERSION      Use the specified maven version
  exit /b 0
)
if "%~1"=="-v" (
  set "MVNW_VERSION=%~2"
  shift
  shift
  goto arg_loop
)
shift
goto arg_loop

:arg_loop_end

if "%MVNW_VERSION%"=="" set "MVNW_VERSION=3.9.4"

set MVNW_REPOURL=https://repo.maven.apache.org/maven2
if not "%MVNW_REPOURL%"=="" (
    set DOWNLOAD_URL=%MVNW_REPOURL%/org/apache/maven/apache-maven/%MVNW_VERSION%/apache-maven-%MVNW_VERSION%-bin.zip
) else (
    set DOWNLOAD_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MVNW_VERSION%/apache-maven-%MVNW_VERSION%-bin.zip
)

set MAVEN_HOME=%~dp0.mvn\maven
set MAVEN_CMD=%MAVEN_HOME%\bin\mvn.cmd

if not exist "%MAVEN_HOME%" (
    echo Downloading Maven %MVNW_VERSION%...
    powershell -Command "& {$ProgressPreference = 'SilentlyContinue'; Invoke-WebRequest -Uri '%DOWNLOAD_URL%' -OutFile '%~dp0.mvn\apache-maven-%MVNW_VERSION%-bin.zip'}" || (
        echo Failed to download Maven
        exit /b 1
    )
    
    echo Extracting Maven...
    powershell -Command "& {Expand-Archive -Path '%~dp0.mvn\apache-maven-%MVNW_VERSION%-bin.zip' -DestinationPath '%~dp0.mvn\'}" || (
        echo Failed to extract Maven
        exit /b 1
    )
    
    ren "%~dp0.mvn\apache-maven-%MVNW_VERSION%" "maven"
    del "%~dp0.mvn\apache-maven-%MVNW_VERSION%-bin.zip"
)

"%MAVEN_CMD%" %*
set ERROR_CODE=%ERRORLEVEL%

exit /b %ERROR_CODE%
