alias wrangler-docker="docker run --rm -it \
  -v "$PWD:/app" \
  -v "$HOME/.wrangler:/root/.wrangler" \
  -w /app \
  wrangler:1.0"

# Usage: wrangler dev
alias wrangler="docker run --rm -it \
  -v "$PWD:/app" \
  -v "$HOME/.wrangler:/root/.wrangler" \
  -w /app \
  wrangler:1.0 \
  wrangler"

alias wrangler-dev="docker run --rm -it \
  -v "$PWD:/app" \
  -v "$HOME/.wrangler:/root/.wrangler" \
  -p 8787:8787 \
  --ip 0.0.0.0 \
  -w /app \
  wrangler:1.0 \
  wrangler dev --ip 0.0.0.0"

# Usage: wrangler-login
alias wrangler-login="docker run --rm -it \
  -p 8976:8976 \
  -v "$PWD:/app" \
  -v "$HOME/.wrangler:/root/.wrangler" \
  -w /app \
  wrangler:1.0 \
  wrangler login --callback-host=0.0.0.0"

# Usage: wrangler-create test-worker
alias wrangler-create="docker run --rm -it \
  -v "$PWD:/app" \
  -v "$HOME/.wrangler:/root/.wrangler" \
  -w /app \
  wrangler:1.0 \
  npm create cloudflare --"
