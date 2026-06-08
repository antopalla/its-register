# ITS Register

### Progetto di ingegneria del software
**Autori**: Antonio Palladino, Daniela Pitruzzella   
**Matricole**: 240458, 239912     
**Docente**: Prof. Mattia Salnitri     
**Anno accademico**: 2025-26

## Prerequisiti

- Docker 24+ con Compose v2

## Avvio rapido (stack completo)

```bash
cp .env.example .env
docker compose up -d
```

Immagini buildate: `its-register-backend`, `its-register-frontend` (progetto Compose `its-register`).

I dati persistenti finiscono in `.docker/` nella radice del progetto (non committati):

| Directory | Contenuto |
|-----------|-----------|
| `.docker/pg_data/` | Database PostgreSQL del compose radice |
| `.docker/uploads/` | File caricati dal backend in container |

## Sviluppo locale (solo database)

Per lavorare con backend e frontend avviati dall'IDE, basta PostgreSQL in Docker:

```bash
docker compose -f backend/docker-compose.dev.yml up -d
```

- Host: `localhost:5432`
- Database: `its_register`, utente `postgres`, password `postgres`
- Dati in `backend/.docker/pg_data/`

Fermare il database dev:

```bash
docker compose -f backend/docker-compose.dev.yml down
```

## Seed demo (solo su DB vuoto)

Con `APP_SEED_DEMO=true` nel file `.env` vengono caricati dati demo solo se il database è vuoto.

```bash
# In .env impostare APP_SEED_DEMO=true, poi:
docker compose up -d
```

Per il seed serve un DB vuoto: vedi la sezione **Reset dati** sotto.

## URL

- App: http://localhost:4200
- API docs: http://localhost:8080/swagger-ui.html

## Rebuild immagini

Dopo modifiche a `Dockerfile`, dipendenze o codice sorgente, Compose riusa spesso le immagini in cache. Per ricostruire e riavviare lo stack:

```bash
# Ricostruisce backend e frontend (usa cache dei layer se possibile)
docker compose up -d --build
```

Per forzare una build completa senza cache Docker:

```bash
docker compose build --no-cache
docker compose up -d
```

Solo un servizio (es. frontend dopo cambi UI):

```bash
docker compose build --no-cache frontend
docker compose up -d frontend
```

Per ricreare i container anche senza cambi al Dockerfile (nuove variabili in `.env`, ecc.):

```bash
docker compose up -d --build --force-recreate
```

## Stop

```bash
docker compose down
```

`docker compose down` ferma i container; le directory `.docker/` restano sul disco.

## Reset dati

I volumi sono **cartelle nel progetto** (bind mount), non volumi Docker nominati. `docker compose down -v` non le cancella: per azzerare i dati eliminare le directory dopo aver fermato i container.

**Stack completo (radice):**

```bash
docker compose down
rm -rf .docker/pg_data .docker/uploads
docker compose up -d
```

**Solo Postgres dev (`backend/`):**

```bash
docker compose -f backend/docker-compose.dev.yml down
rm -rf backend/.docker/pg_data
docker compose -f backend/docker-compose.dev.yml up -d
```

Dopo la cancellazione di `pg_data`, al prossimo avvio il database è vuoto (admin iniziale o seed demo, a seconda della configurazione).
