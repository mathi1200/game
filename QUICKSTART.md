# 🎮 Quick Start Guide - RPG Game

## Requisitos

- Node.js 16+
- PostgreSQL 12+
- npm ou yarn

## Instalação Rápida (5 minutos)

### 1️⃣ Preparar Banco de Dados

```bash
# Criar banco de dados
createdb rpg_game

# Windows (se tiver psql no PATH):
psql -U postgres -c "CREATE DATABASE rpg_game;"
```

### 2️⃣ Configurar Backend

```bash
cd backend

# Copiar arquivo de ambiente
cp .env.example .env
# Editar .env com suas credenciais PostgreSQL

# Instalar dependências
npm install

# Executar migrações e popular dados iniciais
npm run migrate
npm run seed

# Iniciar servidor
npm run dev
```

Servidor está rodando em: **http://localhost:3001**

### 3️⃣ Configurar Frontend

Em outro terminal:

```bash
cd frontend

# Instalar dependências
npm install

# Iniciar React
npm start
```

Frontend abrirá em: **http://localhost:3000**

## ✨ Pronto para Jogar!

1. Abra http://localhost:3000
2. **Registre** uma conta (username + senha)
3. **Escolha** classe e nome do personagem
4. **Comece** sua aventura!

## 🎯 Primeiros Passos no Jogo

- **Login** → Registre uma conta nova
- **Criar Personagem** → Escolha entre Guerreiro, Mago ou Arqueiro
- **Explore** → Vá às missões, loja ou batalhe
- **Batalhe** → Derrote inimigos na Floresta Escura
- **Ganhe** EXP e ouro para progredir

## 🔧 Troubleshooting Rápido

| Problema                                     | Solução                                           |
| -------------------------------------------- | ------------------------------------------------- |
| "Connection refused" no backend              | PostgreSQL não está rodando. Inicie o serviço.    |
| "EADDRINUSE: address already in use :::3001" | Porta 3001 ocupada. Mude em `backend/.env`        |
| "Module not found"                           | Execute `npm install` na pasta correta            |
| Banco vazio                                  | Execute `npm run seed` no backend                 |
| Token inválido                               | Limpe localStorage: F12 → Application → Clear All |

## 📂 Estrutura Importante

```
GameProject/
├── backend/         ← API REST
│   ├── src/routes/  ← Rotas da API
│   ├── prisma/      ← Schema do banco
│   └── .env         ← Variáveis de ambiente
└── frontend/        ← React UI
    ├── src/pages/   ← Telas do jogo
    └── src/services/← Chamadas à API
```

## 💡 Dicas

- **Guerreiro**: Melhor HP e defesa. Bom para iniciantes.
- **Mago**: Mais MP, melhor para quem quer usar magias.
- **Arqueiro**: Mais rápido, vence inimigos com agilidade.

- **Explorar** em Floresta Escura para batalhas
- **Loja** vende itens e equipamentos
- **Taverna** recupera HP e MP de graça

## 🚀 Próximas Extensões

Veja `DESENVOLVIMENTO.md` para:

- Adicionar novas habilidades
- Criar novos inimigos
- Implementar novas missões
- Sistema de efeitos de status
- Multiplayer

## 📞 Mais Informações

- `README.md` - Documentação completa
- `DESENVOLVIMENTO.md` - Guia técnico
- `SETUP_COMPLETO.md` - Setup detalhado
- `backend/prisma/schema.prisma` - Schema do BD

---

**Divirta-se!** 🎉

Se tiver problemas, verifique os logs no terminal ou console do navegador (F12).
