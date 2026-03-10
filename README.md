# Reproducible Pi Agent

This repository captures a personal Pi coding-agent setup plus a Docker environment that makes it easy to boot it anywhere.

## What you get

- `Dockerfile` — Node 20-based image with dev tooling, Fish, Neovim, and Pi CLI installed.
- `.pi/` — Project-local Pi configuration, skills, and packages needed for the agent.
- `scripts/setup.sh` — Syncs the repository's `.pi` contents into whatever `$PI_CODING_AGENT_DIR` you use inside the container (defaults to `~/.pi`) and installs npm dependencies.

## Requirements

- Docker
- (Optional) `.env` for secrets or API keys (ignored by Git)

## Build the image

```bash
docker build -t personal-pi .
```

## Run the agent with the repo mounted

```bash
docker run --rm -it \
  -v "$(pwd)":/workspace \
  -v "$HOME/.pi-agent-cache":/home/pi/.cache \
  personal-pi
```

The entrypoint is `pi`, so you'll drop straight into the CLI inside `/workspace` (your repo).

## Bootstrap Pi settings inside the container

The repo already contains the desired `.pi/` tree. To copy it into the home directory used by Pi inside the container and install dependencies, run:

```bash
./scripts/setup.sh
```

This script mirrors the repo's `.pi/` folder into `$PI_CODING_AGENT_DIR` (defaults to `/home/pi/.pi`) and runs `npm ci` for any managed packages.

## Customization

- Add additional packages/extensions by editing `.pi/settings.json` or dropping files into `.pi/skills`, `.pi/extensions`, etc.
- Update `scripts/setup.sh` if you introduce new dependency managers or steps.
- Keep secrets (API keys) outside the repo; inject them via environment variables or mounted files when running the container.
