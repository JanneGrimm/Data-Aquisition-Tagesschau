#!/usr/bin/env bash
set -euo pipefail

# Decode and set up rclone config
mkdir -p /root/.config/rclone
echo "$RCLONE_CONFIG_BASE64" | base64 -d > /root/.config/rclone/rclone.conf
chmod 600 /root/.config/rclone/rclone.conf

echo "Rclone remotes:"
rclone listremotes

# Start uploader in background
julia --project=/app /app/uploader.jl &

# Run fetcher in foreground
exec julia --project=/app /app/fetcher.jl