# 🗺️ Roadmap & Kanban — SyndicateNexus

> **Durée totale : 21 jours (3 semaines)**
> **Objectif : livrer une plateforme fonctionnelle, déployée, documentée et médiatisée.**

---

## 📅 Semaine 1 — Fondations & Squelette

### Objectif
Mettre en place l'architecture, le repo, la CI/CD, Docker, et les interfaces de base.

| Jour | Tâche | Statut | Livrable |
|---|---|---|---|
| J1 | Initialiser repo Git, règles projet, README | 🔲 Todo | Repo public/privé structuré |
| J1 | Créer architecture Mermaid + specs | 🔲 Todo | `docs/architecture/overview.md` |
| J2 | Docker Compose de base (Postgres, Redis, NATS, MinIO) | 🔲 Todo | `docker-compose.yml` fonctionnel |
| J2 | CI/CD GitHub Actions : lint, test, build, push images | 🔲 Todo | `.github/workflows/ci.yml` |
| J3 | nexus-orchestrator (Node.js/Fastify) : health, routing, WS | 🔲 Todo | Service + tests |
| J4 | nexus-front (Next.js) : layout, chat, dashboard agent | 🔲 Todo | UI connectée à l'orchestrateur |
| J5 | nexus-mind (Python/LangGraph) : planification simple | 🔲 Todo | Endpoint de décomposition de requête |
| WE | Revue Claude + Kimi, ajustements, post LinkedIn #1 | 🔲 Todo | Post "pourquoi ce projet" |

---

## 📅 Semaine 2 — Agents & Intelligence

### Objectif
Implémenter les agents spécialisés et les scénarios de collaboration.

| Jour | Tâche | Statut | Livrable |
|---|---|---|---|
| J6 | nexus-scribe (Python) : génération de documentation | 🔲 Todo | Agent docs + tests |
| J7 | nexus-forge (Java/Spring Boot) : génération/revue de code | 🔲 Todo | Agent code + tests |
| J8 | nexus-sentinel (Rust) : monitoring & métriques | 🔲 Todo | Agent monitoring + tests |
| J9 | Intégration crew : orchestration multi-agents via queue | 🔲 Todo | Scénario end-to-end #1 |
| J10 | Mémoire vectorielle (Qdrant) + RAG pour le support | 🔲 Todo | Base de connaissances IA |
| WE | Revue inter-IA, polissage, post LinkedIn #2 + #3 | 🔲 Todo | Posts "architecture" et "premier agent" |

---

## 📅 Semaine 3 — Déploiement, Démonstration & Médias

### Objectif
Déployer en production, créer la démo, publier, préparer l'open source.

| Jour | Tâche | Statut | Livrable |
|---|---|---|---|
| J11 | Build & push images Docker sur GitHub Container Registry | 🔲 Todo | Images GHCR publiées |
| J12 | Déploiement front sur GitHub Pages / Vercel | 🔲 Todo | Front en production |
| J12b | Déploiement backend sur cloud serverless (Render/Railway/Fly.io) — optionnel | 🔲 Todo | Back démo publique si besoin |
| J13 | Observabilité : Prometheus + Grafana | 🔲 Todo | Dashboard de monitoring |
| J14 | Scénarios de démo : 3 use cases filmés | 🔲 Todo | Vidéos/GIFs de démo |
| J15 | Tests de charge, résilience, circuit breakers | 🔲 Todo | Rapport de stabilité |
| J16 | Documentation finale : CONTRIBUTING, LICENSE, ADR | 🔲 Todo | Repo open-source ready |
| J17 | Landing page et branding | 🔲 Todo | Page publique du projet |
| J18 | Posts LinkedIn #4, #5, #6 | 🔲 Todo | Engagement sur l'avancée |
| J19 | Article technique détaillé | 🔲 Todo | Article Medium/Dev.to/LinkedIn |
| J20 | Dernières corrections et optimisations | 🔲 Todo | Version stable |
| J21 | **Lancement officiel** 🚀 | 🔲 Todo | Post LinkedIn #7 + annonce open source |

---

## ✅ Backlog général

### 🔴 Prioritaire
- [ ] Finaliser le nommage et le branding
- [ ] Choisir le provider LLM (OpenAI / Anthropic / Ollama local)
- [ ] Configurer le vault des secrets
- [ ] Créer les comptes/services nécessaires (GitHub, Docker Hub/GHCR, Vercel, VPS)

### 🟡 En cours
- [ ] Architecture technique validée
- [ ] Stack technologique confirmée

### 🟢 Terminé
- [x] Idée de projet innovante
- [x] Structure de dossiers initiale
- [x] Documentation de vision

---

## 📊 Métriques de suivi quotidien

| Métrique | Cible |
|---|---|
| Commits par jour | ≥ 3 commits conventionnels |
| Tests passants | 100% des tests existants |
| Services up | 6/6 containers healthy |
| Couverture de tests | ≥ 70% |
| Posts LinkedIn | 1 par jour les jours clés |

---

## 🔄 Rituel quotidien

Chaque jour, mettre à jour :
1. Ce Kanban (statut des tâches)
2. `DAILY_LOGS` dans Obsidian
3. `Shared_Context` si décision architecturale majeure
4. Posts LinkedIn selon le calendrier
