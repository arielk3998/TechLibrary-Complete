# Use-Case Map – Find the Right Resources Fast
_Last updated: 2025-11-26_

> Each scenario lists critical steps, recommended tech stack, required folders in this library, and quick AI prompt seeds. Follow the order for predictable success.

## Table of Contents
1. [AI Website Builder](#ai-website-builder)
2. [Global Image Deduplication](#global-image-deduplication)
3. [Cross-Platform Desktop Automation App](#cross-platform-desktop-automation-app)
4. [Realtime Collaboration Web App](#realtime-collaboration-web-app)
5. [Mobile Companion App](#mobile-companion-app)
6. [Enterprise API with Compliance](#enterprise-api-with-compliance)
7. [CI/CD Pipeline from Scratch](#cicd-pipeline-from-scratch)
8. [Data Pipeline + Analytics](#data-pipeline--analytics)
9. [Secure Auth & RBAC](#secure-auth--rbac)
10. [Local LLM Knowledge Bot](#local-llm-knowledge-bot)
11. [Incident Response & Postmortem](#incident-response--postmortem)
12. [New Framework Evaluation](#new-framework-evaluation)

---

### AI Website Builder
- **Goal:** Generate full marketing sites from prompts.
- **Stack:** Next.js (React + TypeScript), Tailwind, Vercel AI SDK, LangChain, Supabase.
- **Library Paths:**
  - `01_Languages/JavaScript/Frameworks/react.md`
  - `03_Architecture/DesignPatterns/component.md`
  - `10_AI_ML/LLMIntegration/openai.md`
  - `23_AI_Assistance/PromptPatterns/system_prompts.md`
  - `20_ProjectTemplates/WebApp_React`
- **Checklist:**
  1. Architect prompt templates (`23_AI_Assistance/...`).
  2. Implement component generator – follow `03_Architecture/DesignPatterns/component.md`.
  3. Wire AI calls via `10_AI_ML/LLMIntegration/openai.md`.
  4. Set up CI workflow sample from `08_DevOps/CICD/github_actions.md`.
- **AI Prompt Seed:** `"You are building an AI-driven Next.js site generator. Outline data flow from prompt to published page using resources in 10_AI_ML and 03_Architecture."`

### Global Image Deduplication
- **Goal:** Scan every drive, detect duplicates (pixel-perfect + perceptual), safe cleanup.
- **Stack:** Python (Pillow, imagehash, sqlite), Rust helper (optional), Electron front-end.
- **Library Paths:**
  - `02_Algorithms/ImageProcessing/pixel_compare.md`
  - `02_Algorithms/ImageProcessing/perceptual_hash.md`
  - `11_Desktop/SystemIntegration/duplicate_scanner.md`
  - `05_Data/Databases/sqlite_guide.md`
  - `04_Standards/DataValidation/safe_ops.md`
- **Steps:**
  1. Use `recursive_directory_traversal` + `safe_file_delete` from FEATURE_INDEX (D001-C001).
  2. Store hashes in SQLite; see `05_Data/Databases/...`.
  3. UI wiring via `11_Desktop/Electron/README.md`.
  4. Integrate `image_duplicate_scan` capability from FEATURE_INDEX.
- **AI Prompt Seed:** `"Given resources in 02_Algorithms/ImageProcessing and 11_Desktop/SystemIntegration, draft a safe plan to deduplicate images across multiple drives."`

### Cross-Platform Desktop Automation App
- **Goal:** System tray utility to automate file organization + notifications.
- **Stack:** Tauri (Rust + React), Background watchers.
- **Library Paths:**
  - `11_Desktop/Tauri/README.md`
  - `15_Concurrency/AsyncAwait/guide.md`
  - `19_Patterns/FileOperations/automation.md`
  - `21_Workflow/Deployment/desktop_checklist.md`
- **Notes:** Enforce security rules from `11_Desktop/Tauri/GOLDEN_RULES.md` once created.

### Realtime Collaboration Web App
- **Goal:** Google Docs style editing with presence + comments.
- **Stack:** React, WebSockets, Yjs/CRDT, FastAPI backend.
- **Library Paths:**
  - `14_Networking/WebSockets/guide.md`
  - `03_Architecture/Realtim_patterns.md`
  - `07_Testing/E2ETesting/realtime.md`
  - `09_Security/Authentication/oauth.md`
- **Execution:**
  1. Reference FEATURE_INDEX D010-C001 `websocket_service`.
  2. Add load tests via `07_Testing/IntegrationTesting/guide.md`.
  3. Secure WS handshake using `09_Security/SecureCoding/token_binding.md`.

### Mobile Companion App
- **Goal:** Mobile app mirrors web experience offline.
- **Stack:** React Native + Expo, offline storage (SQLite/AsyncStorage), GraphQL backend.
- **Library Paths:**
  - `13_Mobile/ReactNative/README.md`
  - `03_Architecture/APIDesign/graphql.md`
  - `19_Patterns/APIIntegration/offline_sync.md`
  - `21_Workflow/Requirements/mobile_checklist.md`

### Enterprise API with Compliance
- **Goal:** Expose secured REST/GraphQL endpoints with auditability.
- **Stack:** FastAPI + Pydantic, Postgres, OAuth2, OpenAPI.
- **Library Paths:**
  - `03_Architecture/APIDesign/rest.md`
  - `09_Security/SecureCoding/secrets.md`
  - `04_Standards/CodingStandards/python.md`
  - `06_Documentation/APIDocumentation/openapi.md`
  - `08_DevOps/Monitoring/sre_playbook.md`
- **Process:** apply golden practices before implementation.

### CI/CD Pipeline from Scratch
- **Goal:** Automated testing + deployment for monorepo.
- **Stack:** GitHub Actions, Docker, ArgoCD.
- **Library Paths:**
  - `08_DevOps/CICD/github_actions.md`
  - `17_BuildSystems/NPM_Yarn/workflows.md`
  - `08_DevOps/Docker/docker_patterns.md`
  - `08_DevOps/DeploymentStrategies/canary.md`
- **AI Prompt Seed:** `"Using 08_DevOps/CICD/github_actions.md and 17_BuildSystems/CMake, design a pipeline for building, testing, and deploying a polyglot repo."`

### Data Pipeline & Analytics
- **Goal:** ingest CSV, clean, store, and visualize metrics.
- **Stack:** Prefect, dbt, DuckDB, Metabase.
- **Library Paths:**
  - `05_Data/Serialization/csv_parsing.md`
  - `05_Data/Databases/etl.md`
  - `20_ProjectTemplates/DataPipeline`
  - `12_Mathematics/Statistics/descriptive.md`

### Secure Auth & RBAC
- **Goal:** Multi-tenant auth with role-based permissions + audit.
- **Stack:** Keycloak/Auth0, FastAPI, Postgres, structured logging.
- **Library Paths:**
  - `09_Security/Authentication/oauth.md`
  - `03_Architecture/DesignPatterns/strategy.md`
  - `07_Testing/IntegrationTesting/security.md`
  - `08_DevOps/Monitoring/audit_logging.md`

### Local LLM Knowledge Bot
- **Goal:** Local RAG assistant over internal docs.
- **Stack:** Ollama, LangChain, ChromaDB, FastAPI.
- **Library Paths:**
  - `10_AI_ML/LLMIntegration/local_llm.md`
  - `10_AI_ML/RAG/architecture.md`
  - `05_Data/Databases/vector.md`
  - `23_AI_Assistance/ContextOptimization/windows.md`
- **Steps:**
  1. Embed docs (`10_AI_ML/RAG/embeddings.md`).
  2. Build retriever chain.
  3. Serve via FastAPI + SSE.

### Incident Response & Postmortem
- **Goal:** Document, resolve, and learn from production issues.
- **Stack:** PagerDuty, Statuspage, Google Docs/Markdown templates.
- **Library Paths:**
  - `21_Workflow/Incident/runbook.md`
  - `21_Workflow/Checklists/postmortem.md`
  - `08_DevOps/Monitoring/alerting.md`
- **AI Prompt Seed:** `"Given incident context and resources in 21_Workflow/Incident, summarize timeline and remediation steps."`

### New Framework Evaluation
- **Goal:** Decide if a framework/library is suitable.
- **Stack:** Evaluation rubric.
- **Library Paths:**
  - `21_Workflow/Requirements/framework_evaluation.md`
  - `04_Standards/CodingStandards/decision_records.md`
  - `08_DevOps/Monitoring/resource_costs.md`

---

_Keep extending this file. Every new project type must include: stack, mandatory folders, ordered steps, and AI prompt seeds so assistants stay grounded in local resources._