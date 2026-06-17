# 🧠 SyndicateNexus

> **Le premier Operating System à Agents IA pour équipes tech.**
>
> 🎯 **[Suivre le projet en direct](https://syndicate-nexus-tracker.vercel.app)**
> Demande ce que tu veux en langage naturel. Une crew d'agents spécialisés pense, code, documente, surveille et déploie — en autonomie, sous ta supervision.

---

## 🚀 Vision en une phrase

**SyndicateNexus** est une plateforme de microservices polyglottes (Java, Python, JavaScript, Rust) qui orchestre une fédération d'agents IA pour automatiser le développement, l'opérationnel et le support technique.

---

## ✨ Pourquoi ce projet est "wow"

| Piqure de curiosité | Démonstration technique |
|---|---|
| 🤖 **Multi-agents IA autonomes** qui collaborent comme une vraie équipe | Architecture microservices polyglotte + Docker + orchestration |
| 🗣️ **Langage naturel → livrable déployé** | LLM orchestré par LangGraph, mémoire vectorielle, RAG |
| 🔥 **Quatre langages, un seul cerveau** | Java · Python · JavaScript · Rust communiquent via API/events |
| 🛡️ **Auto-réparation et observabilité** | Rust monitor, circuit breakers, retries, métriques temps réel |
| 📱 **Dashboard temps réel** | Next.js + WebSocket pour voir les agents travailler |
| 🚀 **Déployé en production** | CI/CD GitHub Actions, GHCR, GitHub Pages / Vercel, open-source ready |

---

## 🏗️ Architecture

```mermaid
graph TB
    User[Utilisateur / Dashboard Next.js]
    Orchestrator[nexus-orchestrator<br/>Node.js / API Gateway / WebSocket]
    Mind[nexus-mind<br/>Python / LangGraph / LLM / Mémoire]
    Scribe[nexus-scribe<br/>Python / Docs & Specs]
    Forge[nexus-forge<br/>Java Spring Boot / Code & Review]
    Sentinel[nexus-sentinel<br/>Rust / Monitoring & Alertes]
    DB[(PostgreSQL)]
    Redis[(Redis)]
    Queue[(RabbitMQ / NATS)]
    Vector[(Qdrant / Chroma)]

    User -->|HTTP / WS| Orchestrator
    Orchestrator -->|REST / Events| Mind
    Orchestrator -->|Tasks| Queue
    Mind -->|Décision| Orchestrator
    Queue --> Scribe
    Queue --> Forge
    Queue --> Sentinel
    Scribe --> DB
    Forge --> DB
    Sentinel --> DB
    Mind --> Vector
    Orchestrator --> Redis
```

---

## 🧩 Les Agents

| Agent | Langage | Rôle | Super-pouvoir |
|---|---|---|---|
| **nexus-orchestrator** | Node.js | Cerveau répartiteur | Route les intentions, gère les websockets, l'état des missions |
| **nexus-mind** | Python | Cortex LLM | Planifie, raisonne, orchestre les agents via LangGraph |
| **nexus-scribe** | Python | Documentation | Génère specs, README, ADR, documentations techniques |
| **nexus-forge** | Java/Spring Boot | Code | Génère, révise et refactorise du code propre |
| **nexus-sentinel** | Rust | Surveillance | Collecte métriques, détecte anomalies, alertes intelligentes |
| **nexus-front** | Next.js/TS | Interface | Chat, dashboard agents, logs temps réel |

---

## 🛠️ Stack technique

- **Langages** : Java 21 · Python 3.12 · JavaScript/TypeScript · Rust
- **Frameworks** : Spring Boot · FastAPI · Node.js/Fastify · Next.js 14 · Tokio/Axum
- **IA** : LangChain / LangGraph · OpenAI/Anthropic API · Ollama local · Sentence Transformers
- **Données** : PostgreSQL · Redis · Qdrant · Firebase Auth (défaut système)
- **Message Queue** : NATS ou RabbitMQ
- **DevOps** : Docker · Docker Compose · GitHub Actions · Prometheus · Grafana
- **Déploiement** : GitHub Container Registry (images) · GitHub Pages / Vercel (front) · Cloud serverless ou VPS si besoin (optionnel, réservé à Hermes)

---

## 📦 Démarrage rapide

```bash
# 1. Cloner le repo
git clone <repo-url>
cd syndicate-nexus

# 2. Copier les variables d'environnement
cp .env.example .env
# Éditer .env avec les credentials (jamais commités)

# 3. Lancer toute la stack
docker compose up --build

# 4. Ouvrir le dashboard
open http://localhost:3000
```

---

## 🧪 Tests

TDD obligatoire. Chaque service possède sa suite de tests.

```bash
# Lancer tous les tests
docker compose -f docker-compose.test.yml up

# Ou service par service
make test-orchestrator
make test-scribe
make test-forge
make test-sentinel
make test-mind
```

---

## 📋 Roadmap

Voir [`docs/ops/roadmap.md`](docs/ops/roadmap.md) pour le Kanban détaillé des 3 semaines.

---

## 💰 Potentiel de monétisation

1. **SaaS freemium** : abonnement par équipe pour déployer des crews d'agents privés.
2. **Marketplace d'agents** : vendre des agents spécialisés (cybersécurité, data, support client).
3. **API Enterprise** : API d'orchestration d'agents pour les ESN et grands comptes.
4. **Open Source Core** : core open source, fonctionnalités premium payantes.

---

## 🤝 Contribuer

Ce projet est pensé pour devenir open source. Les contributions sont les bienvenues après la phase initiale de 3 semaines.

---

## 📜 Licence

MIT — voir [`LICENSE`](LICENSE).

---

> *"Une équipe tech ne devrait pas être limitée par le temps humain. SyndicateNexus donne un copilote IA à chaque discipline."*
