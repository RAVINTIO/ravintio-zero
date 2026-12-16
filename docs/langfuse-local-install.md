# Install Langfuse locally

Use this guide to run Langfuse v4 on your own machine with Docker Compose. The skill evaluation runner sends its traces and scores to this instance. You need no Langfuse account and you pay nothing to Langfuse.

Langfuse supports this setup for local use and a single test machine only. It is not a production setup.

## Before you start

- Install git and Docker Desktop.
- Install Node.js 22 or later. The Langfuse packages of the runner need it.
- Check that Docker Compose is version `2.24.4` or later. The port override in this guide needs it.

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

If your Docker Compose release is older than `2.24.4`, edit the left side of each mapping in `docker-compose.yml` instead. The `.env` lines stay the same.

## Create the project and keys at start-up

This step is optional. It skips the sign-up clicks, and it lets the runner load the keys from `.env` later.

You choose the values of the start-up keys. Langfuse accepts the values that you give and creates each item at start-up if it does not exist yet. The script below generates random values with `openssl rand -hex 16` and appends them to `.env`. Replace the email address first. Run the script once, because a second run adds each line again.

```bash
cat >> .env <<EOF
LANGFUSE_INIT_ORG_ID=ravintio
LANGFUSE_INIT_PROJECT_ID=ravintio-zero
LANGFUSE_INIT_PROJECT_PUBLIC_KEY=pk-lf-$(openssl rand -hex 16)
LANGFUSE_INIT_PROJECT_SECRET_KEY=sk-lf-$(openssl rand -hex 16)
LANGFUSE_INIT_USER_EMAIL=you@example.com
LANGFUSE_INIT_USER_PASSWORD=$(openssl rand -hex 16)
EOF
```

To sign in to the web page, copy the value of `LANGFUSE_INIT_USER_PASSWORD` from `.env`. Do not quote any of these values.

## Start Langfuse

```
docker compose up -d
curl -sf http://localhost:37300/api/public/health
```

The stack takes 2 to 3 minutes to start. A healthy stack returns `{"status":"OK",...}`.

Open `http://localhost:37300`. If you skipped the start-up keys, click **Sign up**, then create the organisation and the project. Open the project's **Settings** to create an API key pair.

## Connect the runner

Run every command in this section from the root of this repo, not from the `langfuse` folder. The commands work in zsh and in bash. Use one shell window for all of them.

1. Set the keys and the server address. Choose one of the two blocks.

   If you created the keys at start-up, load them from the Langfuse `.env` file. No key appears on screen. If you installed Langfuse in another folder, change the path.

   ```bash
   export LANGFUSE_PUBLIC_KEY="$(grep '^LANGFUSE_INIT_PROJECT_PUBLIC_KEY=' "$HOME/langfuse/.env" | cut -d= -f2-)"
   export LANGFUSE_SECRET_KEY="$(grep '^LANGFUSE_INIT_PROJECT_SECRET_KEY=' "$HOME/langfuse/.env" | cut -d= -f2-)"
   export LANGFUSE_BASE_URL=http://localhost:37300
   ```

   If you created the keys on the web page, paste each key at its prompt. The shell does not show the text, and the shell history does not keep it.

   ```bash
   printf 'Public key: '; read -rs LANGFUSE_PUBLIC_KEY; echo
   printf 'Secret key: '; read -rs LANGFUSE_SECRET_KEY; echo
   export LANGFUSE_PUBLIC_KEY LANGFUSE_SECRET_KEY
   export LANGFUSE_BASE_URL=http://localhost:37300
   ```

2. Install the packages once before the first run.

   ```bash
   npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse
   ```

3. Run the briefs. Each brief starts a full pipeline run with paid model calls on your Claude account.

   ```bash
   node ravintio-zero/scripts/eval-run.mjs --yes --langfuse
   ```

   The runner gives each brief its own permission and sandbox settings, and does not load your user settings. If your machine has no Claude Code sandbox, each brief fails. If your `claude` login depends on a user setting, the login can fail. The runner installs the pack in each brief clone, from the files that git tracks. A brief gets listed variables only. If your login needs another one, add `--pass-env {name}`. Before you trust a score, read `{brief}/claude-output.txt` in the output folder that the runner prints.

The runner passes the three variables to the Langfuse JavaScript SDK. The SDK reads the server address from `LANGFUSE_BASE_URL`. The runner refuses to start if the variable is unset. If Langfuse rejects any event or an upload fails, the runner prints the server message and exits 1.

In the web page, open the project. **Tracing** lists one trace for each brief with its scores. **Experiments** groups the traces by skill commit and model. See the skill evaluation standards for the other runner options.

Keep the keys in the environment. Never put them in a file in this repo. Keep them out of chats and logs.

## Stop and upgrade

| Task | Command |
|------|---------|
| Stop the stack | `docker compose down` |
| Stop the stack and delete all data | `docker compose down -v` |
| Upgrade after a stop | `git pull`, then `docker compose up -d --pull always` |

## Sources

- [Langfuse Docker Compose guide](https://langfuse.com/self-hosting/deployment/docker-compose)
- [Langfuse headless initialization](https://langfuse.com/self-hosting/administration/headless-initialization)
- [Langfuse Docker Compose file on `main`](https://github.com/langfuse/langfuse/blob/main/docker-compose.yml)
- [Langfuse JavaScript SDK](https://github.com/langfuse/langfuse-js)
