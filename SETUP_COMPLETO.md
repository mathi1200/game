# Setup Completo - RPG Game

## ✅ O que foi criado

### Estrutura de Pastas

```
GameProject/
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   │   ├── Login.js
│   │   │   ├── CharacterCreation.js
│   │   │   ├── City.js
│   │   │   ├── Battle.js
│   │   │   ├── Shop.js
│   │   │   ├── Missions.js
│   │   │   └── Character.js
│   │   ├── services/
│   │   │   └── api.js (cliente axios para API)
│   │   ├── styles/
│   │   │   ├── Login.css
│   │   │   ├── CharacterCreation.css
│   │   │   ├── City.css
│   │   │   └── Battle.css
│   │   ├── App.js
│   │   ├── App.css
│   │   ├── index.js
│   │   └── index.css
│   ├── package.json
│   └── .env.example
├── backend/
│   ├── src/
│   │   ├── routes/
│   │   │   ├── auth.js (Registro, Login)
│   │   │   ├── character.js (CRUD personagem)
│   │   │   ├── city.js (Navegação)
│   │   │   ├── battle.js (Sistema de combate)
│   │   │   ├── mission.js (Missões)
│   │   │   ├── shop.js (Loja, Inventário)
│   │   │   └── taverna.js (Descanso)
│   │   ├── middlewares/
│   │   │   └── auth.js (Verificação de JWT)
│   │   └── index.js (Servidor Express)
│   ├── prisma/
│   │   ├── schema.prisma (Schema do banco de dados)
│   │   └── seed.js (Dados iniciais)
│   ├── package.json
│   └── .env.example
├── README.md (Documentação principal)
├── DESENVOLVIMENTO.md (Guia detalhado)
└── .gitignore
```

### Banco de Dados (PostgreSQL)

- **12 Tabelas principais** criadas com Prisma
- Relacionamentos completos entre entidades
- Schema otimizado para o jogo

### Backend (Node.js + Express)

- ✅ Autenticação com JWT
- ✅ CRUD de personagens
- ✅ Sistema de combate (turno a turno)
- ✅ Navegação entre cidades
- ✅ Loja e inventário
- ✅ Missões
- ✅ Taverna (descanso)

### Frontend (React)

- ✅ Tela de Login/Registro
- ✅ Criação de personagem
- ✅ Tela de cidade
- ✅ Sistema de batalha (UI completa)
- ✅ Rotas protegidas
- ✅ Cliente API centralizado (Axios)

## 🚀 Como Começar

### 1. Instalar PostgreSQL

- Windows: https://www.postgresql.org/download/windows/
- Mac: `brew install postgresql`
- Linux: `sudo apt install postgresql`

### 2. Criar banco de dados

```bash
createdb rpg_game
```

### 3. Configurar Backend

```bash
cd backend
npm install
```

Crie `.env` em backend/:

```
DATABASE_URL="postgresql://user:password@localhost:5432/rpg_game"
JWT_SECRET="super-secret-key-123"
PORT=3001
```

Rode as migrações:

```bash
npm run migrate
npm run seed
```

Inicie o servidor:

```bash
npm run dev
```

### 4. Configurar Frontend

```bash
cd frontend
npm install
npm start
```

## 📋 Fluxo do Jogo

1. **Login/Registro** → Autenticação com JWT
2. **Criação de Personagem** → Escolha de classe e nome
3. **Cidades** → Menu para explorar, missões, loja
4. **Batalhas** → Combate estilo Pokémon
5. **Progressão** → Ganho de EXP, subida de nível

## 🔧 API Endpoints Disponíveis

### Autenticação

```
POST /api/auth/registro
POST /api/auth/login
```

### Personagem

```
POST /api/personagem
GET /api/personagem/:id
GET /api/personagem/:id/habilidades
GET /api/personagem/:id/inventario
GET /api/personagem/:id/equipamentos
POST /api/personagem/:id/viajar
POST /api/personagem/:id/equipar
```

### Batalhas

```
POST /api/batalha/iniciar
POST /api/batalha/:id/acao
GET /api/batalha/:id
```

### Missões

```
GET /api/missoes/cidade/:id
POST /api/missoes/:id/aceitar
POST /api/missoes/:id/entregar
```

### Loja

```
GET /api/loja/cidade/:id
POST /api/loja/comprar
POST /api/loja/vender
```

### Taverna

```
POST /api/taverna/descansar
```

## 📊 Dados Iniciais (Seed)

### Classes

- **Guerreiro**: HP 120, ATK 18, DEF 15
- **Mago**: HP 70, MP 60, ATK 10
- **Arqueiro**: HP 90, ATK 14, VEL 18

### Cidades

- Cidade Inicial (loja + taverna)
- Floresta Escura (inimigos: Goblin)
- Castelo Antigo (inimigos: Orc)

### Habilidades

- Ataque Forte (1.5x dano)
- Bola de Fogo (2.0x dano, custa 20 MP)
- Disparar (1.8x dano, custa 10 MP)

### Inimigos

- Goblin (Nível 1, drops 50 EXP + 20 ouro)
- Orc (Nível 2, drops 100 EXP + 50 ouro)

## 🎯 Próximas Features Sugeridas

1. Implementar UI completa para Loja
2. Implementar UI completa para Missões
3. Adicionar animações de batalha
4. Sistema de efeitos de status (veneno, paralisia)
5. Mais inimigos e bosses
6. Sistema de drops de itens raros
7. Multiplayer/PvP
8. Persistência de saves

## 📝 Comandos Úteis

### Backend

```bash
# Desenvolvimento
npm run dev

# Criar novo modelo
npx prisma migrate dev --name add_new_feature

# Ver dados do banco
npx prisma studio

# Resetar banco
npx prisma migrate reset
```

### Frontend

```bash
# Desenvolvimento
npm start

# Build para produção
npm run build

# Testes
npm test
```

## 🔐 Segurança

- ✅ Senhas hasheadas com bcryptjs
- ✅ JWT para autenticação stateless
- ✅ Validação em todas as rotas
- ✅ Middleware de autenticação
- ✅ Operações sensíveis validadas no backend

## 📞 Suporte

Consulte os documentos:

- `README.md` - Visão geral e instruções de instalação
- `DESENVOLVIMENTO.md` - Guia técnico detalhado
- `backend/prisma/schema.prisma` - Schema do banco
- `backend/.env.example` - Variáveis de ambiente

---

**Seu jogo RPG está pronto para começar!** 🎮

Próximo passo: Instalar dependências e rodar os servidores.
