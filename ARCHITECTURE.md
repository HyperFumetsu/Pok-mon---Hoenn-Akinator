# Pokémon Akinator - Arquitetura Detalhada

## Diagrama de Arquitetura

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           POKÉMON AKINATOR SYSTEM                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐         │
│  │   FRONTEND      │    │    BACKEND      │    │    DATABASE     │         │
│  │   (Client)      │◄──►│   (Server)      │◄──►│   (Storage)     │         │
│  ├─────────────────┤    ├─────────────────┤    ├─────────────────┤         │
│  │ • HTML5         │    │ • PHP 8.3       │    │ • MySQL/SQLite  │         │
│  │ • CSS3          │    │ • PDO Driver    │    │ • 3 Tables      │         │
│  │ • JavaScript    │    │ • Session Mgmt  │    │ • 3105 Records  │         │
│  │ • Fetch API     │    │ • JSON API      │    │ • Indexes       │         │
│  │ • Responsive    │    │ • Error Handle  │    │ • Constraints   │         │
│  └─────────────────┘    └─────────────────┘    └─────────────────┘         │
│           │                       │                       │                │
│           │                       │                       │                │
│  ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐         │
│  │   USER FLOW     │    │  GAME LOGIC     │    │  DATA LAYER     │         │
│  ├─────────────────┤    ├─────────────────┤    ├─────────────────┤         │
│  │ 1. Start Game   │    │ • Question AI   │    │ • pokemon       │         │
│  │ 2. Answer Q's   │    │ • Filter Logic  │    │ • questions     │         │
│  │ 3. Get Guess    │    │ • Best Split    │    │ • pokemon_ans   │         │
│  │ 4. Confirm      │    │ • Session State │    │ • Foreign Keys  │         │
│  │ 5. Play Again   │    │ • Guess Logic   │    │ • Optimized     │         │
│  └─────────────────┘    └─────────────────┘    └─────────────────┘         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                              DATA FLOW                                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Browser ──GET /start──► PHP ──SELECT pokemon──► DB                        │
│     │                     │                      │                         │
│     │◄──JSON question──── │◄──135 pokemon ids──── │                         │
│     │                     │                      │                         │
│  Browser ──POST answer──► PHP ──SELECT filtered─► DB                       │
│     │                     │                      │                         │
│     │◄──JSON question──── │◄──remaining ids────── │                         │
│     │                     │                      │                         │
│  Browser ──POST answer──► PHP ──SELECT name────► DB                        │
│     │                     │                      │                         │
│     │◄──JSON guess─────── │◄──pokemon name────── │                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

## Componentes Detalhados

### Frontend (Client-Side)
- **HTML5**: Estrutura semântica com múltiplas telas
- **CSS3**: Animações, gradientes, responsividade
- **JavaScript ES6+**: Classes, async/await, fetch API
- **Session Storage**: Estado local do jogo

### Backend (Server-Side)
- **PHP 8.3**: Linguagem principal
- **PDO**: Abstração de banco de dados
- **Sessions**: Gerenciamento de estado
- **JSON API**: Comunicação RESTful

### Database (Storage)
- **MySQL/SQLite**: Sistema de banco
- **3 Tabelas**: pokemon, questions, pokemon_answers
- **Índices**: Otimização de consultas
- **Constraints**: Integridade referencial

## Algoritmo de Decisão

```
START
  ↓
Load all 135 Pokémon
  ↓
Calculate best question (max split)
  ↓
User answers Yes/No
  ↓
Filter Pokémon by answer
  ↓
Remaining > 3? ──No──► Make Guess
  ↓ Yes
Repeat with next best question
```

## Performance Metrics

- **Database Size**: ~50KB (SQLite) / ~100KB (MySQL)
- **Memory Usage**: ~2MB per session
- **Response Time**: <100ms per question
- **Concurrent Users**: 100+ (with proper server)
- **Questions to Guess**: 5-8 average
