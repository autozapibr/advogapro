@echo off
REM Script para fazer build e upload do AdvogaPro para a VPS
REM Altere os valores abaixo conforme necessário

SET VPS_IP=31.97.166.18
SET VPS_USER=root
SET VPS_PASS=4ut0Z@pVPS123
SET REMOTE_DIR=/var/www/advogapro

echo ===================================================
echo          AdvogaPro - Deploy Rápido
echo ===================================================

echo.
echo Fazendo build da aplicação...
call npm run build
IF %ERRORLEVEL% NEQ 0 (
    echo Erro durante o build!
    exit /b %ERRORLEVEL%
)

echo.
echo Verificando se o diretório remoto existe...
echo Y | plink -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "mkdir -p %REMOTE_DIR%"

echo.
echo Fazendo upload dos arquivos...
echo Y | pscp -pw %VPS_PASS% -r dist\* %VPS_USER%@%VPS_IP%:%REMOTE_DIR%/dist/

echo.
echo Reiniciando a aplicação...
echo Y | plink -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "cd %REMOTE_DIR% && pm2 restart advogapro || pm2 start npm --name advogapro -- run preview"

echo.
echo ===================================================
echo  Deploy concluído! Acesse: https://adv.autozapi.com
echo ===================================================

pause
