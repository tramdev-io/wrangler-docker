# Wrangler Docker

A Dockerized version of [Cloudflare Wrangler CLI](https://developers.cloudflare.com/workers/wrangler/) that allows you to run Wrangler commands without installing Node.js or Wrangler locally.

**Note:** Wrangler CLI is not supported on some operating systems, such as macOS below version 13. This project provides a Docker-based solution that works across different platforms, making Wrangler accessible regardless of your OS version.

## Prerequisites

- Docker installed on your system

## Setup

### 1. Build the Docker Image

```bash
./build.sh
```

This creates a Docker image `wrangler:1.0` with the latest Wrangler CLI installed.

### 2. Choose Your Usage Method

#### Option A: Install as Command (Recommended)

Copy the wrapper script to your local bin directory and make it executable:

```bash
cp wrangler.sh ~/bin/wrangler
chmod +x ~/bin/wrangler
```

Ensure `~/bin` is in your PATH. Add this to your `~/.bashrc` or `~/.zshrc` if needed:

```bash
export PATH="$HOME/bin:$PATH"
```

After this setup, you can use `wrangler` directly from anywhere without sourcing.

#### Option B: Source the Wrapper Script

Source the wrapper script to use `wrangler` as if it were installed locally:

```bash
source wrangler.sh
```

To make it permanent, add this line to your `~/.bashrc` or `~/.zshrc`:

```bash
source /path/to/wrangler-docker/wrangler.sh
```

#### Option C: Use Bash Aliases

Alternatively, source the alias definitions:

```bash
source cmd-alias.sh
```

**Note:** Bash aliases won't work in other scripts because aliases are not automatically inherited by subshells or scripts. For this reason, **Option A or B (wrapper script) is preferred** as they create a proper function that works in both interactive shells and scripts.

## Usage

### Wrapper Script (wrangler.sh)

Once sourced, use Wrangler commands naturally:

```bash
# Authenticate with Cloudflare
wrangler login

# Start development server
wrangler dev

# Start Pages development server
wrangler pages dev

# Deploy your worker
wrangler deploy

# Any other wrangler command
wrangler whoami
wrangler kv:namespace list
wrangler d1 list
```

The script automatically:
- Maps port `8787` for `wrangler dev`
- Maps port `8788` for `wrangler pages dev`
- Maps port `8976` and adds callback host for `wrangler login`
- Mounts your current directory to `/app` in the container
- Persists Wrangler configuration in `~/.wrangler`

#### Custom Docker Options

Set `WRANGLER_DOCKER_OPTS` to pass additional Docker flags:

```bash
export WRANGLER_DOCKER_OPTS="-e CLOUDFLARE_API_TOKEN=your_token --network host"
wrangler dev
```

### Bash Aliases (cmd-alias.sh)

If using aliases, the following commands are available:

```bash
wrangler-docker        # Interactive shell in the container
wrangler              # Run any wrangler command
wrangler-dev          # Start dev server with port mapping
wrangler-login        # Login with port mapping for OAuth callback
wrangler-create       # Create new Cloudflare project
```

## Project Structure

```
.
├── Dockerfile         # Docker image definition
├── build.sh          # Script to build the Docker image
├── wrangler.sh       # Wrapper function (recommended)
├── cmd-alias.sh      # Bash aliases (alternative method)
└── README.md         # This file
```

## Troubleshooting

### Port Already in Use

If you see port binding errors, ensure no other services are using:
- Port `8787` (for `wrangler dev`)
- Port `8788` (for `wrangler pages dev`)
- Port `8976` (for `wrangler login`)

### Authentication Issues

Run `wrangler login` once to authenticate. Your credentials are stored in `~/.wrangler` and will persist across container runs.

## License

MIT

## Helpful References

- [Use wrangler login on a remote machine](https://developers.cloudflare.com/workers/wrangler/commands/#use-wrangler-login-in-a-container)
- [D1 Getting started](https://developers.cloudflare.com/d1/get-started/)
- [Wrangler commands](https://developers.cloudflare.com/workers/wrangler/commands)
- [Cloudflare Workers Documentation](https://developers.cloudflare.com/workers/)
