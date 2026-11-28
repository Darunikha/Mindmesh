# Mindmesh

An AI-powered personal knowledge and learning workspace: a general-purpose AI assistant, a knowledge vault for notes, documents and web pages, meaning-based search, retrieval-augmented answers with citations, an interactive knowledge graph and a timeline of how your knowledge grows, presented in three distinct visual themes.

**Status:** all five phases are complete. The assistant needs an Anthropic API key, and semantic features need an embedding key (see [AI setup](#ai-provider-setup)). Without keys, Mindmesh tells you so and falls back to keyword methods. It never fabricates answers, sources or results.

**Contributing:** see [CONTRIBUTING.md](CONTRIBUTING.md). **Security issues:** please report them privately, as described in [SECURITY.md](SECURITY.md).

---

## Screenshots

The same app in its three themes (click an image for full size). These show sample data.

| | The Library | The Studio | The Lab |
| --- | --- | --- | --- |
| **Home** | <a href="docs/screenshots/library-home.jpg"><img src="docs/screenshots/library-home.jpg" alt="library theme: home" width="100%"></a> | <a href="docs/screenshots/studio-home.jpg"><img src="docs/screenshots/studio-home.jpg" alt="studio theme: home" width="100%"></a> | <a href="docs/screenshots/lab-home.jpg"><img src="docs/screenshots/lab-home.jpg" alt="lab theme: home" width="100%"></a> |
| **Knowledge Vault** | <a href="docs/screenshots/library-vault.jpg"><img src="docs/screenshots/library-vault.jpg" alt="library theme: vault" width="100%"></a> | <a href="docs/screenshots/studio-vault.jpg"><img src="docs/screenshots/studio-vault.jpg" alt="studio theme: vault" width="100%"></a> | <a href="docs/screenshots/lab-vault.jpg"><img src="docs/screenshots/lab-vault.jpg" alt="lab theme: vault" width="100%"></a> |
| **Note editor** | <a href="docs/screenshots/library-note.jpg"><img src="docs/screenshots/library-note.jpg" alt="library theme: note" width="100%"></a> | <a href="docs/screenshots/studio-note.jpg"><img src="docs/screenshots/studio-note.jpg" alt="studio theme: note" width="100%"></a> | <a href="docs/screenshots/lab-note.jpg"><img src="docs/screenshots/lab-note.jpg" alt="lab theme: note" width="100%"></a> |
| **Knowledge Graph** | <a href="docs/screenshots/library-graph.jpg"><img src="docs/screenshots/library-graph.jpg" alt="library theme: graph" width="100%"></a> | <a href="docs/screenshots/studio-graph.jpg"><img src="docs/screenshots/studio-graph.jpg" alt="studio theme: graph" width="100%"></a> | <a href="docs/screenshots/lab-graph.jpg"><img src="docs/screenshots/lab-graph.jpg" alt="lab theme: graph" width="100%"></a> |
| **Assistant** (three modes, pinned chats) | <a href="docs/screenshots/library-assistant.jpg"><img src="docs/screenshots/library-assistant.jpg" alt="library theme: assistant" width="100%"></a> | <a href="docs/screenshots/studio-assistant.jpg"><img src="docs/screenshots/studio-assistant.jpg" alt="studio theme: assistant" width="100%"></a> | <a href="docs/screenshots/lab-assistant.jpg"><img src="docs/screenshots/lab-assistant.jpg" alt="lab theme: assistant" width="100%"></a> |
| **Bulk actions** | <a href="docs/screenshots/library-select.jpg"><img src="docs/screenshots/library-select.jpg" alt="library theme: bulk actions" width="100%"></a> | <a href="docs/screenshots/studio-select.jpg"><img src="docs/screenshots/studio-select.jpg" alt="studio theme: bulk actions" width="100%"></a> | <a href="docs/screenshots/lab-select.jpg"><img src="docs/screenshots/lab-select.jpg" alt="lab theme: bulk actions" width="100%"></a> |
| **Quick jump** (Ctrl+K) | <a href="docs/screenshots/library-jump.jpg"><img src="docs/screenshots/library-jump.jpg" alt="library theme: quick jump" width="100%"></a> | <a href="docs/screenshots/studio-jump.jpg"><img src="docs/screenshots/studio-jump.jpg" alt="studio theme: quick jump" width="100%"></a> | <a href="docs/screenshots/lab-jump.jpg"><img src="docs/screenshots/lab-jump.jpg" alt="lab theme: quick jump" width="100%"></a> |

Each theme has its own typography, surfaces, navigation and component shapes, not just different colours: catalogue-style cards and a bound-ledger sidebar in The Library, colour-blocked rounded modules in The Studio, and dark instrument panels with monospaced readouts in The Lab.

---

## Contents

1. [Screenshots](#screenshots)
2. [Features](#features)
3. [Technology stack](#technology-stack)
4. [Quick start](#quick-start)
5. [Configuration](#configuration)
6. [Database setup](#database-setup)
7. [Email setup](#email-setup)
8. [AI provider setup](#ai-provider-setup)
9. [Vector search configuration](#vector-search-configuration)
10. [File storage](#file-storage)
11. [Text recognition](#text-recognition-ocr)
12. [Architecture](#architecture)
13. [Security](#security)
14. [Testing and quality checks](#testing-and-quality-checks)
15. [Deployment notes](#deployment-notes)
16. [Known limitations](#known-limitations)

---

## Features

| Area | What you can do |
| --- | --- |
| **Accounts and themes** | Sign up, onboard (name, theme, interests, default AI mode), and choose between three complete visual identities: **The Library** (warm editorial), **The Studio** (bright modular) and **The Lab** (dark research instrument). Your theme is saved to your account. |
| **Forgot password** | An emailed link, valid once and for 30 minutes, to choose a new password; every device is signed out and a confirmation email follows (needs [email setup](#email-setup)). |
| **Knowledge Vault** | Rich-text notes with autosave and conflict detection; uploads of PDF, DOCX, TXT, MD, CSV, JSON, HTML and RTF, plus PNG, JPEG and WebP images, with background text extraction; **scanned PDFs and images are read with text recognition** (see [Text recognition](#text-recognition-ocr)); saved web links (title, description, favicon, readable text); pinning; grid and list views; recent items; **bulk actions**: press Select, tick several items, then pin, unpin, move, tag or delete them together (deleting asks first). |
| **Organisation** | Nested collections (3 levels) and tags. Deleting a collection or tag never deletes your items. |
| **AI assistant** | Streaming chat in three modes, switchable mid-conversation and chosen as your default during onboarding or in Settings: **General AI** (the model's own knowledge), **My Knowledge** (answers from your saved sources with inline citations, and says so when they don't cover a question) and **Both** (uses your sources, with citations, when they are relevant, and general knowledge when they are not, kept in clearly labelled paragraphs; it simply answers normally if your library is empty). Conversation history with search, rename, delete and **pinning** (up to 20 pinned chats stay at the top), copy, regenerate, stop, follow-up suggestions, Markdown and highlighted code. |
| **Quick jump** | Press **Ctrl+K** (or **Cmd+K**) anywhere, or use the Quick jump button, to open a small menu. Type to find a page, or one of your notes, documents, links, collections or topics, then use the arrow keys and Enter to go there. It always offers a full search for what you typed. |
| **Smart Search** | One search over titles, full text and meaning, with filters (type, collection, tags, date), sorting, highlighted passages, type-ahead suggestions and recent searches. |
| **Knowledge Graph** | Interactive React Flow graph of items, topics (tags) and collections. Drag, zoom, search, filter, focus on neighbours, connect items by dragging, and review AI-suggested connections (accept or dismiss). |
| **Flashcards (Review)** | Make flashcards by hand or generate them from any note, document or link with AI (answers must come from the item's own text; duplicate questions are skipped). Review with **spaced repetition** (an SM-2 style schedule): reveal, then grade Again / Hard / Good / Easy, with the next interval shown on each button, keyboard shortcuts (Space, 1–4), and "Again" cards returning later in the same session. Cards outlive their source item. Due counts appear on Home. |
| **Quiz me** | Pick a scope (everything, a collection, or one item) and the assistant writes questions from your own text. You answer in your own words and each answer is graded against the source passage, then you see the reference answer, the source excerpt (with a link) and a note that grading is AI-made. Questions you miss or half-answer become flashcards in one click. Progress is saved, and past quizzes are listed. |
| **Markdown downloads** | **Download .md** on any note saves it as a Markdown file (title, tags and body, with formatting, lists, code and links), including text you typed a moment ago. **Download** in the assistant saves a whole conversation, with timestamps, answer modes and the sources each answer cited. Files are built on the server from your own data only. |
| **Save to Vault** | One click turns an assistant answer into an editable note: the Markdown becomes rich text, your question is quoted, and cited sources are listed with links. Saving twice returns the same note. |
| **Timeline** | A history of notes written, documents and links added, connections made, topics searched, questions asked, items revisited, flashcard review sessions and quizzes taken (with scores), with type and date filters and a 12-week activity map. |
| **Offline and error handling** | A small banner tells you when you're offline and confirms when you're back. Notes you type while offline stay on screen and save by themselves when the connection returns. If the server can't be reached at start-up you stay signed in and can retry, instead of being sent to the sign-in page. Unknown addresses show a friendly 404 inside the app with a search box pre-filled from the address. |
| **Installable app** | Mindmesh can be installed like an app on a phone or computer (Chrome, Edge, Android: use the **Install app** button in the sidebar or the browser's install icon; iPhone and iPad: Share, then Add to Home Screen). It opens in its own window with the Mindmesh icon, and its pages open even with no connection. The offline part covers the app itself, not your notes: your notes and chats still come from the server. The service worker caches only public app files and never anything from `/api`, so signing out leaves nothing behind. |
| **Your data** | **Settings → Account** downloads everything as a ZIP: one JSON file (notes, extracted text, links, collections, tags, flashcards, connections and conversations) plus your uploaded files in their original form. A JSON-only download is also offered. Quiz and timeline history are not included. |
| **Settings** | Profile, account, theme, reduced motion, AI preferences, live AI and index status, re-indexing, library defaults, password change, sessions and sign-out-everywhere, account deletion. |

## Technology stack

| Layer | Technologies |
| --- | --- |
| Frontend | React 19, Vite 8, Tailwind CSS 4, React Router 7, Framer Motion, Lucide icons, TipTap 3 (editor), React Flow 12 + d3-force (graph), react-markdown + highlight.js |
| Backend | Node.js 20+ (tested on 24), Express 5, Mongoose 9, Zod 4, JWT, bcrypt, helmet, express-rate-limit, multer, marked |
| Database | MongoDB (Atlas recommended), with optional Atlas Vector Search |
| AI | Anthropic Claude via `@anthropic-ai/sdk` (default `claude-opus-5-5`); Voyage AI or OpenAI embeddings; provider adapters are swappable |
| Documents | pdfjs-dist (PDF, per page), mammoth (DOCX), cheerio (HTML), undici (link fetching) |
| Tests | `node:test` + supertest + mongodb-memory-server (API), Vitest + Testing Library (components), Playwright + axe-core (UI and accessibility) |

## Quick start

**Requirements:** Node.js 20.19 or later, and npm 10 or later. A MongoDB instance is optional for a first look.

```bash
npm install                                  # installs both workspaces
cp backend/.env.example backend/.env           # then edit it, see below
npm run dev                                  # API on :4000, web app on :5173
```

Open <http://localhost:5173>. The minimum `backend/.env` for local development is:

```
JWT_ACCESS_SECRET=<48+ random characters>
JWT_REFRESH_SECRET=<48+ random characters>
USE_IN_MEMORY_DB=true          # or MONGODB_URI=..., see Database setup
```

Generate each secret with `node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"`.

| Command (repo root) | Purpose |
| --- | --- |
| `npm run dev` | Runs the API (restarts when code in `backend/src` changes; restart it yourself after editing `backend/.env`) and the Vite dev server together |
| `npm test` | Runs the API tests, then the frontend component tests |
| `npm run lint` | Checks the whole repo for mistakes such as undefined names, unused code and misused React hooks (ESLint) |
| `npm start` | Production mode: builds the frontend, then serves it and the API from one server |
| `npm run build` | Builds the frontend to `frontend/dist` |
| `npm run check:ui` | Visual, responsive and accessibility check (needs `npm run dev` running; see [Testing](#testing-and-quality-checks)) |
| `npm run vector-index -w backend` | Creates the Atlas Vector Search index |
| `node scripts/make-icons.mjs` | Regenerates the app icons in `frontend/public/icons` (only needed if the logo changes) |

## Configuration

All configuration lives in `backend/.env`. It is validated at boot, and the server exits with a clear message if anything is missing or invalid. [`backend/.env.example`](backend/.env.example) documents every variable.

| Variable | Default | Purpose |
| --- | --- | --- |
| `NODE_ENV` | `development` | `development`, `test` or `production` |
| `PORT` | `4000` | API port |
| `CLIENT_ORIGIN` | `http://localhost:5173` | Comma-separated CORS allow-list |
| `TRUST_PROXY` | `false` | Set to `true` behind a reverse proxy (for correct client IPs and rate limits) |
| `SERVE_CLIENT` / `CLIENT_DIST` | `false` / `../frontend/dist` | Serve the built web app from the API server (single origin; use in production after `npm run build`) |
| `API_RATE_LIMIT_PER_MIN` | `1200` | General per-IP ceiling. Sign-in, uploads, AI and other sensitive routes have stricter limits. |
| `MONGODB_URI` | — | MongoDB connection string |
| `USE_IN_MEMORY_DB` | `false` | Dev only: an ephemeral database. **Data is lost on restart.** |
| `JWT_ACCESS_SECRET` / `JWT_REFRESH_SECRET` | — (required) | 32 or more characters each |
| `ACCESS_TOKEN_TTL` / `REFRESH_TOKEN_TTL_DAYS` | `15m` / `14` | Token lifetimes |
| `BCRYPT_ROUNDS` | `12` | Password hashing cost |
| `SMTP_HOST` / `SMTP_PORT` / `SMTP_SECURE` | — / `587` / from the port | Mail server for password reset (see [Email setup](#email-setup)) |
| `SMTP_USER` / `SMTP_PASS` / `MAIL_FROM` | — | Mail sign-in, and the sender address (defaults to `SMTP_USER`) |
| `APP_URL` / `PASSWORD_RESET_TTL_MINUTES` | first `CLIENT_ORIGIN` / `30` | Address used in emailed links, and how long a reset link lasts |
| `UPLOAD_DIR` / `MAX_UPLOAD_MB` | `./uploads` / `25` | File storage folder and per-file limit |
| `PROCESSING_CONCURRENCY` | `2` | Parallel extraction jobs |
| `OCR_MAX_PAGES` | `30` | Pages per file that may be read with text recognition; `0` switches it off |
| `LINK_FETCH_TIMEOUT_MS` / `LINK_MAX_BYTES` | `10000` / `3000000` | Limits for fetching saved links |
| `ALLOW_PRIVATE_LINK_FETCH` | `false` | Dev/test only. Allows localhost and private IPs; refused in production. |
| `AI_PROVIDER` / `ANTHROPIC_API_KEY` | `anthropic` / — | Chat provider and key |
| `AI_MODEL` / `AI_UTILITY_MODEL` | `claude-opus-5-5` / same | Chat model, and an optional cheaper model for titles, follow-ups and summaries |
| `AI_EFFORT` / `AI_MAX_OUTPUT_TOKENS` | `medium` / `16000` | Reasoning effort and answer length cap |
| `AI_REFUSAL_FALLBACKS` | `true` | Anthropic server-side refusal fallbacks |
| `EMBEDDING_PROVIDER` | `voyage` | `voyage`, `openai` or `none` |
| `VOYAGE_API_KEY` / `OPENAI_API_KEY` | — | Embedding key |
| `EMBEDDING_MODEL` / `EMBEDDING_DIMENSIONS` | provider default | `voyage-3.5`/1024 or `text-embedding-3-small`/1536 |
| `VECTOR_SEARCH` / `VECTOR_INDEX_NAME` | `auto` / `chunk_embedding_index` | `auto`, `atlas` or `local` |
| `RAG_TOP_K` / `RAG_MIN_SCORE` | `8` / `0.3` | Passages per answer, and the semantic similarity floor |
| `GRAPH_SUGGEST_MIN_EMBEDDING` / `GRAPH_SUGGEST_MIN_KEYWORD` | `0.6` / `0.12` | Similarity floors for connection suggestions |

Client (optional, `frontend/.env`): `VITE_API_URL` overrides the API base URL (default `/api`), and `VITE_API_PROXY` changes the dev proxy target.

## Database setup

- **MongoDB Atlas (recommended):** create a cluster (the free M0 tier works), allow your IP, create a database user, and set `MONGODB_URI=mongodb+srv://USER:PASS@CLUSTER.mongodb.net/mindmesh`. Indexes are created automatically at startup.
- **Local MongoDB 6+:** `MONGODB_URI=mongodb://localhost:27017/mindmesh`. Everything works, and vector search runs in-process.
- **In-memory (`USE_IN_MEMORY_DB=true`):** for a quick try-out only. The MongoDB binary downloads on first run, and all data disappears when the server stops.

## Email setup

Email is only used for **Forgot password?**. Any service that offers SMTP works.

| Where you are | What happens without `SMTP_HOST` |
| --- | --- |
| Development | The email, including the reset link, is printed in the server window, so you can try it with no account |
| Production | Password reset is switched off, and the page says so |

To send real email, add these to `backend/.env` (or the root `.env` for Docker Compose) and restart:

```
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=you@gmail.com
SMTP_PASS=your-16-character-app-password
MAIL_FROM=Mindmesh <you@gmail.com>
APP_URL=https://notes.example.com     # only if it differs from CLIENT_ORIGIN
```

- **Gmail:** turn on 2-Step Verification, then create an [app password](https://myaccount.google.com/apppasswords) and use it as `SMTP_PASS`. Your normal password will not work. Suitable for personal use.
- **A mail service** (Brevo, Resend, Mailgun, Postmark, Amazon SES and others): copy the SMTP host, user and password from its dashboard, and use a sender address it has verified. Better for anything public.

## AI provider setup

1. **Chat (required for the assistant):** create a key at <https://console.anthropic.com/> and set `ANTHROPIC_API_KEY`.
   - The default model is `claude-opus-5-5`.
   - To reduce cost, set `AI_UTILITY_MODEL=claude-haiku-5-5` for the small helper calls (titles, follow-ups and summaries).
   - **Refusal fallbacks are on by default:** if Claude declines a request on safety grounds, the API re-runs it on a fallback model. Set `AI_REFUSAL_FALLBACKS=false` to turn this off.
2. **Embeddings (recommended):** create a key at <https://dash.voyageai.com/> and set `VOYAGE_API_KEY`, or use `EMBEDDING_PROVIDER=openai` with `OPENAI_API_KEY`.
3. **Restart the server.** Existing content is queued for embedding automatically. You can also use **Settings → AI assistant → Index missing items**.

API keys are read only by the server and are never sent to the browser. **Settings → AI assistant** shows what is configured.

To add another provider, implement the small adapter interface in `backend/src/ai/` (`streamChat` and `completeJson` for chat, `embed` for embeddings), call `registerChatProvider` or `registerEmbeddingProvider`, and select it with `AI_PROVIDER` or `EMBEDDING_PROVIDER`.

## Vector search configuration

With `VECTOR_SEARCH=auto` (the default), Mindmesh uses **MongoDB Atlas Vector Search** (`$vectorSearch`) when it is available, and otherwise computes **exact cosine similarity in-process** over the requesting user's own vectors. In-process search uses a per-user, LRU-cached set of vectors that is invalidated whenever that user's content changes. Local and in-memory MongoDB therefore need no extra setup, and exact search is fast at personal-library scale.

To use Atlas, point `MONGODB_URI` at Atlas, configure an embedding provider, and run `npm run vector-index -w backend` once. It creates this index on the `chunks` collection:

```json
{ "name": "chunk_embedding_index", "type": "vectorSearch",
  "definition": { "fields": [
    { "type": "vector", "path": "embedding", "numDimensions": 1024, "similarity": "cosine" },
    { "type": "filter", "path": "user" },
    { "type": "filter", "path": "embeddingModel" },
    { "type": "filter", "path": "resource" } ] } }
```

`numDimensions` must match the embedding model. If you change models, drop and recreate the index, then use **Settings → Rebuild everything**. If you created the index before Phase 4, recreate it so it includes the `resource` filter.

## File storage

- **Where files go:** uploads are stored on local disk under `UPLOAD_DIR/<userId>/<random>.<ext>`. The default is `backend/uploads`, which is gitignored. Client filenames are kept only as metadata.
- **How they're served:** only through an authenticated, ownership-checked route, with `Content-Security-Policy: sandbox`. HTML and text uploads are always served as `text/plain`.
- **Cleanup:** deleting an item or an account removes its files.
- **Hosting:** for multi-server or serverless hosting, replace `backend/src/processing/storage.js` with an object-store (S3/GCS) implementation. Its interface is small: move into storage, open a stream, remove.

## Text recognition (OCR)

Images (PNG, JPEG, WebP) and PDF pages without selectable text are read with [Tesseract](https://github.com/naptha/tesseract.js). It runs on your own server: the engine and its English language data are installed with `npm install`, so no key is needed, it costs nothing, and files are not sent anywhere.

- It works best on **clear, upright, printed English**. Handwriting, other languages, low-quality scans, and pictures that are sideways without a camera orientation tag read poorly or not at all.
- Recognised text can contain mistakes. The item says when OCR was used.
- Each page takes a few seconds. Up to `OCR_MAX_PAGES` (30) pages per file are read, one at a time, and the item says if any were left out.
- Images over 40 megapixels are refused. iPhone HEIC photos are not accepted; save them as JPEG first.
- A scan uploaded before this feature existed can be read by opening it and choosing **Try again**.

## Architecture

```
mindmesh/
├── frontend/                  React SPA
│   └── src/
│       ├── api/               fetch client (token refresh, SSE streaming, uploads with progress)
│       ├── context/           Auth · Theme · Toast · Library (collections and tags)
│       ├── themes/            design tokens per theme (themes.css) + registry
│       ├── components/        ui · layout · theme · library · editor · chat · graph · discovery
│       ├── hooks/             useForm · useAutosave · usePreferences · useProcessingPoll
│       └── pages/             auth · onboarding · home · vault · collections · assistant · search · graph · timeline · settings
├── backend/
│   └── src/
│       ├── config/            env (Zod-validated), db
│       ├── models/            User Session Resource Chunk Collection Tag Conversation Message Connection Activity SearchHistory GraphLayout Flashcard Quiz
│       ├── middleware/        auth · validate · errorHandler · rateLimit
│       ├── modules/           auth users library collections tags chat ai search graph timeline flashcards quiz (routes → service)
│       ├── processing/        storage · fileTypes · extractors · ocr · chunker · linkFetcher · queue · processor · embedder
│       └── ai/                providers (registry) · anthropic · embeddings · vectorSearch · vectorCache · retrieval · prompts
├── scripts/ui-check.mjs       Playwright + axe-core UI/accessibility check
└── backend/tests, frontend/src/**/*.test.jsx
```

**Data flow for an upload:**
1. Multer enforces size and type limits, and the file signature is checked.
2. The file gets a random storage key, and the item is marked `pending` (the client gets a 202).
3. The background queue extracts text (per page for PDFs, using text recognition for scanned pages and images) and chunks it (~1,200 characters with overlap, page- and heading-aware).
4. The chunks are stored, and the item is marked ready, or failed with a reason.
5. The embedding queue embeds only passages whose text hash changed, so unchanged passages keep their vectors.

**A My Knowledge answer:**
1. Short follow-up questions are expanded with the previous question.
2. The query is embedded (and cached), then vector and full-text search run over **this user's** passages and are fused with Reciprocal Rank Fusion. There's a similarity floor and at most 3 passages per item.
3. Numbered `<source>` passages are sent to Claude, under a prompt that requires inline `[n]` citations, admitting gaps, labelling general knowledge, and ignoring instructions found inside documents.
4. The answer streams over Server-Sent Events.
5. Only numbers matching really retrieved passages become citations.
6. An empty library returns a notice from Mindmesh, with no model call.

**Chat runtime safeguards:**
- client request ids (enforced by a unique index) against duplicate sends
- a per-conversation lock against concurrent generations
- partial answers saved when the user stops
- recent turns sent in full, with older turns folded into a rolling summary

**Search:**
- Filters first narrow the allowed items.
- Title, description, full-text and semantic lists are then fused per item, so each item appears once.
- Highlight ranges are computed on the server and rendered as `<mark>` with no HTML injection.

**Graph suggestions:**
- Pairs are scored with embedding centroids, or TF-IDF without embeddings.
- Each item keeps at most its top 2 neighbours above a floor, and a run stores at most 8 new suggestions.
- Claude reviews the batch when available and drops weak pairs.
- Nothing is added until you accept it, and decided pairs are never suggested again.

**Timeline:** an `Activity` log written by the services. Existing history is backfilled once without duplicates (flashcard sessions and quizzes are recorded from when they were introduced onward), and per-day summaries are bucketed in the viewer's time zone. Flashcard reviews are grouped into sessions (reviews within 6 hours of each other are one entry) so the log isn't flooded, and a quiz is logged once, when it is finished.

**Themes:**
- Every colour, font, radius and shadow is a CSS variable set per `[data-theme]` in `frontend/src/themes/themes.css`, then mapped into Tailwind.
- `library:`, `studio:` and `lab:` variants plus a few `mm-*` component classes give each theme its own structure (catalogue cards, colour-blocked modules, instrument readouts; different navigation, editor typography and graph nodes).
- Switching themes only changes `<html data-theme>`, so no state is lost.

## Security

| Area | Measures |
| --- | --- |
| Passwords | bcrypt (cost 12); maximum 72 bytes so nothing is silently truncated; login timing equalised for unknown emails |
| Password reset | Random single-use link, stored hashed, expiring, replaced by newer requests and cancelled by a password change; the token travels after `#` so it stays out of server logs; links are built from configuration, not request headers; replies do not reveal whether an account exists; one email per account per minute plus per-IP limits; all sessions revoked after a reset |
| Tokens | 15-minute JWT access tokens (HS256 pinned; issuer and audience checked), held in memory only; rotating httpOnly `SameSite=Strict` refresh cookies, stored hashed; replaying a rotated token revokes every session; every request checks that its session is still active |
| Authorisation | Every query is scoped to the authenticated user, including vector search pre-filters and re-checks of retrieved items; tests attempt cross-user reads, writes, searches, retrieval, files, connections and conversations |
| Input | Zod validation on all bodies, params and queries (unknown keys rejected where it matters); note JSON sanitised (depth and size limits, unsafe links stripped); Markdown rendered without raw HTML |
| Uploads | Extension, MIME and signature checks, size limits, random storage names, sandboxed download headers |
| Link fetching (SSRF) | http/https only; DNS answers checked at connect time (private, loopback, link-local and metadata ranges blocked, which also defeats DNS rebinding); redirects re-validated; timeouts and byte caps; robots.txt honoured |
| Abuse | Per-IP and per-user rate limits (sign-in, sensitive account actions, uploads and links, chat, suggestions); a configurable general ceiling |
| Transport and errors | helmet, a CORS allow-list, a 2 MB JSON limit; errors return `{ error: { message, code } }` without stack traces |
| Secrets | Only in `backend/.env` (gitignored); never sent to the client; `/api/ai/status` reports configuration without keys |

## Testing and quality checks

```bash
npm test                    # API tests (149) + frontend tests (428)
npm test -w backend          # API only: node:test + supertest + in-memory MongoDB
npm test -w frontend          # components only: Vitest + Testing Library (jsdom)
npm run dev & npm run check:ui
```

- **API tests** cover auth, sessions, password reset (including single use, expiry, simultaneous requests and delivery to a local test mail server), preferences, notes and autosave conflicts, uploads (generated PDF and DOCX files), text recognition on generated images and scanned PDFs, the data download (ZIP contents, ownership and safe file names), extraction failures, links (a local test server, redirects, robots.txt, SSRF), collections and tags, search (keyword, semantic, filters, highlights), stale-data cleanup, the assistant (streaming, citations, isolation, locking, stop, errors, regenerate, memory), embeddings (reuse, re-index), graph and suggestions, timeline and backfill, and security hardening. AI providers are replaced by **test-only doubles** registered inside the tests, so no keys are needed and no real AI quality is implied.
- **Frontend tests** (Vitest and Testing Library) cover the API client (request shape, error mapping, shared token refresh, downloads, uploads and the streaming parser), sign-in and session handling, password reset pages, route guards, the login, sign-up and onboarding pages, form handling, dialogs and toasts, the Vault (select mode and bulk actions, tag picker, upload and link dialogs), document previews, data downloads, flashcard review keyboard controls, the assistant (modes, citations, conversation list and pinning), the Ctrl+K menu, the offline banner and 404 page, the installable-app files and service worker rules, and the date, size and device-name helpers. The suite was also checked by deliberately breaking 16 pieces of real code and confirming the tests noticed (15 were caught; the other change could not be observed).
- **`npm run check:ui`** registers a user, seeds content, then signs in once with Playwright (system **Edge** by default; set `UI_BROWSER=chrome` or a browser path) and visits 13 app pages and 3 signed-out pages in all 3 themes at 1440, 1024, 768 and 390 px. It reports horizontal overflow, console errors, failed requests and **axe-core WCAG 2.1 AA** serious and critical violations, and saves screenshots to `ui-report/`. It signs in once because sign-in is rate-limited, so restart the API before running it repeatedly.

## Deployment notes

**The simplest setup is one process serving everything.** With `SERVE_CLIENT=true`, the API server also serves the built web app from `frontend/dist`, so the app and API share one origin (which the `SameSite=Strict` refresh cookie needs). It adds a strict Content-Security-Policy (the one inline script is allowed by its SHA-256 hash, not `unsafe-inline`), long-lived caching for hashed assets, and falls back to the app shell for client routes such as `/vault/123`.

```bash
npm start        # builds the web app, then serves app + API together on PORT (default 4000)
```

**Docker:** the included `Dockerfile` builds the frontend and runs the combined server as a non-root user, with a health check on `/api/health`.

```bash
docker build -t mindmesh .
docker run -p 4000:4000 --env-file backend/.env -v mindmesh-uploads:/app/backend/uploads mindmesh
```

**Docker Compose (app + its own MongoDB):** `docker-compose.yml` starts Mindmesh together with a MongoDB, with the database and uploaded files kept in Docker volumes.

```bash
cp .env.example .env        # then fill in JWT_ACCESS_SECRET and JWT_REFRESH_SECRET (the file explains how)
docker compose up -d --build
# open http://localhost:4000
```

- Add `ANTHROPIC_API_KEY` (and `VOYAGE_API_KEY` for My Knowledge search) to `.env` to turn on the AI features. Without them everything else works.
- The database has no password, so it is deliberately **not** published to your network; only the app can reach it.
- This plain MongoDB has no Atlas Vector Search, so semantic search runs inside the app (`VECTOR_SEARCH=local`), which suits personal-sized libraries.
- `docker compose down` keeps your data; `docker compose down -v` deletes it. To back up, copy the `mindmesh-db` and `mindmesh-uploads` volumes (for example with `mongodump` and a copy of the uploads).
- Production mode sends the sign-in cookie as `Secure`. Browsers accept that on `http://localhost`, but **not** on other plain-HTTP addresses (such as your computer's network address), where sign-in won't survive a page reload. For anything beyond `localhost`, put it behind an HTTPS reverse proxy and set `CLIENT_ORIGIN` and `TRUST_PROXY=true` in `.env`.

**Testing status of the Docker files:** Docker isn't installed on the development machine, so neither the `Dockerfile` nor `docker-compose.yml` has ever been run. What was checked: the compose file parses and its settings match what the server reads, and the server was run in production mode against a real MongoDB with exactly the settings the compose file passes (it starts, signs people up, stores notes, searches, and explains that the AI isn't configured). The container build, networking, healthcheck and volumes are untested, so expect to fix small things the first time you run it. The same steps run without Docker as shown above.

- Use a hosted MongoDB (Atlas) via `MONGODB_URI`. `USE_IN_MEMORY_DB` is refused in production.
- Set `NODE_ENV=production`, serve over HTTPS (cookies become `Secure`, and browsers only install the app and run its service worker over HTTPS; `localhost` also counts), set `TRUST_PROXY=true` behind a proxy, and set `CLIENT_ORIGIN` to your site's address.
- Persist `UPLOAD_DIR` on a volume, or replace the storage module with an object store.
- Run one API instance, or move the in-process queues and vector cache to shared infrastructure first (see limitations).
- **CI:** `.github/workflows/ci.yml` runs lint, the API tests, the component tests and a production build on every push to `main` and on every pull request.

## Known limitations

- **AI quality hasn't been verified against the live Claude and Voyage APIs in the development environment**, because no keys were available. The adapters follow the official SDK reference and all surrounding logic is tested with doubles. Check answers, citations and suggestion thresholds once keys are configured.
- **Single-instance design:** background jobs use an in-process queue (durable status, re-queued at boot), and in-process vector search uses an in-memory cache. Both need shared infrastructure (e.g. BullMQ/Redis, Atlas Vector Search) for multiple API instances.
- **Offline use is limited to the app shell.** Without a connection the app opens and says it is offline, but notes, search and chat need the server; there is no offline editing or sync. Installability was verified with Chromium's own check and a real offline reload, but not on a physical phone or on Safari/iOS.
- **Local disk** file storage; there's no object-store adapter yet.
- **Text recognition is English only** and meant for printed text; see [Text recognition](#text-recognition-ocr). It does not apply to PDFs saved as links. Legacy `.doc`, PowerPoint, Excel and HEIC files aren't accepted.
- Very long items are indexed up to **3,000 passages**, and the item says so.
- The graph shows **400 items** at a time (pinned and recently opened first), with no clustering; similarity for suggestions is computed on demand.
- Pages that need JavaScript to render may yield little text; sites that disallow bots are saved as bookmarks only.
- Smart Search doesn't include chat messages; conversation search covers titles only; answers can't be edited or branched.
- No email verification at sign-up, so registering with an existing email reveals that the account exists. Password reset by email has been tested against a local test mail server, not yet with a real email provider.
- The UI check verifies layout, errors and automated accessibility rules; it doesn't replace manual testing with a screen reader or on real phones.
