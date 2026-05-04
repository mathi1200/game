# 🏗️ Arquitetura do Projeto RPG Game

## Visão Geral da Arquitetura

```
┌─────────────────────────────────────────────────────────────────┐
│                      NAVEGADOR (Port 3000)                       │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │                    React Frontend                          │ │
│  │                                                            │ │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │ │
│  │  │    Login     │  │  Character   │  │    City      │   │ │
│  │  │ Componente   │  │  Creation    │  │  Component   │   │ │
│  │  └──────────────┘  └──────────────┘  └──────────────┘   │ │
│  │                                                            │ │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │ │
│  │  │   Battle     │  │    Shop      │  │   Missions   │   │ │
│  │  │  Component   │  │  Component   │  │  Component   │   │ │
│  │  └──────────────┘  └──────────────┘  └──────────────┘   │ │
│  │                                                            │ │
│  │  ┌────────────────────────────────────────────────────┐  │ │
│  │  │      api.js (Axios Client)                        │  │ │
│  │  │  - authService.login/register                     │  │ │
│  │  │  - characterService.create/get                    │  │ │
│  │  │  - battleService.iniciar/executarAcao             │  │ │
│  │  │  - missionService.aceitar/entregar                │  │ │
│  │  │  - shopService.comprar/vender                     │  │ │
│  │  └────────────────────────────────────────────────────┘  │ │
│  │                                                            │ │
│  └─────────────────────┬──────────────────────────────────────┘ │
│                        │ HTTP/JSON                               │
│                        │ JWT Token em Header                     │
│                        ▼                                         │
│  ┌──────────────────────────────────────────────────────────────┐│
│  │          API Gateway / CORS Proxy                            ││
│  └──────────────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ HTTP REST
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│              Node.js + Express Server (Port 3001)                │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │              Express Middleware                           │ │
│  │  - CORS                                                   │ │
│  │  - JSON Parser                                            │ │
│  │  - JWT Authentication                                    │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐         │ │
│  │  /api/auth   │  │ /api/perso   │  │ /api/ciudad  │         │ │
│  │   (login)    │  │   (CRUD)     │  │  (travel)    │         │ │
│  └──────────────┘  └──────────────┘  └──────────────┘         │ │
│                                                                   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐         │ │
│  │ /api/batalha │  │  /api/missão │  │  /api/loja   │         │ │
│  │ (combate)    │  │ (progresso)  │  │ (compra)     │         │ │
│  └──────────────┘  └──────────────┘  └──────────────┘         │ │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │         Business Logic & Controllers                       │ │
│  │  - authController.register/login                          │ │
│  │  - characterController.create/getStatus                   │ │
│  │  - battleController (calcularDano, IA, turnos)            │ │
│  │  - missionController.accept/deliver                       │ │
│  │  - shopController.buy/sell                                │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │              Prisma ORM Client                             │ │
│  │  - Query builder                                          │ │
│  │  - Type safety                                            │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                   │
└─────────────────────────────────┬──────────────────────────────────┘
                                  │ SQL Queries
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────────┐
│                  PostgreSQL Database                             │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │ Tabelas Principais                                       │  │
│  │ ─────────────────────────────────────────────────────── │  │
│  │ • jogadores (users)                                      │  │
│  │ • personagens (characters)                               │  │
│  │ • classes (Guerreiro, Mago, Arqueiro)                    │  │
│  │ • habilidades (skills)                                   │  │
│  │ • cidades (cities)                                       │  │
│  │ • inimigos (enemies)                                     │  │
│  │ • itens (items)                                          │  │
│  │ • inventario (character inventory)                       │  │
│  │ • equipamentos_personagem (equipped items)               │  │
│  │ • missoes (quests)                                       │  │
│  │ • batalhas (battle log)                                  │  │
│  │ • e mais...                                              │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

## Fluxo de Dados - Exemplo: Batalha

```
┌─────────────────┐
│  Player Click   │
│  "Battle"       │
└────────┬────────┘
         │
         ▼
┌─────────────────────────────┐
│  React onClick Handler      │
│  battleService.iniciar()    │
└────────┬────────────────────┘
         │
         ▼ HTTP POST
┌──────────────────────────────────────┐
│  Backend: /api/batalha/iniciar       │
│  • Busca personagem no DB            │
│  • Busca inimigo no DB               │
│  • Cria sessão de batalha em memória │
│  • Define ordem de turnos            │
└────────┬─────────────────────────────┘
         │
         ▼ JSON Response
┌────────────────────────────────┐
│  React State Update            │
│  setBattle(response.data)      │
│  Re-render UI com estado       │
└────────┬──────────────────────┘
         │
         ▼
┌────────────────────────────────┐
│  Mostra Menu de Ações          │
│  • Lutar                       │
│  • Item                        │
│  • Defender                    │
│  • Fugir                       │
└────────┬──────────────────────┘
         │
         ▼ Player selects "Lutar"
┌────────────────────────────────────┐
│  battleService.executarAcao()      │
│  { tipo: 'habilidade', id: 1 }     │
└────────┬───────────────────────────┘
         │
         ▼ HTTP POST
┌────────────────────────────────────────┐
│  Backend: /api/batalha/:id/acao        │
│  • Valida ação do jogador              │
│  • Calcula dano com variação           │
│  • Aplica dano ao inimigo              │
│  • Verifica derrota do inimigo         │
│  • IA do inimigo escolhe ação          │
│  • Calcula dano do inimigo             │
│  • Aplica dano ao jogador              │
│  • Verifica derrota do jogador         │
│  • Retorna novo estado da batalha      │
└────────┬───────────────────────────────┘
         │
         ▼ JSON Response
┌────────────────────────────┐
│  React atualiza estado     │
│  setBattle(response.data)  │
│  Re-render com novo estado │
└────────┬──────────────────┘
         │
         ▼
   ┌─────────────────┐
   │ Vitória? → Sim  │──► Salvar em DB
   │           Não   │──► Mostrar menu novamente
   │ Derrota? → Sim  │──► Retornar à cidade
   │           Não   │──► Próximo turno
   └─────────────────┘
```

## Fluxo de Autenticação

```
┌─────────────┐
│   Login UI  │
└──────┬──────┘
       │ username, password
       ▼
┌──────────────────────────────────────┐
│  api.authService.login()             │
│  POST /api/auth/login                │
└──────┬───────────────────────────────┘
       │
       ▼
┌──────────────────────────────────────────┐
│  Backend: routes/auth.js                 │
│  • Busca usuario no DB                   │
│  • Compara senha com hash (bcryptjs)     │
│  • Se válido: gera JWT                   │
│  • Retorna token                         │
└──────┬───────────────────────────────────┘
       │
       ▼ { token: "eyJ..." }
┌──────────────────────────────────┐
│  Frontend salva token             │
│  localStorage.setItem('token')    │
│  setToken(response.data.token)    │
└──────┬───────────────────────────┘
       │
       ▼
┌────────────────────────────────────┐
│  Próximas requisições              │
│  Incluem header:                   │
│  Authorization: Bearer <token>     │
└──────┬─────────────────────────────┘
       │
       ▼
┌────────────────────────────────────┐
│  Backend middleware verifica JWT   │
│  • Decodifica token                │
│  • Verifica assinatura             │
│  • Se válido: permite requisição   │
│  • Se inválido: retorna 401        │
└────────────────────────────────────┘
```

## Modelo de Dados - Relacionamentos

```
┌──────────────┐
│   Jogadores  │
├──────────────┤
│ id (PK)      │
│ username     │
│ senha_hash   │
└────────┬─────┘
         │ 1:N
         │
         ▼
┌──────────────────────┐
│   Personagens        │
├──────────────────────┤
│ id (PK)              │
│ jogador_id (FK)      │
│ classe_id (FK)───┐   │
│ cidade_atual_id──┼──┐│
│ nome             │  ││
│ nivel, exp...    │  ││
└────────┬─────────┘  ││
         │ 1:N        ││
    ┌────┴────────────┼┼───────┐
    │                 │ │       │
    ▼                 │ │       ▼
┌──────────────┐     │ │   ┌─────────┐
│ Inventario   │     │ │   │ Cidades │
├──────────────┤     │ │   ├─────────┤
│ personagem.. │     │ │   │ id      │
│ item_id (FK)─┼─┐   │ │   │ nome    │
│ quantidade   │ │   │ │   │ desc    │
└──────────────┘ │   │ │   └─────────┘
                 │   │ │
         ┌───────┘   │ │
         │           │ │ 1:1
         ▼           │ │
    ┌──────────┐     │ │
    │  Itens   │     │ │
    ├──────────┤     └─┘
    │ id (PK)  │
    │ nome     │
    │ tipo     │
    │ preco    │
    │ bonus... │
    └──────────┘

         ┌─────────────────────────────────┐
         │                                 │
         ▼ N:1                             ▼ N:1
    ┌──────────┐                    ┌───────────┐
    │ Classes  │                    │Habilidades│
    ├──────────┤                    ├───────────┤
    │ id (PK)  │◄────────┐          │ id (PK)   │
    │ nome     │         │ N:M      │ nome      │
    │ hp_base  │    ┌────┴──────┐   │ tipo      │
    │ ataque.. │    │           │   │ custo_mp  │
    └──────────┘    ▼           │   │ multipl.. │
              ┌──────────────────┴─┐ └───────────┘
              │ClasseHabilidade   │
              ├───────────────────┤
              │classe_id (FK)     │
              │habilidade_id (FK) │
              │nivel_minimo       │
              └───────────────────┘
```

## Ciclo de Vida da Batalha

```
START
  │
  ▼
┌─────────────────────────┐
│ POST /batalha/iniciar   │
│ Cria nova batalha       │
│ Armazena em memory Map  │
└────────┬────────────────┘
         │
         ▼
    ┌─────────────────┐
    │ Defineir ordem  │
    │ Mostrar Menu    │
    └────────┬────────┘
             │
             ▼
    ┌──────────────────────────┐
    │ POST /batalha/:id/acao   │◄──┐
    │ • Processa ação player   │   │
    │ • Calcula dano           │   │ LOOP
    │ • Verifica derrota inimigo│   │
    │ • IA inimigo age         │   │
    │ • Calcula dano do inimigo│   │
    │ • Verifica derrota player│   │
    └────────┬─────────────────┘   │
             │                     │
             ▼                     │
    ┌──────────────────────┐       │
    │ Batalha Terminou?    │       │
    │ • Vitória?           │───Não─┘
    │ • Derrota?           │
    │ • Fuga?              │
    └────────┬─────────────┘
             │ Sim
             ▼
    ┌─────────────────────────┐
    │ Salvar em batalhas DB   │
    │ Atualizar personagem    │
    │ • Exp + ganho_exp       │
    │ • Ouro + ganho_ouro     │
    │ • Verificar level up    │
    │ Remove da memory Map    │
    └────────┬────────────────┘
             │
             ▼
    ┌──────────────────┐
    │ Mostrar Resultado│
    │ • Vitória        │
    │ • Derrota        │
    │ • Fuga           │
    └────────┬─────────┘
             │
             ▼
           END
```

## Stack Tecnológico

```
Frontend
├── React 18                 UI Framework
├── React Router v6          Routing
├── Axios                    HTTP Client
├── CSS3                     Styling
└── Jest/React Testing Lib   Testing

Backend
├── Node.js                  Runtime
├── Express                  Framework
├── Prisma                   ORM
├── PostgreSQL               Database
├── bcryptjs                 Password Hashing
├── jsonwebtoken             Authentication
└── CORS                     Cross-origin

Database
└── PostgreSQL 12+           Relational DB
    ├── 12 Tables
    ├── Relationships
    ├── Constraints
    └── Seed Data
```

## Fluxo Completo do Jogo

```
1. INICIO
   └─► Login/Registro
       └─► Salva JWT no localStorage

2. CRIACAO
   └─► Criar Personagem
       ├─► Escolhe classe
       ├─► Salva personagem no DB
       └─► Redireciona para Cidade

3. EXPLORACAO
   └─► Na Cidade
       ├─► Taverna (recuperar HP/MP)
       ├─► Loja (comprar/vender itens)
       ├─► Missões (aceitar/entregar)
       ├─► Status (ver atributos)
       └─► Viajar (outra cidade)

4. COMBATE
   └─► Explorar (inicia batalha)
       ├─► Menu de ações
       │   ├─► Lutar (escolhe habilidade)
       │   ├─► Item (usa consumível)
       │   ├─► Defender
       │   └─► Fugir
       ├─► Jogador age
       ├─► Inimigo age
       ├─► Verifica fim da batalha
       └─► Resultado (vitória/derrota/fuga)

5. PROGRESSAO
   └─► Ganho de EXP
       ├─► Verifica level up
       │   ├─► Aumenta stats
       │   ├─► Recupera HP/MP
       │   └─► Desbloqueia habilidades
       └─► Continua jogo
```

---

**Arquitetura escalável e bem estruturada!** 🏗️

Cada camada é independente e pode ser expandida facilmente.
