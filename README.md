# Pokémon Akinator - 3ª Geração Completa

Um jogo web que tenta adivinhar qual Pokémon da 3ª geração você está pensando através de perguntas estratégicas.

## Características

- **135 Pokémon** da região de Hoenn (Pokédex #252-386)
- **23 perguntas estratégicas** sobre tipos, evolução e características especiais
- **Algoritmo inteligente** que escolhe a melhor pergunta para dividir as possibilidades
- **Interface responsiva** em português brasileiro com visual dos jogos clássicos
- **Sprites e ícones** contextuais para cada Pokémon e pergunta
- **Servidor local** rodando em http://localhost:8001

## Arquitetura Atualizada v2.0

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │   Backend       │    │   Database      │    │   MCP Server    │
│   (HTML/CSS/JS) │◄──►│   (PHP)         │◄──►│   (MySQL)       │◄──►│   (Optional)    │
├─────────────────┤    ├─────────────────┤    ├─────────────────┤    ├─────────────────┤
│ • Interface     │    │ • API REST      │    │ • 135 Pokémon   │    │ • Extensions    │
│ • Visual Retro  │    │ • Filtros       │    │ • 23 Perguntas  │    │ • Analytics     │
│ • Sprites       │    │ • Algoritmo     │    │ • 3105 Respostas│    │ • Monitoring    │
│ • Animações     │    │ • Sessões       │    │ • Índices       │    │ • AI Features   │
│ • Ícones        │    │ • Cache         │    │ • Otimizações   │    │ • Integrations  │
│ • Responsivo    │    │ • Multi-porta   │    │ • Performance   │    │ • Game Stats    │
└─────────────────┘    └─────────────────┘    └─────────────────┘    └─────────────────┘
```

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

## MCP (Model Context Protocol) Integration

### Servidores MCP Suportados:
- **pokemon-stats**: Estatísticas avançadas e análise de jogabilidade
- **game-analytics**: Métricas de performance e uso
- **ai-assistant**: Melhorias de IA para algoritmo de perguntas
- **database-optimizer**: Otimização automática de consultas
- **visual-enhancer**: Sprites e assets dinâmicos

### Configuração MCP:
```json
{
  "mcpServers": {
    "pokemon-stats": {
      "command": "node",
      "args": ["pokemon-stats-server.js"],
      "env": {"DATABASE_URL": "mysql://localhost:3306/pokemon_akinator"}
    },
    "visual-enhancer": {
      "command": "python",
      "args": ["visual_server.py"],
      "env": {"ASSETS_PATH": "./assets/sprites/"}
    }
  }
}
```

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

### Ambiente Serverless (Recomendado):
```
┌─────────────────────┬──────────────┬──────────────┐
│ Serviço             │ Configuração │ Custo/Mês    │
├─────────────────────┼──────────────┼──────────────┤
│ Lambda              │ 1M requests  │ $0.20        │
│ API Gateway         │ 1M requests  │ $3.50        │
│ RDS Serverless      │ Aurora MySQL │ $12.00       │
│ S3 + CloudFront     │ Static+Assets│ $2.50        │
│ DynamoDB (cache)    │ 25GB free    │ $0.00        │
├─────────────────────┼──────────────┼──────────────┤
│ TOTAL ESTIMADO      │              │ $18.20/mês   │
└─────────────────────┴──────────────┴──────────────┘
```

### Ambiente Gaming (Premium):
```
┌─────────────────────┬──────────────┬──────────────┐
│ Serviço             │ Configuração │ Custo/Mês    │
├─────────────────────┼──────────────┼──────────────┤
│ EC2 t3.small        │ 2 instâncias │ $34.00       │
│ RDS MySQL t3.small  │ 100GB SSD    │ $45.00       │
│ ElastiCache Redis   │ cache.t3.micro│ $15.00       │
│ CloudFront Premium  │ 10GB transfer│ $8.50        │
│ S3 (sprites HD)     │ 5GB storage  │ $1.25        │
│ Route 53 + WAF      │ Security     │ $5.00        │
├─────────────────────┼──────────────┼──────────────┤
│ TOTAL ESTIMADO      │              │ $108.75/mês  │
└─────────────────────┴──────────────┴──────────────┘
```

*Estimativas baseadas na região us-east-1 com tráfego moderado*

## Schema do Banco

### Tabelas:
- **pokemon**: Todos os 135 Pokémon da 3ª geração com tipos e características
- **questions**: 23 perguntas estratégicas sobre tipos e evolução  
- **pokemon_answers**: 3105 respostas (135 × 23) linkando Pokémon às perguntas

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

- **Frontend**: HTML5, CSS3, JavaScript ES6+
- **Backend**: PHP 7+ com PDO
- **Banco**: MySQL 5.7+ com índices otimizados
- **Arquitetura**: API RESTful com sessões PHP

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
