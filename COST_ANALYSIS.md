# Pokémon Akinator - Análise de Custos

## Cenários de Deployment

### 1. Desenvolvimento Local (Custo: $0)
```
• XAMPP/WAMP/LAMP Stack
• SQLite Database
• Localhost testing
• Ideal para: Desenvolvimento e testes
```

### 2. Shared Hosting (Custo: $3-10/mês)
```
• Hostinger, Hostgator, etc.
• MySQL incluído
• PHP 8+ support
• 1GB storage, 10GB bandwidth
• Ideal para: Projetos pessoais
```

### 3. VPS Básico (Custo: $5-20/mês)
```
• DigitalOcean Droplet ($6/mês)
• 1GB RAM, 25GB SSD
• Ubuntu + LAMP stack
• Ideal para: Pequenos projetos
```

### 4. AWS Deployment (Custo: $10-50/mês)

#### Opção A: EC2 + RDS
```
• EC2 t3.micro: $8.50/mês
• RDS MySQL t3.micro: $15/mês
• ELB (opcional): $18/mês
• Total: ~$23-41/mês
```

#### Opção B: Elastic Beanstalk
```
• EB Environment: $0 (só paga recursos)
• EC2 t3.micro: $8.50/mês
• RDS MySQL: $15/mês
• Total: ~$23/mês
```

#### Opção C: Serverless (Lambda + RDS)
```
• Lambda: $0.20 per 1M requests
• RDS Serverless: $0.50/ACU-hour
• API Gateway: $3.50 per 1M calls
• Total: $5-15/mês (baixo tráfego)
```

## Breakdown de Recursos

### Storage Requirements
```
Database Size:
• pokemon table: ~15KB (135 records)
• questions table: ~2KB (23 records)
• pokemon_answers: ~35KB (3,105 records)
• Indexes: ~10KB
• Total: ~62KB

Application Files:
• HTML/CSS/JS: ~15KB
• PHP files: ~10KB
• Images (optional): ~100KB
• Total: ~125KB

Total Storage: ~200KB
```

### Bandwidth Estimation
```
Per Game Session:
• Initial load: ~15KB (HTML/CSS/JS)
• API calls: ~1KB per question (avg 6 questions)
• Total per session: ~21KB

Monthly Estimates:
• 1,000 sessions: ~21MB
• 10,000 sessions: ~210MB
• 100,000 sessions: ~2.1GB
```

### Performance Requirements
```
CPU: Minimal (simple queries)
RAM: 64MB per concurrent user
Database: <1MB total
Concurrent Users: 50-100 (shared hosting)
```

## Recomendações por Uso

### Hobby/Learning ($0-5/mês)
```
✅ Local XAMPP/LAMP
✅ Free hosting (000webhost)
✅ SQLite database
```

### Small Business ($5-20/mês)
```
✅ Shared hosting with MySQL
✅ Custom domain
✅ SSL certificate
✅ Basic analytics
```

### Startup/Growth ($20-100/mês)
```
✅ VPS or AWS EC2
✅ Load balancer
✅ CDN for static files
✅ Monitoring tools
✅ Backup strategy
```

### Enterprise ($100+/mês)
```
✅ Multi-region deployment
✅ Auto-scaling
✅ Redis caching
✅ Advanced monitoring
✅ Security hardening
```

## Otimizações de Custo

### Database
```
• Use SQLite for <1000 concurrent users
• MySQL only for high concurrency
• Consider PostgreSQL for complex queries
• Redis for session storage (optional)
```

### Hosting
```
• Start with shared hosting
• Migrate to VPS when needed
• Use CDN for static assets
• Implement caching strategies
```

### Monitoring
```
• Free tier: Google Analytics
• Paid: New Relic, DataDog
• Custom: PHP error logging
• Database: Query optimization
```

## ROI Considerations

### Revenue Potential
```
• Ad revenue: $1-5 per 1000 sessions
• Premium features: $2-10/month
• Sponsorships: $50-500/month
• Educational licensing: $100-1000/month
```

### Break-even Analysis
```
Shared Hosting ($10/mês):
• Need ~2,000 sessions/month with ads
• Or 1-5 premium users
• Or basic sponsorship deal

VPS ($20/mês):
• Need ~4,000 sessions/month with ads
• Or 2-10 premium users
• Or small sponsorship deal
```

## Conclusão

**Recomendação Inicial**: Shared hosting com MySQL ($5-10/mês)
- Baixo custo inicial
- Fácil de configurar
- Escalável conforme crescimento
- ROI positivo com tráfego moderado
