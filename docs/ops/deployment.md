# 🚀 Stratégie de déploiement — SyndicateNexus

## Principe directeur

Le VPS OVH existant est **préservé** et ne sera utilisé que pour les besoins d'**Hermes** ou de n8n. Le projet SyndicateNexus sera déployé via l'écosystème **GitHub** autant que possible.

---

## Architecture de déploiement

```mermaid
graph LR
    GH[GitHub Repo]
    GA[GitHub Actions]
    GHCR[GitHub Container Registry]
    GP[GitHub Pages]
    Vercel[Vercel optionnel]
    Cloud[Cloud serverless<br/>Render / Railway / Fly.io]
    VPS[VPS OVH<br/>réservé Hermes]

    GH --> GA
    GA -->|build & push| GHCR
    GA -->|deploy static| GP
    GA -->|deploy static| Vercel
    GA -.->|optionnel| Cloud
    GA -.->|uniquement si Hermes en a besoin| VPS
```

---

## Services et leur cible

| Service | Type | Déploiement |
|---|---|---|
| `nexus-front` | Frontend Next.js | GitHub Pages ou Vercel |
| `nexus-orchestrator` | Backend Node.js | GitHub Container Registry → cloud serverless |
| `nexus-mind` | Backend Python | GitHub Container Registry → cloud serverless |
| `nexus-scribe` | Worker Python | GitHub Container Registry → cloud serverless |
| `nexus-forge` | Backend Java | GitHub Container Registry → cloud serverless |
| `nexus-sentinel` | Worker Rust | GitHub Container Registry → cloud serverless |

---

## GitHub Container Registry (GHCR)

Les images Docker sont construites et poussées automatiquement par GitHub Actions à chaque push sur `main` ou `dev`.

```
ghcr.io/<owner>/syndicate-nexus/<service>:<sha>
ghcr.io/<owner>/syndicate-nexus/<service>:latest
```

## GitHub Pages

Le front est buildé en mode statique et déployé sur GitHub Pages. L'URL de l'API backend est configurable via `NEXT_PUBLIC_API_URL`.

## Cloud serverless (optionnel)

Si une démo publique du backend est nécessaire, on utilisera un service gratuit/low-cost :
- **Render** : Docker support natif, bon pour les backends
- **Railway** : simple, pricing transparent
- **Fly.io** : performant, edge deploy

## VPS OVH

Réservé à :
- n8n (automatisations)
- Hermes Agent
- Ollama natif pour modèles locaux

SyndicateNexus ne déploiera sur le VPS **que si** Hermes en a explicitement besoin.

---

## Variables d'environnement requises

Dans `THE_VAULT.env` et/ou GitHub Secrets :

```bash
GITHUB_TOKEN          # fourni automatiquement
NEXT_PUBLIC_API_URL   # URL publique de l'API
FIREBASE_*            # auth
OPENAI_API_KEY        # ou ANTHROPIC_API_KEY
```

---

## Checklist déploiement Jour 11-12

- [ ] Créer le repo GitHub distant
- [ ] Configurer les GitHub Secrets
- [ ] Pousser `main` et `dev`
- [ ] Vérifier que GHCR reçoit les images
- [ ] Activer GitHub Pages
- [ ] Vérifier le front déployé
- [ ] (Optionnel) Déployer le backend sur Render/Railway/Fly.io
