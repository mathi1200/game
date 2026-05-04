# RPG Game - Turn-Based Browser RPG

Um jogo RPG de turno 2D baseado em browser, construído com React, Node.js/Express e PostgreSQL.

## Stack Tecnológico

- **Frontend**: React 18
- **Backend**: Node.js + Express
- **Banco de Dados**: PostgreSQL
- **ORM**: Prisma
- **Autenticação**: JWT

## Estrutura do Projeto

```
/projeto
  /frontend         → React
    /src
      /components
      /pages
      /services     → Chamadas à API
      /styles
  /backend          → Node.js + Express
    /src
      /routes       → Rotas da API
      /controllers  → Lógica de negócio
      /models       → Queries ao banco
      /middlewares  → Autenticação JWT
    /prisma
      schema.prisma → Definição das tabelas
```

## Instalação

### Pré-requisitos

- Node.js 16+
- PostgreSQL 12+
- npm ou yarn

### Backend

1. Navegue para a pasta backend:

```bash
cd backend
```

2. Instale as dependências:

```bash
npm install
```

3. Crie um arquivo `.env` baseado em `.env.example`:

```bash
DATABASE_URL="postgresql://user:password@localhost:5432/rpg_game"
JWT_SECRET="your-secret-key"
PORT=3001
```

4. Execute as migrações do Prisma:

```bash
npm run migrate
```

5. Popule o banco com dados iniciais:

```bash
npm run seed
```

6. Inicie o servidor:

```bash
npm run dev
```

O servidor estará disponível em `http://localhost:3001`

### Frontend

1. Navegue para a pasta frontend:

```bash
cd frontend
```

2. Instale as dependências:

```bash
npm install
```

3. Inicie a aplicação:

```bash
npm start
```

A aplicação abrirá em `http://localhost:3000`

## Features

### Autenticação

- Registro e login de usuários
- JWT para proteção de rotas

### Personagem

- Criação de personagem com escolha de classe
- 3 classes disponíveis: Guerreiro, Mago, Arqueiro
- Sistema de níveis e experiência
- Inventário e equipamentos

### Mundo

- Navegação entre cidades
- Loja para compra/venda de itens
- Taverna para descansar

### Batalhas

- Sistema de combate estilo Pokémon (turno a turno)
- Menu de 4 ações: Lutar, Item, Defender, Fugir
- IA para inimigos
- Ordem dos turnos baseada em velocidade
- Ganho de experiência e ouro

### Missões

- Sistema de missões com diferentes objetivos
- Rastreamento de progresso
- Recompensas em experiência, ouro e itens

## API REST

### Autenticação

- `POST /api/auth/registro` - Criar conta
- `POST /api/auth/login` - Fazer login

### Personagem

- `POST /api/personagem` - Criar personagem
- `GET /api/personagem/:id` - Obter status completo
- `GET /api/personagem/:id/habilidades` - Listar habilidades
- `GET /api/personagem/:id/inventario` - Listar inventário
- `GET /api/personagem/:id/equipamentos` - Obter equipamentos atuais

### Mundo

- `GET /api/cidades/:id` - Info da cidade
- `GET /api/cidades/:id/conexoes` - Cidades conectadas
- `POST /api/personagem/:id/viajar` - Viajar para outra cidade

### Batalhas

- `POST /api/batalha/iniciar` - Iniciar batalha
- `POST /api/batalha/:id/acao` - Executar ação no turno
- `GET /api/batalha/:id` - Obter estado da batalha

### Missões

- `GET /api/missoes/cidade/:id` - Missões disponíveis
- `POST /api/missoes/:id/aceitar` - Aceitar missão
- `POST /api/missoes/:id/entregar` - Entregar missão

### Loja

- `GET /api/loja/cidade/:id` - Itens à venda
- `POST /api/loja/comprar` - Comprar item
- `POST /api/loja/vender` - Vender item
- `POST /api/personagem/:id/equipar` - Equipar item

### Taverna

- `POST /api/taverna/descansar` - Recuperar HP e MP

## Próximos Passos

1. ✅ Configurar banco de dados
2. ✅ Implementar autenticação com JWT
3. ✅ Criar sistema de personagens
4. ✅ Implementar sistema de batalhas
5. ⏳ Testar e balancear sistema de combate
6. ⏳ Implementar sistema completo de missões
7. ⏳ Refinar interface do frontend
8. ⏳ Adicionar som e animações
9. ⏳ Balanceamento de dificuldade

## Contribuindo

Sinta-se livre para enviar pull requests ou abrir issues.

## Licença

MIT
