@echo off
setlocal
chcp 65001 >nul
title Instalar inicializacao do Controle de Notas Fiscais
set "PASTA_PROGRAMA=%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$root = $env:PASTA_PROGRAMA;" ^
  "$python = Join-Path $root '.venv\Scripts\pythonw.exe';" ^
  "$script = Join-Path $root 'executar_automatico.py';" ^
  "$config = Join-Path $root 'configuracao.json';" ^
  "if (-not (Test-Path $python)) { throw 'Execute EXECUTAR_NO_WINDOWS.bat e conclua a instalacao antes.' }" ^
  "if (-not (Test-Path $script)) { throw 'O arquivo executar_automatico.py nao foi encontrado.' }" ^
  "if (-not (Test-Path $config)) { throw 'Execute EXECUTAR_NO_WINDOWS.bat e conclua a configuracao inicial antes.' }" ^
  "$user = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name;" ^
  "$action = New-ScheduledTaskAction -Execute $python -Argument ('""{0}""' -f $script) -WorkingDirectory $root;" ^
  "$trigger = New-ScheduledTaskTrigger -AtLogOn -User $user;" ^
  "$principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited;" ^
  "$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Hours 2);" ^
  "Register-ScheduledTask -TaskName 'Controle de Notas Fiscais' -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Force | Out-Null;" ^
  "Write-Host 'Inicializacao automatica configurada para este usuario.'"

if errorlevel 1 (
    echo.
    echo Nao foi possivel configurar a inicializacao automatica.
    pause
    exit /b 1
)

echo.
echo O programa sera executado quando esta conta entrar no Windows.
echo O log ficara em: %PASTA_PROGRAMA%logs\ultima_execucao.log
pause
