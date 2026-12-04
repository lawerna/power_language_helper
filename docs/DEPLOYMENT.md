# Deployment

Production runs on one DigitalOcean droplet, deployed with [Kamal 2](https://kamal-deploy.org).

> **Never put secret values in this file.** It is committed to git. It only says *where* secrets live.

## Server

| What | Value |
|---|---|
| Provider | DigitalOcean droplet |
| IP | `157.230.172.71` |
| SSH user | `root` (key: `~/.ssh/id_ed25519`, has a passphrase) |
| RAM | 458 MB + 2 GB swap (`/swapfile`, enabled in `/etc/fstab`) |
| App URL | http://157.230.172.71 (no domain / HTTPS yet) |
| Health check | http://157.230.172.71/up should return `200` |

Containers on the server:

| Container | Purpose |
|---|---|
| `kamal-proxy` | Receives traffic on ports 80/443 and forwards it to the app |
| `power_language_helper-web-<git sha>` | Rails app (Puma + Solid Queue in-process) |
| `power_language_helper-db` | Postgres 17 accessory, only listening on `127.0.0.1:5432` |

Persistent data:

- **Postgres data**: `/root/power_language_helper-db/data` on the droplet (Kamal accessory `directories`).
- **Rails storage** (Active Storage uploads): Docker volume `volume-sfo2-1796285780501` → `/rails/storage`.

## Secrets

These files are **git-ignored**. Without them you cannot deploy, and the app cannot read its credentials or reach its database.

| File | Used for | Backup |
|---|---|---|
| `config/master.key` | Decrypts `config/credentials.yml.enc` (`secret_key_base`, etc.) | Bitwarden secure note **"power_language_helper master.key"** |
| `.kamal/db_password` | Postgres password, used by the app and by the db accessory | Bitwarden secure note **"power_language_helper db_password"** |

`.kamal/secrets` reads both files at deploy time. It contains no secret values itself, so it is safe to commit.

### Restoring on a new machine

```bash
git clone <repo> && cd power_language_helper
# Paste each value from Bitwarden (no trailing spaces/newlines needed):
nano config/master.key
nano .kamal/db_password
chmod 600 config/master.key .kamal/db_password
```

> ⚠️ Do **not** regenerate `.kamal/db_password` once the database exists. Postgres keeps the password it was first started with, so a new value would lock the app out.

## Deploying

Kamal builds from **committed** code only: it clones the local repo, so uncommitted changes are ignored. No `git push` is needed.

```bash
git add -A && git commit -m "..."
kamal deploy
```

Images go through a **local registry** (`localhost:5555`) that is tunnelled to the server over SSH. No Docker Hub account or token is needed.

### First-time setup on a fresh server

```bash
kamal setup             # installs Docker, starts kamal-proxy, the db accessory and the app
```

If the droplet was recreated, add swap again first (see Troubleshooting).

## Useful commands

```bash
kamal app logs --lines 100      # Rails logs
kamal app logs -f               # follow logs
kamal app details               # running app containers
kamal app boot                  # restart the app without rebuilding
kamal console                   # Rails console (alias)
kamal accessory logs db         # Postgres logs
kamal accessory reboot db       # restart Postgres (data is kept)
kamal proxy logs                # kamal-proxy logs
kamal lock release              # if a deploy was interrupted and left a lock
kamal rollback <git sha>        # go back to a previous version
```

Check memory on the server:

```bash
ssh root@157.230.172.71 "free -m; docker ps -a --format '{{.Names}}  {{.Status}}'"
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `./bin/rails: Permission denied` during build | `bin/*` committed without the executable bit | `chmod +x bin/*` and commit |
| `Missing secret_key_base` | `config/master.key` missing or wrong | Restore it from Bitwarden |
| `connection to server on socket "/var/run/postgresql/..."` | `DB_HOST` not set / db accessory not running | `kamal accessory boot db`; check `DB_HOST` in `config/deploy.yml` |
| Site returns `502`, deploy steps take minutes, container keeps restarting | Out of memory (458 MB droplet) | Make sure swap is on (`free -m`). If not: see below. Long-term: resize droplet to ≥1 GB |
| Deploy hangs and later says the lock is held | Interrupted deploy | `kamal lock release` |

Re-create swap on a fresh droplet:

```bash
ssh root@157.230.172.71 "fallocate -l 2G /swapfile && chmod 600 /swapfile && mkswap /swapfile && swapon /swapfile && echo '/swapfile none swap sw 0 0' >> /etc/fstab && free -m"
```

## To do

- [ ] Point a domain at the droplet and add to `config/deploy.yml`:
  ```yaml
  proxy:
    ssl: true
    host: yourdomain.com
  ```
- [ ] Consider resizing the droplet to 1 GB RAM.
- [ ] Set up Postgres backups (e.g. DigitalOcean droplet backups, or a `pg_dump` cron job).
