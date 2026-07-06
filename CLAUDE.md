# Incuca Ads — Instruções do Projeto

## Visão Geral

Este repositório contém **Incuca Ads**, uma skill do Claude Code para auditoria e
otimização de **Meta Ads** (Facebook, Instagram, Threads). Segue o padrão aberto
Agent Skills e a arquitetura de 3 camadas (diretiva, orquestração, execução).
14 sub-skills e 7 agentes (3 de audit + 4 de criativo) cobrem Pixel/CAPI,
diversidade de criativos e Entity-ID clustering (Andromeda + GEM + Lattice),
estrutura de conta, Advantage+, fase de aprendizado, segmentação, tracking
server-side, atribuição, budget, PPC math, A/B test e geração de criativos por IA.

## Arquitetura

```
incuca-ads/
  CLAUDE.md                          # Instruções do projeto (este arquivo)
  ads/                               # Skill orquestradora
    SKILL.md                         # Entry point, tabela de rotas, regras core
    references/                      # Conhecimento carregado sob demanda
  scripts/                           # Scripts Python de execução
  skills/                            # 14 sub-skills
    ads-meta/SKILL.md               # Meta/Facebook Ads (Andromeda + GEM + Lattice + Entity-ID)
    ads-creative/SKILL.md           # Qualidade de criativos + Entity-ID retrieval scoring
    ads-attribution/SKILL.md        # Atribuição (janelas Meta, GA4, Consent Mode V2, MMP)
    ads-server-side-tracking/SKILL.md # sGTM, CAPI Gateway, dedup, hashing
    ads-landing/SKILL.md            # Análise de landing page
    ads-budget/SKILL.md             # Alocação de budget
    ads-plan/SKILL.md               # Planejamento estratégico por indústria
    ads-competitor/SKILL.md         # Pesquisa competitiva (Meta Ad Library)
    ads-math/SKILL.md               # Calculadora financeira de PPC
    ads-test/SKILL.md               # Design de A/B test
    ads-dna/SKILL.md                # Extração do DNA da marca
    ads-create/SKILL.md             # Conceitos de campanha e briefs de copy
    ads-generate/SKILL.md           # Geração de imagem por IA
    ads-photoshoot/SKILL.md         # Fotografia de produto em 5 estilos
  agents/                            # 7 agentes
    audit-meta.md                  # Agente de auditoria de Meta Ads
    audit-creative.md              # Agente de qualidade de criativos
    audit-tracking.md              # Agente de tracking de conversão
    creative-strategist.md         # Estrategista de conceitos de campanha
    visual-designer.md             # Orquestrador de geração de imagem
    copy-writer.md                 # Headlines, CTAs, texto primário
    format-adapter.md              # Validação de dimensões de asset
  install.sh / install.ps1          # Instaladores multiplataforma
  uninstall.sh / uninstall.ps1      # Desinstaladores multiplataforma
```

## Regras de Desenvolvimento

- SKILL.md com menos de 500 linhas / 5000 tokens
- Reference files focados; alvo abaixo de 350 linhas. Dividir quando um único
  reference passar disso e começar a misturar assuntos
- Scripts com docstrings, interface de CLI e saída em JSON
- Naming em kebab-case para todos os diretórios de skill
- Agentes invocados via Task tool com `context: fork`, nunca via Bash
- Sem credenciais hardcoded; use servidores MCP para acesso a APIs externas
- Escopo do projeto é **Meta Ads**; não reintroduzir audits de outras plataformas
