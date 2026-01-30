#!/bin/bash

# Wrangler Docker Wrapper
#
# Usage Option 1 (Install as command):
# ```bash
#   cp wrangler.sh ~/bin/wrangler
#   chmod +x ~/bin/wrangler
#   # Ensure ~/bin is in your PATH
#   export PATH="$HOME/bin:$PATH"
#   # Then use directly:
#   wrangler dev
# ```
#
# Usage Option 2 (Source as function):
# ```bash
#   source wrangler.sh
#   # Then use wrangler commands normally:
#   wrangler dev
#   wrangler pages dev
#   wrangler login
#   wrangler publish
# ```
#
# Custom Docker options:
#   export WRANGLER_DOCKER_OPTS="-e MY_VAR=value --network host"
#   wrangler dev
#
# This script automatically adds the necessary port mappings and flags
# based on the wrangler command being used.

wrangler() {
  # Base Docker flags
  local docker_flags=(
    --rm
    -it
    -v "$PWD:/app"
    -v "$HOME/.wrangler:/root/.wrangler"
    -w /app
  )

  # Add custom Docker options if provided
  if [ -n "$WRANGLER_DOCKER_OPTS" ]; then
    docker_flags+=($WRANGLER_DOCKER_OPTS)
  fi

  # Additional wrangler arguments to append
  local wrangler_extra_args=()

  # Detect command and add appropriate flags
  if [ "$1" = "dev" ]; then
    # wrangler dev
    docker_flags+=(-p 8787:8787)
    wrangler_extra_args+=(--ip 0.0.0.0)
  elif [ "$1" = "pages" ] && [ "$2" = "dev" ]; then
    # wrangler pages dev
    docker_flags+=(-p 8788:8788)
    wrangler_extra_args+=(--ip 0.0.0.0)
  elif [ "$1" = "login" ]; then
    # wrangler login
    docker_flags+=(-p 8976:8976)
    wrangler_extra_args+=(--callback-host=0.0.0.0)
  fi

  # Build and execute the docker command
  docker run "${docker_flags[@]}" wrangler:1.0 wrangler "$@" "${wrangler_extra_args[@]}"
}

# If script is being executed (not sourced), run the function
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
  wrangler "$@"
fi
