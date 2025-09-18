# Pokémon Akinator - 3ª Geração Completa

Um jogo web que tenta adivinhar qual Pokémon da 3ª geração você está pensando através de perguntas estratégicas.

## Características

- **135 Pokémon** da região de Hoenn (Pokédex #252-386)
- **23 perguntas estratégicas** sobre tipos, evolução e características especiais
- **Algoritmo inteligente** que escolhe a melhor pergunta para dividir as possibilidades
- **Interface responsiva** em português brasileiro com visual dos jogos clássicos
- **Sprites e ícones** contextuais para cada Pokémon e pergunta
- **Servidor local** rodando em http://localhost:8001

## Arquitetura AWS Gaming v3.0

### 🏗️ Arquitetura Serverless Gaming (Recomendada)

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   CloudFront    │    │   API Gateway   │    │   Lambda        │
│   + S3          │◄──►│   + Cognito     │◄──►│   Functions     │
├─────────────────┤    ├─────────────────┤    ├─────────────────┤
│ • Static Assets │    │ • REST APIs     │    │ • Game Logic    │
│ • Sprites Cache │    │ • Auth JWT      │    │ • Session Mgmt  │
│ • Global CDN    │    │ • Rate Limiting │    │ • Question AI   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                                        │
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   DynamoDB      │    │   DAX Cache     │    │   CloudWatch    │
│   + Streams     │◄──►│   + ElastiCache │◄──►│   + X-Ray       │
├─────────────────┤    ├─────────────────┤    ├─────────────────┤
│ • Pokemon Data  │    │ • Session Cache │    │ • Monitoring    │
│ • Game Sessions │    │ • Query Cache   │    │ • Performance   │
│ • Player Stats  │    │ • Sub-ms Access │    │ • Error Tracking│
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### 📊 Schema DynamoDB Gaming

**Tabela Principal: `pokemon-akinator`**
```json
{
  "TableName": "pokemon-akinator",
  "KeySchema": [
    {"AttributeName": "PK", "KeyType": "HASH"},
    {"AttributeName": "SK", "KeyType": "RANGE"}
  ]
}
```

**Padrões de Acesso:**
```
# Pokémon Data
PK: POKEMON#252    SK: METADATA
PK: POKEMON#252    SK: QUESTION#1

# Game Sessions  
PK: SESSION#uuid   SK: METADATA
PK: SESSION#uuid   SK: TURN#001

# Player Stats
PK: PLAYER#id      SK: STATS
PK: PLAYER#id      SK: HISTORY#2024-01
```

### ⚡ Funções Lambda Especializadas

1. **`pokemon-game-engine`** - Lógica principal do jogo
2. **`question-selector`** - Algoritmo de seleção inteligente
3. **`session-manager`** - Gerenciamento de sessões
4. **`stats-collector`** - Coleta de métricas de jogo

## Novidades v2.0

### 🎨 Visual Game-Style
- **Estética retro** inspirada nos jogos Game Boy/Nintendo DS
- **Fonte Courier New** para visual clássico
- **Botões 3D** com efeito de pressionar
- **Gradientes animados** no background
- **Bordas coloridas** estilo Pokémon

### 🖼️ Sprites e Ícones
- **Sprites únicos** para cada Pokémon
- **Ícones contextuais** baseados no tipo da pergunta
- **Animações** de glow nos sprites
- **Visual feedback** em tempo real

## 🚀 Benefícios da Arquitetura Gaming

**Performance:**
- **Sub-millisecond** latency com DAX
- **Global CDN** para sprites
- **Auto-scaling** baseado em demanda

**Escalabilidade:**
- **Milhões de jogadores** simultâneos
- **Zero cold start** com provisioned concurrency
- **Multi-região** com Global Tables

**Operacional:**
- **Serverless** - zero manutenção
- **Monitoring** automático
- **Cost optimization** pay-per-use

## Estimativa de Custos AWS (Atualizada)

### Ambiente de Desenvolvimento (Local):
- **Custo**: $0/mês (desenvolvimento local)
- **Recursos**: PHP built-in server, MySQL local
- **Portas**: 8000, 8001 (flexível)

### Ambiente de Produção (AWS) - Tradicional:
```
┌─────────────────────┬──────────────┬──────────────┐
│ Serviço             │ Configuração │ Custo/Mês    │
├─────────────────────┼──────────────┼──────────────┤
│ EC2 t3.micro        │ 1 instância  │ $8.50        │
│ RDS MySQL t3.micro  │ 20GB storage │ $15.00       │
│ CloudFront          │ 1GB transfer │ $1.00        │
│ S3 (assets/sprites) │ 1GB storage  │ $0.25        │
│ Route 53            │ 1 hosted zone│ $0.50        │
│ Application Load    │ Basic        │ $16.20       │
│ Balancer            │              │              │
├─────────────────────┼──────────────┼──────────────┤
│ TOTAL ESTIMADO      │              │ $41.45/mês   │
└─────────────────────┴──────────────┴──────────────┘
```

### Ambiente Serverless Gaming (Recomendado):
```
┌─────────────────────┬──────────────┬──────────────┐
│ Serviço             │ Configuração │ Custo/Mês    │
├─────────────────────┼──────────────┼──────────────┤
│ Lambda              │ 1M requests  │ $0.20        │
│ API Gateway         │ 1M requests  │ $3.50        │
│ DynamoDB            │ 25GB + RCU   │ $8.00        │
│ DAX Cache           │ t3.small     │ $45.00       │
│ S3 + CloudFront     │ Sprites/CDN  │ $2.50        │
│ Cognito             │ 50K MAU      │ $0.00        │
│ CloudWatch          │ Logs/Metrics │ $5.00        │
├─────────────────────┼──────────────┼──────────────┤
│ TOTAL GAMING        │              │ $64.20/mês   │
└─────────────────────┴──────────────┴──────────────┘
```

### Ambiente Premium Gaming:
```
┌─────────────────────┬──────────────┬──────────────┐
│ Serviço             │ Configuração │ Custo/Mês    │
├─────────────────────┼──────────────┼──────────────┤
│ Lambda Provisioned  │ 10 concurrent│ $8.40        │
│ API Gateway         │ 5M requests  │ $17.50       │
│ DynamoDB On-Demand  │ 100GB + WCU  │ $25.00       │
│ DAX Multi-AZ        │ r4.large     │ $175.00      │
│ CloudFront Premium  │ 50GB transfer│ $42.50       │
│ Global Tables       │ 3 regions    │ $15.00       │
│ X-Ray + Monitoring  │ Advanced     │ $12.00       │
├─────────────────────┼──────────────┼──────────────┤
│ TOTAL PREMIUM       │              │ $295.40/mês  │
└─────────────────────┴──────────────┴──────────────┘
```

*Estimativas baseadas na região us-east-1 com tráfego moderado*

## 🎯 Implementação por Fases

**Fase 1: Core Gaming**
- Migrar lógica PHP → Lambda
- Implementar DynamoDB schema
- Deploy básico com API Gateway

**Fase 2: Performance**
- Adicionar DAX cache
- Implementar CloudFront
- Otimizar queries DynamoDB

**Fase 3: Analytics**
- DynamoDB Streams → Analytics
- CloudWatch dashboards
- Player behavior tracking

## Schema do Banco

### DynamoDB Single Table Design:
- **pokemon-akinator**: Tabela principal com padrão PK/SK
- **GSI1**: Índice para queries por tipo/característica
- **TTL**: Auto-cleanup de sessões expiradas

## Pokémon Incluídos

### Iniciais e Evoluções:
- Treecko → Grovyle → Sceptile
- Torchic → Combusken → Blaziken  
- Mudkip → Marshtomp → Swampert

### Lendários:
- Regirock, Regice, Registeel
- Latias, Latios
- Kyogre, Groudon, Rayquaza
- Jirachi, Deoxys

### Todos os outros 120 Pokémon da região de Hoenn

## Configuração

1. **Banco de dados:**
```bash
mysql -u root -p < database.sql
```

2. **Servidor web:**
```bash
php -S localhost:8000
```

3. **Acesso:**
```
http://localhost:8000
```

## Como Funciona

1. **Início**: Sistema carrega todos os 135 Pokémon como possibilidades
2. **Perguntas**: Algoritmo escolhe a pergunta que melhor divide as possibilidades
3. **Filtragem**: Cada resposta elimina Pokémon que não correspondem
4. **Palpite**: Quando restam ≤3 possibilidades, faz um palpite
5. **Otimização**: Usa índices de banco para consultas rápidas

## Tecnologias

### Desenvolvimento Local:
- **Frontend**: HTML5, CSS3, JavaScript ES6+
- **Backend**: PHP 7+ com PDO
- **Banco**: MySQL 5.7+ com índices otimizados

### Produção AWS:
- **Frontend**: S3 + CloudFront
- **Backend**: Lambda + API Gateway
- **Banco**: DynamoDB + DAX
- **Auth**: Cognito JWT
- **Monitoring**: CloudWatch + X-Ray

## Estrutura de Arquivos

```
├── index.html          # Interface principal
├── style.css          # Estilos e animações  
├── script.js          # Lógica do jogo
├── api.php            # API backend
├── config.php         # Configuração do banco
├── database.sql       # Schema completo
└── README.md          # Esta documentação
```
