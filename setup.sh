#!/bin/bash
# Quick Setup Script for RPG Game

echo "🎮 RPG Game - Quick Setup"
echo "========================="

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if PostgreSQL is installed
echo -e "${BLUE}Verificando PostgreSQL...${NC}"
if ! command -v psql &> /dev/null; then
    echo "PostgreSQL não está instalado. Por favor, instale-o primeiro."
    exit 1
fi
echo -e "${GREEN}✓ PostgreSQL encontrado${NC}"

# Create database
echo -e "\n${BLUE}Criando banco de dados...${NC}"
createdb rpg_game 2>/dev/null || echo "Banco de dados pode já existir"
echo -e "${GREEN}✓ Banco de dados pronto${NC}"

# Setup Backend
echo -e "\n${BLUE}Configurando Backend...${NC}"
cd backend
cp .env.example .env
echo -e "\n⚠️  IMPORTANTE: Edite backend/.env com suas credenciais do PostgreSQL"
echo "   DATABASE_URL=\"postgresql://user:password@localhost:5432/rpg_game\""
echo "   JWT_SECRET=\"sua-chave-secreta\""

npm install
echo -e "${GREEN}✓ Backend instalado${NC}"

# Run migrations and seed
echo -e "\n${BLUE}Executando migrações do banco...${NC}"
npm run migrate
npm run seed
echo -e "${GREEN}✓ Banco de dados populado${NC}"

# Setup Frontend
echo -e "\n${BLUE}Configurando Frontend...${NC}"
cd ../frontend
npm install
echo -e "${GREEN}✓ Frontend instalado${NC}"

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Setup Completo!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${BLUE}Para iniciar o jogo:${NC}"
echo ""
echo "1. Terminal 1 - Backend:"
echo "   cd backend && npm run dev"
echo ""
echo "2. Terminal 2 - Frontend:"
echo "   cd frontend && npm start"
echo ""
echo "Frontend abrirá em: http://localhost:3000"
echo "Backend rodando em: http://localhost:3001"
echo ""
