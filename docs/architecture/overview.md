# 🏗️ Architecture — SyndicateNexus

## Vue d'ensemble

SyndicateNexus suit une architecture **microservices polyglotte**, **event-driven**, avec un **orchestrateur central** et une **intelligence distribuée**.

## Principes architecturaux

- **Single Responsibility** : chaque agent fait une seule chose, mais bien.
- **Stateless** : les services de traitement sont sans état, scalables horizontalement.
- **Event-Driven** : communication asynchrone via NATS/RabbitMQ pour les tâches longues.
- **Circuit Breaker** : protection contre les cascades de panne.
- **Observabilité** : logs structurés, métriques Prometheus, traces OpenTelemetry.
- **Sécurité** : pas de secrets dans le code, vault centralisé.

## Diagramme de composants

```mermaid
graph TB
    subgraph Client
        Web[Next.js Dashboard]
        CLI[CLI / curl]
    end

    subgraph Core
        ORCH[nexus-orchestrator<br/>Node.js Fastify<br/>API + WebSocket]
        MIND[nexus-mind<br/>Python FastAPI<br/>LangGraph + LLM]
    end

    subgraph Agents
        SCRIBE[nexus-scribe<br/>Python / Docs]
        FORGE[nexus-forge<br/>Java Spring Boot / Code]
        SENTINEL[nexus-sentinel<br/>Rust / Monitoring]
    end

    subgraph Data
        PG[(PostgreSQL)]
        RD[(Redis)]
        VEC[(Qdrant Vector DB)]
        S3[(MinIO / S3)]
    end

    subgraph Messaging
        MQ[NATS / RabbitMQ]
    end

    Web -->|HTTP / WS| ORCH
    CLI -->|REST| ORCH
    ORCH -->|décision| MIND
    MIND -->|plan + tasks| ORCH
    ORCH -->|publish tasks| MQ
    MQ --> SCRIBE
    MQ --> FORGE
    MQ --> SENTINEL
    SCRIBE --> PG
    SCRIBE --> S3
    FORGE --> PG
    FORGE --> S3
    SENTINEL --> RD
    MIND --> VEC
    ORCH --> RD
```

## Flux d'une mission

1. **Intention** : l'utilisateur envoie une requête via le dashboard ou l'API.
2. **Orchestration** : `nexus-orchestrator` authentifie et transmet à `nexus-mind`.
3. **Planification** : `nexus-mind` décompose la requête en tâches agentiques.
4. **Exécution** : l'orchestrateur publie les tâches dans la file d'attente.
5. **Traitement** : les agents exécutent leurs tâches et stockent résultats/métriques.
6. **Synthèse** : `nexus-mind` agrège les résultats et génère une réponse finale.
7. **Feedback** : le dashboard affiche le tout en temps réel.

## Choix technologiques

| Service | Tech | Justification |
|---|---|---|
| Orchestrator | Node.js / Fastify | Haute concurrency, temps réel WebSocket, riche écosystème |
| Mind | Python / FastAPI / LangGraph | Standard IA, orchestration d'agents, intégration LLM |
| Scribe | Python / FastAPI | Traitement NLP, génération de texte |
| Forge | Java / Spring Boot | Robustesse, type safety, écosystème entreprise |
| Sentinel | Rust / Axum | Performance extrême, monitoring, faible empreinte mémoire |
| Front | Next.js 14 / TypeScript | SSR, React, déploiement GitHub Pages / Vercel |

## Sécurité

- Authentification via Firebase Auth (défaut système).
- Autorisation RBAC simple : `viewer`, `operator`, `admin`.
- Tous les secrets sont injectés via variables d'environnement.
- Pas de secrets dans Git.

## Déploiement

- **GitHub Container Registry (GHCR)** : images Docker de tous les services
- **GitHub Pages** ou **Vercel** : frontend statique
- **Cloud serverless** (Render, Railway, Fly.io) : backend si démo publique requise
- **VPS OVH** : optionnel, uniquement si nécessaire pour Hermes

## Scalabilité future

- Kubernetes pour l'orchestration de conteneurs.
- Multi-région active-active pour les clients enterprise.
- CDN pour les assets front.
