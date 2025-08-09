#!/bin/sh

# Exit on error, error on unset variables
set -eu

# Run any entrypoint scripts in order
run-parts /entrypoint.d

# Execute the blocky binary
exec /app/blocky
