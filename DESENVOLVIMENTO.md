# Guia de Desenvolvimento - RPG Game

## Visão Geral

Este é um jogo RPG de turno 2D baseado em browser com a seguinte arquitetura:

- **Frontend**: React (porta 3000)
- **Backend**: Node.js + Express (porta 3001)
- **Banco de Dados**: PostgreSQL

## Configuração Inicial

### 1. Configurar PostgreSQL

Você precisa ter PostgreSQL instalado e rodando. Crie um novo banco de dados:

```bash
createdb rpg_game
```

### 2. Backend Setup

```bash
cd backend
npm install
```

Configure o arquivo `.env`:

```
DATABASE_URL="postgresql://user:password@localhost:5432/rpg_game"
JWT_SECRET="sua-chave-secreta-aqui"
PORT=3001
```

Execute as migrações e seed:

```bash
npm run migrate
npm run seed
```

Inicie o servidor:

```bash
npm run dev
```

### 3. Frontend Setup

```bash
cd frontend
npm install
npm start
```

## Fluxo do Jogo

### 1. Autenticação

- Usuário registra ou faz login
- JWT é armazenado no localStorage
- Usuário é redirecionado para criação de personagem

### 2. Criação de Personagem

- Escolhe nome e classe (Guerreiro, Mago, Arqueiro)
- Personagem é criado no banco de dados
- Começa na Cidade Inicial com HP/MP cheios

### 3. Navegação da Cidade

- Jogador vê opções: Taverna, Loja, Missões, Status, Viajar
- Pode explorar cidades conectadas
- Recuperar HP/MP na taverna
- Comprar/vender itens na loja
- Aceitar/entregar missões

### 4. Batalhas

- Jogador escolhe explorar (inicia batalha com inimigo aleatório)
- Combate estilo Pokémon (turno a turno)
- Menu de 4 ações: Lutar, Item, Defender, Fugir
- Ordem determinada por velocidade
- Vitória: ganho EXP + ouro
- Derrota: volta para cidade com 1 HP, perde 50% do ouro

### 5. Sistema de Níveis

- Acumula experiência em batalhas
- Ao atingir EXP necessário, sobe de nível
- Stats aumentam automaticamente
- HP/MP são totalmente restaurados ao subir de nível

## Estrutura de Dados

### Classes

```
- Guerreiro: HP alto, defesa alta, ataque alto, velocidade baixa
- Mago: HP baixo, MP alto, ataque baixo, velocidade média
- Arqueiro: HP médio, MP médio, ataque médio, velocidade alta
```

### Habilidades

```
- Ataque Forte (físico): dano 1.5x
- Bola de Fogo (mágico): custa 20 MP, dano 2.0x
- Disparar (físico): custa 10 MP, dano 1.8x
```

### 3. Cidades

```
- Cidade Inicial ("city-start"): Início da aventura, tem loja e taverna
- Floresta Escura ("city-forest"): Área de perigo, tem inimigos (Goblin)
```

## 🆔 Sistema de Identificação (UUID)

O sistema foi migrado de IDs incrementais (inteiros) para **UUIDs (Strings)**.
- **Vantagens**: Maior segurança (IDs imprevisíveis), escalabilidade e facilidade de sincronização entre diferentes bancos de dados.
- **Implementação**: No backend, os IDs são tratados como strings puras, eliminando a necessidade de `parseInt()`.
- **Exemplos de IDs**: `"city-start"`, `"class-warrior"`, `"e1f8...-uuid-gerado"`.

## Sistema de Combate

### Cálculo de Dano

```
danoBase = ataque_atacante * multiplicador_habilidade
reducao = defesa_defensor * 0.5
variação = aleatória entre -10% e +10%
danofinal = max(1, piso((danoBase - reducao) * (1 + variação)))
```

### Ordem dos Turnos

- Se velocidade_jogador >= velocidade_inimigo: jogador age primeiro
- Senão: inimigo age primeiro

### Chance de Fuga

```
chance = velocidade_jogador / (velocidade_jogador + velocidade_inimigo)
```

### IA do Inimigo

- Escolhe aleatoriamente entre habilidades com MP suficiente
- Sempre tenta causar dano máximo

## Endpoints da API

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

### Cidade

```
GET /api/cidades/:id
GET /api/cidades/:id/conexoes
```

### Batalha

```
POST /api/batalha/iniciar
POST /api/batalha/:id/acao
GET /api/batalha/:id
```

### Missão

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

## Desenvolvimento

### Adicionar Nova Habilidade

1. Adicione à tabela `habilidades` via Prisma
2. Vincule às classes via `classe_habilidades`
3. Atualize a UI para mostrar a nova habilidade

### Adicionar Novo Inimigo

1. Crie registro na tabela `inimigos`
2. Adicione habilidades via `inimigo_habilidades`
3. Atribua a uma cidade

### Adicionar Nova Missão

1. Crie registro na tabela `missoes`
2. Defina objetivo_tipo: 'matar' | 'chegar' | 'entregar'
3. Adicione recompensas (EXP, ouro, item)

## Debugging

### Verificar Conexão com Banco

```bash
cd backend
npm run migrate:deploy
```

### Ver Logs do Servidor

```bash
# Terminal backend já mostra logs
npm run dev
```

### Ver Logs do Frontend

- DevTools do navegador (F12)
- Console abas de rede

### Limpar Cache

```bash
# Frontend
rm -rf node_modules package-lock.json
npm install

# Backend
rm -rf node_modules package-lock.json
npm install
```

## Performance

- Batalhas armazenadas em memória (Map) durante a sessão
- Em produção, considere usar Redis
- Dados do personagem cacheados no localStorage

## Segurança

- Todas as rotas sensíveis usam autMiddleware
- Senhas hasheadas com bcryptjs
- JWT para autenticação stateless
- Validação no backend (nunca confie no cliente)

## Próximos Passos

1. Implementar salvamento de batalhas em BD
2. Sistema de habilidades especiais por classe
3. Equipamentos com bônus de stats
4. Sistema de skill points ao subir de nível
5. Efeitos especiais (veneno, paralisia, etc)
6. Mais inimigos e cidades
7. Sistema de farming/drops
8. PvP (multiplayer)

## Troubleshooting

**Erro: "Token inválido ou expirado"**

- Verifique se o JWT está sendo enviado corretamente
- Como os IDs mudaram para UUID, limpe o LocalStorage do navegador para remover referências a IDs antigos (como `1` ou `2`).

**Erro: "Acesso negado"**

- Verifique se o userId do token corresponde ao personagem

**Erro de conexão com BD**

- Verifique se PostgreSQL está rodando
- Confirme DATABASE_URL no .env
- Rode `npm run migrate` novamente

**Frontend não conecta na API**

- Verifique se backend está rodando em 3001
- Confirme CORS está habilitado
- Veja console do navegador para mais detalhes
