# Install Langfuse locally

Use this guide to run Langfuse v3 on your own machine with Docker Compose. The skill evaluation runner sends its traces and scores to this instance. You need no Langfuse account and you pay nothing to Langfuse.

Langfuse supports this setup for local use and a single test machine only. It is not a production setup.

## Before you start

- Install git and Docker Desktop.
- Check that Docker Compose is version 2.24.4 or later. The port override in this guide needs it.

  ```
  docker compose version
  ```

- Allow for 7 containers and about 980 MB of images.
- Install Langfuse outside this repo. Then no Langfuse secret can reach a tracked file.

## Get the code

```
cd ~
git clone https://github.com/langfuse/langfuse.git
cd langfuse
```

Run every command in the rest of this guide in the `langfuse` folder.

## Create the secrets

Langfuse reads its secrets from a `.env` file. The Langfuse Docker Compose guide gives a snippet that writes the file. This script writes the same values:

```
umask 077
PG=$(openssl rand -hex 16); MINIO=$(openssl rand -hex 16)
cat > .env <<EOF
POSTGRES_PASSWORD=$PG
DATABASE_URL=postgresql://postgres:$PG@postgres:5432/postgres
SALT=$(openssl rand -hex 16)
ENCRYPTION_KEY=$(openssl rand -hex 32)
NEXTAUTH_SECRET=$(openssl rand -hex 32)
CLICKHOUSE_PASSWORD=$(openssl rand -hex 16)
REDIS_AUTH=$(openssl rand -hex 16)
MINIO_ROOT_PASSWORD=$MINIO
LANGFUSE_S3_EVENT_UPLOAD_SECRET_ACCESS_KEY=$MINIO
LANGFUSE_S3_MEDIA_UPLOAD_SECRET_ACCESS_KEY=$MINIO
LANGFUSE_S3_BATCH_EXPORT_SECRET_ACCESS_KEY=$MINIO
EOF
```

Follow these rules for `.env`:

- The three S3 secret keys must equal the MinIO password.
- `DATABASE_URL` must hold the Postgres password.
- Put no spaces around `=`.

If the stack ran before with the default secrets, delete its data first with `docker compose down -v`.

## Move the ports

The default host ports clash with other local services, such as Postgres on 5432 and Redis on 6379. This setup moves every host port to the 37300 range and binds each one to `127.0.0.1`. The containers keep their usual ports on Docker's own network.

1. Create `docker-compose.override.yml`. Compose reads it on top of the main file, so `git pull` upgrades stay clean.

   ```yaml
   services:
     langfuse-web:
       ports: !override
         - 127.0.0.1:37300:3000
       environment:
         LANGFUSE_S3_MEDIA_UPLOAD_ENDPOINT: http://localhost:37309
     langfuse-worker:
       ports: !override
         - 127.0.0.1:37303:3030
     clickhouse:
       ports: !override
         - 127.0.0.1:37323:8123
         - 127.0.0.1:37390:9000
     minio:
       ports: !override
         - 127.0.0.1:37309:9000
         - 127.0.0.1:37319:9001
     redis:
       ports: !override
         - 127.0.0.1:37379:6379
     postgres:
       ports: !override
         - 127.0.0.1:37354:5432
     langfuse-ai-gateway:
       ports: !override
         - 127.0.0.1:37331:37331
   ```

2. Add these lines to `.env`:

   ```
   NEXTAUTH_URL=http://localhost:37300
   LANGFUSE_S3_BATCH_EXPORT_EXTERNAL_ENDPOINT=http://localhost:37309
   LANGFUSE_AI_GATEWAY_PORT=37331
   ```

The media upload endpoint goes in the override file, not in `.env`. The worker and the web service share one environment block, so a value in `.env` reaches both. Inside the worker container, `localhost` means the container itself, so the worker keeps its internal `http://minio:9000` value.

| Service | Host port | Container port |
|---------|-----------|----------------|
| Web | 37300 | 3000 |
| Worker | 37303 | 3030 |
| AI gateway | 37331 | 37331 |
| MinIO API | 37309 | 9000 |
| MinIO console | 37319 | 9001 |
| ClickHouse HTTP | 37323 | 8123 |
| ClickHouse native | 37390 | 9000 |
| Redis | 37379 | 6379 |
| Postgres | 37354 | 5432 |

If your Docker Compose release is older than 2.24.4, edit the left side of each mapping in `docker-compose.yml` instead. The `.env` lines stay the same.

## Create the project and keys at start-up

To skip the sign-up clicks, add these lines to `.env`. Choose your own values and do not quote them.

```
LANGFUSE_INIT_ORG_ID=ravintio
LANGFUSE_INIT_PROJECT_ID=ravintio-zero
LANGFUSE_INIT_PROJECT_PUBLIC_KEY=pk-lf-...
LANGFUSE_INIT_PROJECT_SECRET_KEY=sk-lf-...
LANGFUSE_INIT_USER_EMAIL=...
LANGFUSE_INIT_USER_PASSWORD=...
```

Langfuse creates each item at start-up if it does not exist yet. This step is optional.

## Start Langfuse

```
docker compose up -d
curl -sf http://localhost:37300/api/public/health
```

The stack takes 2 to 3 minutes to start. A healthy stack returns `{"status":"OK",...}`.

Open `http://localhost:37300`. If you skipped the start-up keys, click **Sign up**, then create the organisation and the project. Open the project's **Settings** to create an API key pair.

## Connect the runner

Set these values in the shell that runs the evaluation runner. The `read` commands keep each key out of the shell history.

```
read -rsp "Public key: " LANGFUSE_PUBLIC_KEY; export LANGFUSE_PUBLIC_KEY
read -rsp "Secret key: " LANGFUSE_SECRET_KEY; export LANGFUSE_SECRET_KEY
export LANGFUSE_BASEURL=http://localhost:37300
```

The runner passes these three variables to the `langfuse` package. The package reads the server address from `LANGFUSE_BASEURL`. The runner refuses to start if the variable is unset.

Install the package once before the first run:

```
npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse
```

Then run the runner with the `--langfuse` option. See the skill evaluation standards for the options.

Keep the keys in the environment. Never put them in a file in this repo, in a chat, or in a log.

## Stop and upgrade

| Task | Command |
|------|---------|
| Stop the stack | `docker compose down` |
| Stop the stack and delete all data | `docker compose down -v` |
| Upgrade after a stop | `git pull`, then `docker compose up -d --pull always` |

## Sources

- Langfuse Docker Compose guide: https://langfuse.com/self-hosting/docker-compose
- Langfuse headless initialization: https://langfuse.com/self-hosting/administration/headless-initialization
