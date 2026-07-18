#!/usr/bin/env bash
#
# Build and deploy GPXR to Azure Static Web Apps (production).
#
# Why this script exists:
#   * The default `flutter build web` ships a ~37 MB `build/web/canvaskit/`
#     directory as an OFFLINE FALLBACK for the CanvasKit renderer. But this
#     build loads CanvasKit from Google's gstatic CDN at runtime
#     (buildConfig has `engineRevision` and does NOT set `useLocalCanvasKit`),
#     where it is already served brotli-compressed (~2.3 MB). The local copy
#     is never fetched by the app and the service worker does not precache it,
#     so it is pure deploy bloat. We strip it before uploading.
#   * If you ever set `useLocalCanvasKit: true` (to self-host CanvasKit for
#     privacy / true offline), REMOVE the strip step below — the local
#     directory becomes load-bearing again, and you'll want to pre-compress
#     `canvaskit.wasm` to `.wasm.br` since Azure SWA won't brotli
#     `application/wasm` on the fly.
#
# Prereqs: az (logged in), swa CLI, env.json with MAPY_API_KEY (gitignored).
set -euo pipefail

cd "$(dirname "$0")/.."

echo "==> flutter build web (release)"
flutter build web --release --dart-define-from-file=env.json

echo "==> stripping unused CanvasKit fallback (loaded from CDN at runtime)"
rm -rf build/web/canvaskit

echo "==> fetching SWA deployment token"
DEPLOY_TOKEN="$(az staticwebapp secrets list \
  --name gpxr-p-stapp --resource-group Common \
  --query 'properties.apiKey' -o tsv)"

echo "==> deploying build/web to production"
swa deploy build/web --deployment-token "$DEPLOY_TOKEN" --env production

echo "==> done"
