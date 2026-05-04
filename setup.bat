@echo off
REM Quick Setup Script for RPG Game (Windows)

echo.
echo ========================================
echo RPG Game - Windows Setup
echo ========================================
echo.

REM Check if Node is installed
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo Node.js nao encontrado. Por favor, instale-o primeiro.
    exit /b 1
)
echo [OK] Node.js encontrado

REM Check if PostgreSQL is installed
where psql >nul 2>&1
if %errorlevel% neq 0 (
    echo [AVISO] PostgreSQL pode nao estar no PATH
    echo Por favor, certifique-se que PostgreSQL esta instalado e rodando
)

REM Create database
echo.
echo [INFO] Criando banco de dados...
psql -U postgres -c "CREATE DATABASE rpg_game;" 2>nul
echo [OK] Banco de dados pronto

REM Setup Backend
echo.
echo [INFO] Configurando Backend...
cd backend
if not exist .env (
    copy .env.example .env
    echo [AVISO] Arquivo .env criado. Edite-o com suas credenciais PostgreSQL!
    echo   DATABASE_URL="postgresql://user:password@localhost:5432/rpg_game"
    echo   JWT_SECRET="sua-chave-secreta"
)

call npm install
echo [OK] Backend instalado

REM Run migrations and seed
echo.
echo [INFO] Executando migrações do banco...
call npm run migrate
call npm run seed
echo [OK] Banco de dados populado

REM Setup Frontend
echo.
echo [INFO] Configurando Frontend...
cd ..\frontend
call npm install
echo [OK] Frontend instalado

echo.
echo ========================================
echo [OK] Setup Completo!
echo ========================================
echo.
echo Para iniciar o jogo:
echo.
echo 1. Terminal 1 - Backend:
echo    cd backend ^&^& npm run dev
echo.
echo 2. Terminal 2 - Frontend:
echo    cd frontend ^&^& npm start
echo.
echo Frontend abrir em: http://localhost:3000
echo Backend rodando em: http://localhost:3001
echo.
pause
