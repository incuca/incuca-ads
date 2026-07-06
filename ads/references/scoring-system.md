# Meta Ads Audit Scoring System

## Check ID Convention

- **Sequential IDs** (M01–M40): checks base
- **Hyphenated IDs** (M-AN1, …): adições posteriores (Andromeda + GEM + Lattice)
- **Prefixo de plataforma**: M = Meta

## Weighted Scoring Algorithm

```
S_total = Σ(C_pass × W_sev × W_cat) / Σ(C_total × W_sev × W_cat) × 100
```

- `C_pass` = check passou (1) ou falhou (0); WARNING = 0.5
- `W_sev` = multiplicador de severidade do check
- `W_cat` = peso da categoria
- Resultado: Health Score de 0-100

## Severity Multipliers

| Severidade | Multiplicador | Critério |
|----------|-----------|----------|
| Critical | 5.0 | Risco imediato de perda de receita/dados. Remediação urgente. |
| High | 3.0 | Forte arrasto de performance. Corrigir em 7 dias. |
| Medium | 1.5 | Oportunidade de otimização. Corrigir em 30 dias. |
| Low | 0.5 | Boa prática, impacto menor. Nice to have. |

## Scoring Por Check

| Resultado | Pontos |
|--------|--------------|
| PASS | Severidade × peso da categoria (cheio) |
| WARNING | 50% dos pontos |
| FAIL | 0 |
| N/A | Excluído do total possível |

## Pesos por Categoria (Meta Ads)

| Categoria | Peso | Racional |
|----------|--------|-----------|
| Pixel / CAPI Health | 30% | 87% dos anunciantes têm EMQ ruim; sinal fundacional (10 checks) |
| Creative (Diversidade & Fadiga) | 30% | O Andromeda faz do criativo a alavanca #1 de segmentação (12 checks) |
| Estrutura de Conta | 20% | Fase de aprendizado, Advantage+ Sales, consolidação (18 checks) |
| Audiência & Segmentação | 20% | Overlap, exclusões, Advantage+ Audience (6 checks) |
| Andromeda & Mudanças de Plataforma | N/A | Checks recentes pontuados dentro das categorias acima (4 checks) |

Total: **50 checks** de Meta Ads (M01-M40 + 10 checks recentes). Os pesos somam
100%, gerando um Health Score direto de 0-100 para a conta.

## Grading Thresholds

| Nota | Score | Rótulo | Ação necessária |
|-------|-------|-------|-----------------|
| A | 90-100 | Excelente | Só otimizações menores |
| B | 75-89 | Bom | Algumas oportunidades de melhoria |
| C | 60-74 | Precisa melhorar | Problemas relevantes a tratar |
| D | 40-59 | Ruim | Problemas significativos presentes |
| F | <40 | Crítico | Intervenção urgente |

As bandas são mais largas que um scoring acadêmico porque a saúde de conta de
anúncio costuma se distribuir mais embaixo; um score de 75+ representa contas
genuinamente bem geridas.

## Quick Wins Logic

```
IF severity == "Critical" OR severity == "High"
AND estimated_remediation_time < 15 minutos
THEN marcar como "Quick Win"
PRIORIDADE: Quick Wins ordenados por (severidade × impacto_estimado) DESC
```

Exemplos de Quick Win no Meta:
- Ativar/consertar CAPI para recuperar EMQ (Critical, ~10 min)
- Consolidar ad sets fora da fase de aprendizado (High, ~10 min)
- Adicionar exclusões de audiência para reduzir overlap (High, ~5 min)
- Ativar Advantage+ Placements (Medium, ~2 min)
- Sinalizar biblioteca de criativos com <10 conceitos distintos (High)

## Weighting Rationale

Os pesos são calibrados para contas de mídia paga onde a **infraestrutura de
tracking de conversão é o fator de maior impacto** (30% em Pixel/CAPI). Isso
difere de scorings genéricos porque:
- Tracking quebrado invalida toda decisão de otimização a jusante
- Qualidade de criativo e segmentação seguem o tracking em prioridade
- Configurações e compliance importam, mas têm impacto direto menor na receita
- Os pesos somam 100%, permitindo comparação consistente entre contas
