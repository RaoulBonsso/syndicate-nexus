# 📣 Post LinkedIn #2 — Architecture

---

**Comment orchestrer 4 langages, 6 microservices et une IA sans perdre la tête ?** 🧩

Sur SyndicateNexus, chaque agent a son langage natif selon son rôle :

🔹 **Node.js** → Orchestrateur (API Gateway, WebSocket, routing)
🔹 **Python** → Cerveau IA (LangGraph, LLM, RAG)
🔹 **Java** → Agent code (Spring Boot, génération & revue)
🔹 **Rust** → Agent monitoring (haute performance, faible latence)

Ils communiquent via :
- REST synchrone pour les décisions rapides
- NATS JetStream pour les tâches asynchrones
- PostgreSQL / Redis / Qdrant pour la mémoire

Le tout est Dockerisé et déployé via GitHub Actions.

Pourquoi pas un seul langage ?
Parce qu'en vrai, une vraie plateforme utilise la bonne technologie au bon endroit. Et je veux montrer que je peux les faire coexister proprement.

Schéma d'architecture en commentaire 👇

---

#architecture #systemdesign #microservices #docker #nats #langchain #devops
