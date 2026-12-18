@echo off
setlocal

call npm ci
if errorlevel 1 exit /b 1
call npm test
if errorlevel 1 exit /b 1
call npm run build
if errorlevel 1 exit /b 1

node -e "process.stdout.write('Hello World\n')" >dist\hello-expected.txt
if errorlevel 1 exit /b 1
node dist\hello.cjs >dist\hello-actual.txt
if errorlevel 1 exit /b 1
fc /b dist\hello-expected.txt dist\hello-actual.txt
if errorlevel 1 (
  echo Artifact output did not match Hello World 1>&2
  exit /b 1
)
del dist\hello-expected.txt dist\hello-actual.txt
if errorlevel 1 exit /b 1
